param(
  [Parameter(Mandatory=$true)]
  [string]$HtmlPath,

  [Parameter(Mandatory=$true)]
  [string]$CssPath,

  [string]$OutPath
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $HtmlPath)) { throw "HTML file not found: $HtmlPath" }
if (-not (Test-Path $CssPath)) { throw "CSS file not found: $CssPath" }

if (-not $OutPath) {
  $dir = Split-Path -Parent (Resolve-Path $HtmlPath)
  $name = [System.IO.Path]::GetFileNameWithoutExtension($HtmlPath)
  $OutPath = Join-Path $dir "$name-single.html"
}

$html = Get-Content -Path $HtmlPath -Raw -Encoding UTF8
$css = Get-Content -Path $CssPath -Raw -Encoding UTF8
$linkFile = [System.IO.Path]::GetFileName($CssPath)
$pattern = '<link\s+rel="stylesheet"\s+href="' + [regex]::Escape($linkFile) + '">'
$single = [regex]::Replace($html, $pattern, "<style>`r`n$css`r`n</style>")

Set-Content -Path $OutPath -Value $single -Encoding UTF8
Get-Item $OutPath | Select-Object FullName, Length
