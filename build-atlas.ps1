$ErrorActionPreference = 'Stop'
$project = Join-Path $PSScriptRoot 'src/Atlas.App/Atlas.App.csproj'
$output = Join-Path $PSScriptRoot 'artifacts/win-x64'

dotnet publish $project `
  --configuration Release `
  --runtime win-x64 `
  --self-contained true `
  --output $output `
  -p:PublishSingleFile=true `
  -p:IncludeNativeLibrariesForSelfExtract=true `
  -p:EnableCompressionInSingleFile=true

if ($LASTEXITCODE -ne 0) { throw 'Atlas publish failed.' }
Write-Host "Atlas executable created at: $(Join-Path $output 'Atlas.App.exe')"
