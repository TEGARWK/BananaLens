"""Verify release identity and publish only the checked APK and its checksum."""

import argparse
from datetime import datetime, timezone
from hashlib import file_digest, sha256
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import zipfile


APPLICATION_ID = "com.fruitlens.fruitlens"
CERTIFICATE_HASHES = {
    "SHA-1": "230DE9F094066178982535BD31C48D4A6D40E512",
    "SHA-256": "ED09BC61D7DAF2ABD8E9862E912737D99DAE01306765F0B3FD23AFEDC39BC6FD",
}
GOOGLE_KEY = re.compile(rb"AIza[0-9A-Za-z_-]{35}")
PRIVATE_CONTENT = re.compile(
    rb"-----BEGIN (?:[A-Z]+ )*PRIVATE KEY-----|github_pat_[A-Za-z0-9_]{30,}|"
    rb"(?<![A-Za-z0-9_])gh[opurs]_[A-Za-z0-9]{36}(?![A-Za-z0-9_])|\"type\"\s*:\s*\"service_account\"|"
    rb"FIREBASE_APP_CHECK_DEBUG_TOKEN\s*[:=]\s*[\"']?[0-9a-fA-F-]{36}"
)
PRIVATE_PATH = re.compile(
    r"(?:^|/)(?:\.env(?:\.[^/]*)?|key\.properties|[^/]+\.(?:jks|keystore|p12|pfx)|"
    r"[^/]*(?:service[-_]account|firebase-adminsdk)[^/]*\.json)$",
    re.IGNORECASE,
)


def scan_apk(apk_path):
    public_keys = set()
    for public_config in ("android/app/google-services.json", "lib/firebase_options.dart"):
        public_keys.update(GOOGLE_KEY.findall(Path(public_config).read_bytes()))

    signing_values = [
        os.environ.get(name, "").encode()
        for name in ("ANDROID_KEYSTORE_PASSWORD", "ANDROID_KEY_PASSWORD")
    ]
    keystore = Path(os.environ["ANDROID_KEYSTORE_PATH"]).read_bytes() if os.getenv("ANDROID_KEYSTORE_PATH") else b""
    if keystore:
        signing_values.append(keystore)
    with zipfile.ZipFile(apk_path) as archive:
        entries = [entry for entry in archive.infolist() if not entry.is_dir()]
        for entry in entries:
            contents = archive.read(entry)
            if (PRIVATE_PATH.search(entry.filename) or PRIVATE_CONTENT.search(contents)
                    or set(GOOGLE_KEY.findall(contents)) - public_keys
                    or any(value and value in contents for value in signing_values)):
                raise SystemExit("APK rejected by the private material check.")
    return len(entries)


def android_tool(build_tools, name, *args):
    executable = build_tools / (name + (".bat" if name == "apksigner" else ".exe") if os.name == "nt" else name)
    return subprocess.run([str(executable), *args], check=True, text=True, capture_output=True).stdout


def verify(apk_path, build_tools):
    specification = Path("pubspec.yaml").read_text(encoding="utf-8")
    version_match = re.search(r"^version:\s*([0-9]+\.[0-9]+\.[0-9]+)\+([0-9]+)\s*$", specification, re.MULTILINE)
    if not version_match:
        raise SystemExit("Invalid pubspec release version.")
    version_name, build_number = version_match.groups()
    signature = android_tool(build_tools, "apksigner", "verify", "--verbose", "--print-certs", str(apk_path))
    if not re.search(r"^Number of signers: 1$", signature, re.MULTILINE) or "CN=Android Debug" in signature:
        raise SystemExit("APK has an unexpected signer count or debug certificate.")
    for algorithm, expected in CERTIFICATE_HASHES.items():
        pattern = rf"^Signer #1 certificate {algorithm} digest: ([0-9a-fA-F]+)$"
        result = re.search(pattern, signature, re.MULTILINE)
        if not result or result.group(1).upper() != expected:
            raise SystemExit(f"APK signing certificate {algorithm} differs from the baseline.")
    android_tool(build_tools, "zipalign", "-c", "-P", "16", "4", str(apk_path))
    package = android_tool(build_tools, "aapt", "dump", "badging", str(apk_path))
    expected_package = f"package: name='{APPLICATION_ID}' versionCode='{build_number}' versionName='{version_name}'"
    if not package.startswith(expected_package + " "):
        raise SystemExit("APK package or release version differs from the expected identity.")
    return version_name, build_number, scan_apk(apk_path)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("apk", type=Path)
    parser.add_argument("output", type=Path)
    parser.add_argument("--build-tools", type=Path)
    args = parser.parse_args()
    build_tools = args.build_tools or Path(os.environ["ANDROID_HOME"]) / "build-tools" / "36.1.0"
    version, build, entries = verify(args.apk, build_tools)
    filename = f"BananaLens-{version}-android.apk"
    with args.apk.open("rb") as stream:
        digest = file_digest(stream, sha256).hexdigest()
    args.output.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(args.apk, args.output / filename)
    (args.output / f"{filename}.sha256").write_text(f"{digest}  {filename}\n", encoding="ascii")
    metadata = {
        "platform": "Android", "version": version, "buildNumber": int(build),
        "applicationId": APPLICATION_ID, "filename": filename, "bytes": args.apk.stat().st_size,
        "sha256": digest, "signerSha1": CERTIFICATE_HASHES["SHA-1"],
        "signerSha256": CERTIFICATE_HASHES["SHA-256"], "entriesScanned": entries,
        "sourceCommit": os.getenv("GITHUB_SHA"), "ref": os.getenv("GITHUB_REF"),
        "runId": os.getenv("GITHUB_RUN_ID"), "verifiedAtUtc": datetime.now(timezone.utc).isoformat(),
        "verification": "PASS: signature, identity, 16 KiB alignment and archive inspection",
    }
    line = json.dumps(metadata)
    print(f"WO-004 BUILD METADATA {line}")
    if summary := os.getenv("GITHUB_STEP_SUMMARY"):
        with Path(summary).open("a", encoding="utf-8") as stream:
            stream.write(f"### Android release\n\n```json\n{line}\n```\n")
    if output := os.getenv("GITHUB_OUTPUT"):
        with Path(output).open("a", encoding="utf-8") as stream:
            stream.write(f"version={version}\nfilename={filename}\n")


if __name__ == "__main__":
    main()
