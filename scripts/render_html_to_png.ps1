param(
  [Parameter(Mandatory=$true)]
  [string]$HtmlPath,

  [Parameter(Mandatory=$true)]
  [string]$OutDir,

  [int]$Scale = 3,
  [string]$PageClass = "page",
  [int]$BaseWidth = 1080,
  [int]$BaseHeight = 1440,
  [string]$ChromePath = "C:\Program Files\Google\Chrome\Application\chrome.exe"
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $HtmlPath)) {
  throw "HTML file not found: $HtmlPath"
}

if (-not (Test-Path $ChromePath)) {
  $fallback = "C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe"
  if (Test-Path $fallback) {
    $ChromePath = $fallback
  } else {
    throw "Chrome or Edge executable not found. Pass -ChromePath explicitly."
  }
}

$root = Split-Path -Parent (Resolve-Path $HtmlPath)
$htmlName = [System.IO.Path]::GetFileNameWithoutExtension($HtmlPath)
$tmpDir = Join-Path $root "$htmlName-render-pages"
$rawDir = Join-Path $root "$htmlName-png-raw-large"
$userData = Join-Path $root ".$htmlName-chrome-export"

New-Item -ItemType Directory -Force -Path $OutDir | Out-Null
New-Item -ItemType Directory -Force -Path $tmpDir | Out-Null
New-Item -ItemType Directory -Force -Path $rawDir | Out-Null
New-Item -ItemType Directory -Force -Path $userData | Out-Null

$html = Get-Content -Path $HtmlPath -Raw -Encoding UTF8

$styleMatch = [regex]::Match($html, "(?s)<style>\s*(.*?)\s*</style>")
if ($styleMatch.Success) {
  $css = $styleMatch.Groups[1].Value
} else {
  $linkMatch = [regex]::Match($html, '<link\s+rel="stylesheet"\s+href="([^"]+)">')
  if (-not $linkMatch.Success) {
    throw "No inline <style> or stylesheet <link> found."
  }
  $cssPath = Join-Path $root $linkMatch.Groups[1].Value
  $css = Get-Content -Path $cssPath -Raw -Encoding UTF8
}

$sectionPattern = "(?s)<section class=`"$PageClass.*?</section>"
$sections = [regex]::Matches($html, $sectionPattern)
if ($sections.Count -eq 0) {
  throw "No sections found for class '$PageClass'."
}

$override = @"
html, body { margin: 0 !important; padding: 0 !important; width: ${BaseWidth}px !important; height: ${BaseHeight}px !important; min-width: 0 !important; overflow: hidden !important; background: #fff !important; }
.deck, .xhs-deck { display: block !important; padding: 0 !important; margin: 0 !important; }
.$PageClass { width: ${BaseWidth}px !important; height: ${BaseHeight}px !important; margin: 0 !important; box-shadow: none !important; }
"@

for ($i = 0; $i -lt $sections.Count; $i++) {
  $n = ($i + 1).ToString("00")
  $pageHtml = @"
<!DOCTYPE html>
<html lang="zh-CN">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=$BaseWidth, initial-scale=1.0">
<title>$htmlName-$n</title>
<style>
$css
$override
</style>
</head>
<body>
<main class="deck">
$($sections[$i].Value)
</main>
</body>
</html>
"@
  Set-Content -Path (Join-Path $tmpDir "page-$n.html") -Value $pageHtml -Encoding UTF8
}

$viewportWidth = $BaseWidth + 18
$viewportHeight = $BaseHeight + 96
$targetWidth = $BaseWidth * $Scale
$targetHeight = $BaseHeight * $Scale

foreach ($page in (Get-ChildItem -Path $tmpDir -Filter "page-*.html" | Sort-Object Name)) {
  $n = [System.IO.Path]::GetFileNameWithoutExtension($page.Name).Replace("page-", "")
  $rawPath = Join-Path $rawDir "raw-$n.png"
  $url = "file:///" + $page.FullName.Replace("\", "/").Replace(" ", "%20")
  $args = @(
    "--headless=new",
    "--disable-gpu",
    "--disable-crash-reporter",
    "--disable-features=Crashpad",
    "--no-sandbox",
    "--hide-scrollbars",
    "--force-device-scale-factor=$Scale",
    "--user-data-dir=$userData",
    "--window-size=$viewportWidth,$viewportHeight",
    "--screenshot=$rawPath",
    $url
  )
  & $ChromePath @args | Out-Null
  Start-Sleep -Milliseconds 250
}

Add-Type -AssemblyName System.Drawing

foreach ($raw in (Get-ChildItem -Path $rawDir -Filter "raw-*.png" | Sort-Object Name)) {
  $n = [System.IO.Path]::GetFileNameWithoutExtension($raw.Name).Replace("raw-", "")
  $outPath = Join-Path $OutDir "$htmlName-$n-${Scale}x.png"
  $src = [System.Drawing.Bitmap]::FromFile($raw.FullName)
  $dest = New-Object System.Drawing.Bitmap $targetWidth, $targetHeight, ([System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
  $g = [System.Drawing.Graphics]::FromImage($dest)
  $g.DrawImage($src, 0, 0, [System.Drawing.Rectangle]::new(0, 0, $targetWidth, $targetHeight), [System.Drawing.GraphicsUnit]::Pixel)
  $dest.Save($outPath, [System.Drawing.Imaging.ImageFormat]::Png)
  $g.Dispose()
  $dest.Dispose()
  $src.Dispose()
}

function Test-IsWhite($c) {
  return ($c.R -gt 248 -and $c.G -gt 248 -and $c.B -gt 248)
}

Get-ChildItem -Path $OutDir -Filter "*.png" | Sort-Object Name | ForEach-Object {
  $img = [System.Drawing.Bitmap]::FromFile($_.FullName)
  $w = $img.Width
  $h = $img.Height

  $rightWhite = 0
  for ($x = $w - 1; $x -ge 0; $x--) {
    $all = $true
    for ($y = 0; $y -lt $h; $y += 180) {
      if (-not (Test-IsWhite $img.GetPixel($x, $y))) { $all = $false; break }
    }
    if ($all) { $rightWhite++ } else { break }
  }

  $bottomWhite = 0
  for ($y = $h - 1; $y -ge 0; $y--) {
    $all = $true
    for ($x = 0; $x -lt $w; $x += 180) {
      if (-not (Test-IsWhite $img.GetPixel($x, $y))) { $all = $false; break }
    }
    if ($all) { $bottomWhite++ } else { break }
  }

  [PSCustomObject]@{
    Name = $_.Name
    Width = $w
    Height = $h
    RightWhite = $rightWhite
    BottomWhite = $bottomWhite
    Length = $_.Length
    FullName = $_.FullName
  }
  $img.Dispose()
}
