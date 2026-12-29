# Download the official GNOME font archive
$url = "https://download.gnome.org/sources/adwaita-fonts/51/adwaita-fonts-51.0.tar.xz"
$archive = "$env:TEMP\adwaita-fonts.tar.xz"
$extract = "$env:TEMP\adwaita-fonts"

Invoke-WebRequest -Uri $url -OutFile $archive

# Extract it
New-Item -ItemType Directory -Force -Path $extract | Out-Null
tar -xf $archive -C $extract

# Find the regular font
$font = Get-ChildItem $extract -Recurse -Filter "AdwaitaMono-Regular.ttf" |
    Select-Object -First 1

if (!$font) {
    throw "Could not find AdwaitaMono-Regular.ttf"
}

# Install for your Windows user
$fontDir = "$env:LOCALAPPDATA\Microsoft\Windows\Fonts"
New-Item -ItemType Directory -Force -Path $fontDir | Out-Null

Copy-Item $font.FullName "$fontDir\AdwaitaMono-Regular.ttf" -Force

# Register the font with Windows
$registry = "HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts"

New-ItemProperty -Path $registry `
    -Name "Adwaita Mono Regular (TrueType)" `
    -Value "AdwaitaMono-Regular.ttf" `
    -PropertyType String -Force

Write-Host "Adwaita Mono installed!"
