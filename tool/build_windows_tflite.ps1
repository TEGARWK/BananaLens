param(
    [string] $BuildDirectory = "$PSScriptRoot/../.dart_tool/wo001-tflite",
    [string] $OutputDirectory = "$PSScriptRoot/../windows/blobs"
)

$ErrorActionPreference = 'Stop'
$version = '2.20.0'
$revision = '72fbba3d20f4616d7312b5e2b7f79daf6e82f2fa'
$sourceHash = '86150D55CE57B2298D8ED42CAA7B91C466AD33D9F7F347117C2257CC576D3413'
$sourceUrl = "https://codeload.github.com/tensorflow/tensorflow/tar.gz/$revision"
$work = [IO.Path]::GetFullPath($BuildDirectory)
$output = [IO.Path]::GetFullPath($OutputDirectory)
$archive = Join-Path $work 'tensorflow.tar.gz'
$source = Join-Path $work "tensorflow-$revision"
$build = Join-Path $work 'build'

New-Item -ItemType Directory -Force -Path $work, $output | Out-Null
if (-not (Test-Path -LiteralPath $archive)) {
    curl.exe --fail --silent --show-error --location --retry 2 --output $archive $sourceUrl
    if ($LASTEXITCODE -ne 0) { throw 'TensorFlow source download failed.' }
}
if ((Get-FileHash -LiteralPath $archive).Hash -ne $sourceHash) {
    throw 'TensorFlow source checksum mismatch.'
}
if (-not (Test-Path -LiteralPath "$source/tensorflow/lite/c/CMakeLists.txt")) {
    tar.exe -xf $archive -C $work
    if ($LASTEXITCODE -ne 0) { throw 'TensorFlow source extraction failed.' }
}

cmake -S "$source/tensorflow/lite/c" -B $build -G 'Visual Studio 18 2026' -A x64 `
    '-DCMAKE_POLICY_VERSION_MINIMUM=3.5'
if ($LASTEXITCODE -ne 0) { throw 'TensorFlow Lite CMake generation failed.' }
cmake --build $build --config Release --target tensorflowlite_c --parallel 4
if ($LASTEXITCODE -ne 0) { throw 'TensorFlow Lite compilation failed.' }

$dll = Join-Path $build 'Release/tensorflowlite_c.dll'
$bytes = [IO.File]::ReadAllBytes($dll)
$pe = [BitConverter]::ToInt32($bytes, 60)
if ([BitConverter]::ToUInt32($bytes, $pe) -ne 0x4550 -or
    [BitConverter]::ToUInt16($bytes, $pe + 4) -ne 0x8664) {
    throw 'Expected an x64 Portable Executable for TensorFlow Lite.'
}

Copy-Item -LiteralPath $dll -Destination (Join-Path $output 'libtensorflowlite_c-win.dll')
Copy-Item -LiteralPath (Join-Path $source 'LICENSE') -Destination $output
$licenseRoot = Join-Path $output 'licenses'
New-Item -ItemType Directory -Force -Path $licenseRoot | Out-Null
$dependencyFolders = @(
    Get-ChildItem $build -Directory
    Get-ChildItem (Join-Path $build '_deps') -Directory -Filter '*-src'
)
foreach ($dependency in $dependencyFolders) {
    $files = @(Get-ChildItem -LiteralPath $dependency.FullName -File | Where-Object {
        $_.Name -match '^(LICENSE|COPYING|NOTICE|readme2d\.txt)'
    })
    if ($files.Count -eq 0) { continue }
    $destination = Join-Path $licenseRoot $dependency.Name
    New-Item -ItemType Directory -Force -Path $destination | Out-Null
    $files | Copy-Item -Destination $destination
}

$dllHash = (Get-FileHash -LiteralPath $dll).Hash
@(
    "TensorFlow Lite C $version"
    "Source: $sourceUrl"
    "Source SHA-256: $sourceHash"
    'Architecture: x64'
    'Compiler: Visual Studio 18 2026'
    'License: Apache-2.0. See LICENSE and dependency notices.'
    "DLL SHA-256: $dllHash"
) | Set-Content -LiteralPath (Join-Path $output 'PROVENANCE.txt') -Encoding ascii
Get-Content -LiteralPath (Join-Path $output 'PROVENANCE.txt')
