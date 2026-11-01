param(
    [Parameter(Mandatory = $true)]
    [string]$SourceFile,
    [Parameter(Mandatory = $true)]
    [string]$BuildDirectory
)

$ErrorActionPreference = 'Stop'
$sourcePath = (Resolve-Path -LiteralPath $SourceFile).Path
$sourceDirectory = Split-Path -Parent $sourcePath
$sourceName = Split-Path -Leaf $sourcePath
$debugDirectory = [System.IO.Path]::GetFullPath($BuildDirectory)
if ($debugDirectory -match '[^\x00-\x7F]') {
    throw 'The debug output directory must use ASCII characters. Check TEMP.'
}
[System.IO.Directory]::CreateDirectory($debugDirectory) | Out-Null
# Keep compilation in the original folder so relative includes still work.
# GDB sees an ASCII source path; VS Code maps it back to the original file.
$mappedSourceDirectory = $sourceDirectory.Replace('\', '/')
$mappedDebugDirectory = $debugDirectory.Replace('\', '/')
$compilerArguments = @(
    '-std=c++17', '-Wall', '-Wextra', '-g',
    "-fdebug-prefix-map=$mappedSourceDirectory=$mappedDebugDirectory",
    $sourceName, '-o', (Join-Path $debugDirectory 'active.exe')
)
Push-Location -LiteralPath $sourceDirectory
try {
    & g++ @compilerArguments
    $buildExitCode = $LASTEXITCODE
    if ($buildExitCode -eq 0) {
        Copy-Item -LiteralPath $sourcePath -Destination (Join-Path $debugDirectory $sourceName)
    }
} finally {
    Pop-Location
}
exit $buildExitCode
