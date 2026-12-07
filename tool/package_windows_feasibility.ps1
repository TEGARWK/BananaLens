param(
    [string] $ReleaseDirectory = "$PSScriptRoot/../build/windows/x64/runner/Release",
    [Parameter(Mandatory)]
    [string] $OutputDirectory
)

$ErrorActionPreference = 'Stop'
$release = (Resolve-Path -LiteralPath $ReleaseDirectory).Path
$output = [IO.Path]::GetFullPath($OutputDirectory)
$required = @(
    'BananaLens.exe',
    'flutter_windows.dll',
    'file_selector_windows_plugin.dll',
    'data/icudtl.dat',
    'data/app.so',
    'blobs/libtensorflowlite_c-win.dll',
    'blobs/LICENSE',
    'blobs/PROVENANCE.txt',
    'data/flutter_assets/assets/models/imagenet_banana_gate.tflite',
    'data/flutter_assets/assets/models/mobilenet_v3_extractor.tflite',
    'data/flutter_assets/assets/models/svm_pisang_meta.json',
    'data/flutter_assets/assets/models/svm_pisang_weights.bin',
    'data/flutter_assets/assets/models/spk_pso_rf_model.json',
    'data/flutter_assets/assets/data/recipes.json'
)
foreach ($path in $required) {
    if (-not (Test-Path -LiteralPath (Join-Path $release $path) -PathType Leaf)) {
        throw "Missing Windows bundle file: $path"
    }
}
$files = @(Get-ChildItem -LiteralPath $release -File -Force -Recurse)
if (-not ($files | Where-Object Name -Like '*sqlite*.dll')) {
    throw 'SQLite native runtime is missing.'
}
if ($files | Where-Object Name -Match '^(\.env(?:\..*)?|key\.properties|.*\.(?:jks|keystore|p12|pfx))$') {
    throw 'Build bundle contains a forbidden configuration or key file.'
}
$credentialPattern = 'AIza[0-9A-Za-z_-]{35}|-----BEGIN (?:[A-Z]+ )*PRIVATE KEY-----|github_pat_[0-9A-Za-z_]{30,}|gh[opurs]_[0-9A-Za-z]{30,}'
foreach ($file in $files) {
    $content = [Text.Encoding]::Latin1.GetString([IO.File]::ReadAllBytes($file.FullName))
    if ($content -cmatch $credentialPattern) {
        throw "Potential API key or private credential in bundle file: $($file.Name)"
    }
}
$runtimeHash = (Get-FileHash "$release/blobs/libtensorflowlite_c-win.dll").Hash
if (-not (Select-String -LiteralPath "$release/blobs/PROVENANCE.txt" -SimpleMatch -Quiet "DLL SHA-256: $runtimeHash")) {
    throw 'Bundled TensorFlow Lite DLL does not match its provenance.'
}

New-Item -ItemType Directory -Force -Path $output | Out-Null
$archive = Join-Path $output 'BananaLens-Windows-x64-feasibility.zip'
Compress-Archive -Path "$release/*" -DestinationPath $archive -Force
$extracted = Join-Path ([IO.Path]::GetTempPath()) ("BananaLens-extracted-" + [guid]::NewGuid())
Expand-Archive -LiteralPath $archive -DestinationPath $extracted
foreach ($file in $files) {
    $relativePath = [IO.Path]::GetRelativePath($release, $file.FullName)
    $originalHash = (Get-FileHash -LiteralPath $file.FullName).Hash
    $extractedHash = (Get-FileHash -LiteralPath (Join-Path $extracted $relativePath)).Hash
    if ($originalHash -ne $extractedHash) { throw "ZIP changed bundle file: $relativePath" }
}

Add-Type -TypeDefinition @'
using System;
using System.Runtime.InteropServices;
using System.Text;

public static class BananaLensWindowProbe {
    private delegate bool VisitWindow(IntPtr window, IntPtr context);
    [DllImport("user32.dll")]
    private static extern bool EnumWindows(VisitWindow callback, IntPtr context);
    [DllImport("user32.dll")]
    private static extern uint GetWindowThreadProcessId(IntPtr window, out uint process);
    [DllImport("user32.dll", CharSet = CharSet.Unicode)]
    private static extern int GetWindowText(IntPtr window, StringBuilder text, int capacity);

    public static IntPtr Find(uint expectedProcess) {
        IntPtr found = IntPtr.Zero;
        EnumWindows((window, context) => {
            GetWindowThreadProcessId(window, out uint process);
            if (process != expectedProcess) return true;
            var title = new StringBuilder(128);
            GetWindowText(window, title, title.Capacity);
            if (title.ToString() != "BananaLens") return true;
            found = window;
            return false;
        }, IntPtr.Zero);
        return found;
    }
}
'@
$process = Start-Process -FilePath (Join-Path $extracted 'BananaLens.exe') `
    -WorkingDirectory ([IO.Path]::GetTempPath()) -WindowStyle Hidden -PassThru
try {
    for ($attempt = 0; $attempt -lt 25; $attempt++) {
        Start-Sleep -Seconds 1
        $process.Refresh()
        if ($process.HasExited) { throw 'Windows release exited during startup.' }
        $window = [BananaLensWindowProbe]::Find($process.Id)
        if ($window -ne [IntPtr]::Zero) { break }
    }
    if ($window -eq [IntPtr]::Zero) {
        throw 'Windows release did not create a main window.'
    }
    Start-Sleep -Seconds 3
    if ($process.HasExited) { throw 'Windows release exited immediately after opening.' }
    'Windows release started from the extracted ZIP and created the main window.'
} finally {
    if (-not $process.HasExited) {
        [void]$process.CloseMainWindow()
        if (-not $process.WaitForExit(5000)) { Stop-Process -Id $process.Id }
    }
    $process.Dispose()
}

$files | ForEach-Object {
    '{0}  {1}' -f (Get-FileHash -LiteralPath $_.FullName).Hash,
        [IO.Path]::GetRelativePath($release, $_.FullName).Replace('\', '/')
} | Sort-Object | Set-Content -Encoding ascii (Join-Path $output 'bundle-files.sha256')
$hash = (Get-FileHash -LiteralPath $archive).Hash
"$hash  $([IO.Path]::GetFileName($archive))" |
    Set-Content -Encoding ascii (Join-Path $output 'zip.sha256')
Copy-Item -LiteralPath "$release/blobs/PROVENANCE.txt" -Destination $output
Get-Content -LiteralPath (Join-Path $output 'zip.sha256')
