#requires -Version 7.2
param([string] $OutputDirectory = "$PSScriptRoot/../windows/blobs")

$ErrorActionPreference = 'Stop'
$runtimeVersion = '2.21.0'
$upstreamRevision = 'daa3258ca23858bcde159d3371088d0e162a6fe1'
$runtimeUrl = "https://raw.githubusercontent.com/google-ai-edge/flutter_litert/$upstreamRevision/windows/libtensorflowlite_c-win.dll"
$runtimeHash = '44D5D07FEF8A4D5B7C58B8E8B283EC1E900081EB60464EE7ED96A18B662C1476'

function Get-VerifiedFile($url, $hash, $path) {
    if (-not (Test-Path -LiteralPath $path)) {
        $download = "$path.download"
        curl.exe --fail --silent --show-error --location --retry 2 --output $download $url
        if ($LASTEXITCODE -ne 0) { throw "Download failed: $url" }
        if ((Get-FileHash -LiteralPath $download).Hash -ne $hash) {
            throw "Download checksum mismatch: $url"
        }
        Move-Item -LiteralPath $download -Destination $path
    }
    if ((Get-FileHash -LiteralPath $path).Hash -ne $hash) {
        throw "Cached file checksum mismatch: $path"
    }
}

$output = [IO.Path]::GetFullPath($OutputDirectory)
$licenseOutput = Join-Path $output 'licenses'
New-Item -ItemType Directory -Force -Path $licenseOutput | Out-Null
$dll = Join-Path $output 'libtensorflowlite_c-win.dll'
Get-VerifiedFile $runtimeUrl $runtimeHash $dll
$notices = Get-Content -LiteralPath "$PSScriptRoot/windows_tflite_licenses.json" -Raw |
    ConvertFrom-Json -AsHashtable
foreach ($notice in $notices.GetEnumerator()) {
    $destination = if ($notice.Key -eq 'tensorflow') {
        Join-Path $output 'LICENSE'
    } else {
        Join-Path $licenseOutput "$($notice.Key).txt"
    }
    Get-VerifiedFile $notice.Value.url $notice.Value.sha256 $destination
}

$bytes = [IO.File]::ReadAllBytes($dll)
$offset = [BitConverter]::ToInt32($bytes, 60)
if ([BitConverter]::ToUInt16($bytes, 0) -ne 0x5a4d -or
    [BitConverter]::ToUInt32($bytes, $offset) -ne 0x4550 -or
    [BitConverter]::ToUInt16($bytes, $offset + 4) -ne 0x8664) {
    throw 'Expected a Windows x64 Portable Executable.'
}

# Include the Dart binding's shared interpreter/tensor surface and its
# Windows XNNPack delegate. Android NNAPI and Apple Core ML are platform-only.
$requiredExports = @(
    'TfLiteVersion',
    'TfLiteModelCreate', 'TfLiteModelCreateFromFile', 'TfLiteModelDelete',
    'TfLiteInterpreterOptionsCreate', 'TfLiteInterpreterOptionsDelete',
    'TfLiteInterpreterOptionsSetNumThreads', 'TfLiteInterpreterOptionsAddDelegate',
    'TfLiteInterpreterCreate', 'TfLiteInterpreterDelete', 'TfLiteInterpreterAllocateTensors',
    'TfLiteInterpreterInvoke', 'TfLiteInterpreterGetInputTensor', 'TfLiteInterpreterGetInputTensorCount',
    'TfLiteInterpreterGetOutputTensor', 'TfLiteInterpreterGetOutputTensorCount',
    'TfLiteInterpreterResizeInputTensor', 'TfLiteInterpreterResetVariableTensors',
    'TfLiteTensorByteSize', 'TfLiteTensorCopyFromBuffer', 'TfLiteTensorCopyToBuffer',
    'TfLiteTensorData', 'TfLiteTensorDim', 'TfLiteTensorName',
    'TfLiteTensorNumDims', 'TfLiteTensorQuantizationParams', 'TfLiteTensorType',
    'TfLiteXNNPackDelegateCreate', 'TfLiteXNNPackDelegateDelete'
)
$handle = [Runtime.InteropServices.NativeLibrary]::Load($dll)
try {
    foreach ($symbol in $requiredExports) {
        [void][Runtime.InteropServices.NativeLibrary]::GetExport($handle, $symbol)
    }
} finally {
    [Runtime.InteropServices.NativeLibrary]::Free($handle)
}

@(
    "TensorFlow Lite C $runtimeVersion"
    "Binary: $runtimeUrl"
    'TensorFlow source: https://github.com/tensorflow/tensorflow/tree/a481b10260dfdf833a1b16007eead49c1d7febf3'
    'Compiler: MSVC (Visual Studio 2022), static CRT (/MT), x64'
    'Upstream build: https://github.com/google-ai-edge/flutter_litert/actions/runs/42669065632'
    'License: Apache-2.0. See LICENSE and dependency notices in licenses/.'
    "DLL SHA-256: $runtimeHash"
    "Verified PE x64, Windows loader and $($requiredExports.Count) C API exports."
) | Set-Content -LiteralPath (Join-Path $output 'PROVENANCE.txt') -Encoding ascii
Get-Content -LiteralPath (Join-Path $output 'PROVENANCE.txt')
