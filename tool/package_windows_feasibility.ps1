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
$runtimeHash = (Get-FileHash "$release/blobs/libtensorflowlite_c-win.dll").Hash
if (-not (Select-String -LiteralPath "$release/blobs/PROVENANCE.txt" -SimpleMatch -Quiet "DLL SHA-256: $runtimeHash")) {
    throw 'Bundled TensorFlow Lite DLL does not match its provenance.'
}

$process = Start-Process -FilePath (Join-Path $release 'BananaLens.exe') `
    -WorkingDirectory ([IO.Path]::GetTempPath()) -PassThru
try {
    for ($attempt = 0; $attempt -lt 25; $attempt++) {
        Start-Sleep -Seconds 1
        $process.Refresh()
        if ($process.HasExited) { throw 'Windows release exited during startup.' }
        if ($process.MainWindowHandle -ne [IntPtr]::Zero) { break }
    }
    if ($process.MainWindowHandle -eq [IntPtr]::Zero) {
        throw 'Windows release did not create a main window.'
    }
    'Windows release started and created the main window.'
} finally {
    if (-not $process.HasExited) {
        [void]$process.CloseMainWindow()
        if (-not $process.WaitForExit(5000)) { Stop-Process -Id $process.Id }
    }
    $process.Dispose()
}

New-Item -ItemType Directory -Force -Path $output | Out-Null
$files | ForEach-Object {
    '{0}  {1}' -f (Get-FileHash -LiteralPath $_.FullName).Hash,
        [IO.Path]::GetRelativePath($release, $_.FullName).Replace('\', '/')
} | Sort-Object | Set-Content -Encoding ascii (Join-Path $output 'bundle-files.sha256')
$archive = Join-Path $output 'BananaLens-WO001-windows-x64.zip'
Compress-Archive -Path "$release/*" -DestinationPath $archive -Force
$hash = (Get-FileHash -LiteralPath $archive).Hash
"$hash  $([IO.Path]::GetFileName($archive))" |
    Set-Content -Encoding ascii (Join-Path $output 'zip.sha256')
