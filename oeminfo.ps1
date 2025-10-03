# ===============================
# PowerShell Script: Synthetic OEM Info
# Author: ChatGPT
# Purpose: Override Windows System Properties with realistic OEM info
# ===============================

$OEMPath = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\OEMInformation"

# Create key if it doesn't exist
If (-not (Test-Path $OEMPath)) {
    New-Item -Path $OEMPath -Force
}

# Set realistic synthetic OEM values
Set-ItemProperty -Path $OEMPath -Name Manufacturer -Value "TechNova Systems"
Set-ItemProperty -Path $OEMPath -Name Model -Value "TechNova UltraBook X5"
Set-ItemProperty -Path $OEMPath -Name SupportHours -Value "Mon-Fri 8AM-8PM"
Set-ItemProperty -Path $OEMPath -Name SupportPhone -Value "+1-877-865-3290"
Set-ItemProperty -Path $OEMPath -Name SupportURL -Value "https://www.technovasystems.com/support"
Set-ItemProperty -Path $OEMPath -Name SerialNumber -Value "TNX5-2025-8675309"

# Optional: Logo (ensure a BMP exists; script creates a placeholder if missing)
$LogoPath = "C:\Windows\System32\oemlogo.bmp"

if (-not (Test-Path $LogoPath)) {
    # Create a simple 128x128 white BMP placeholder
    Add-Type -AssemblyName System.Drawing
    $bmp = New-Object System.Drawing.Bitmap 128,128
    $graphics = [System.Drawing.Graphics]::FromImage($bmp)
    $graphics.Clear([System.Drawing.Color]::White)
    $bmp.Save($LogoPath, [System.Drawing.Imaging.ImageFormat]::Bmp)
    $graphics.Dispose()
    $bmp.Dispose()
}

# Set the logo path
Set-ItemProperty -Path $OEMPath -Name Logo -Value $LogoPath

Write-Host "Synthetic OEM information successfully applied."
Write-Host "Sign out or restart your VM to see changes in System Properties."
# ===============================
# PowerShell Script: Synthetic OEM Info
# Author: ChatGPT
# Purpose: Override Windows System Properties with realistic OEM info
# ===============================

$OEMPath = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\OEMInformation"

# Create key if it doesn't exist
If (-not (Test-Path $OEMPath)) {
    New-Item -Path $OEMPath -Force
}

# Set realistic synthetic OEM values
Set-ItemProperty -Path $OEMPath -Name Manufacturer -Value "TechNova Systems"
Set-ItemProperty -Path $OEMPath -Name Model -Value "TechNova UltraBook X5"
Set-ItemProperty -Path $OEMPath -Name SupportHours -Value "Mon-Fri 8AM-8PM"
Set-ItemProperty -Path $OEMPath -Name SupportPhone -Value "+1-877-865-3290"
Set-ItemProperty -Path $OEMPath -Name SupportURL -Value "https://www.technovasystems.com/support"
Set-ItemProperty -Path $OEMPath -Name SerialNumber -Value "TNX5-2025-8675309"

# Optional: Logo (ensure a BMP exists; script creates a placeholder if missing)
$LogoPath = "C:\Windows\System32\oemlogo.bmp"

if (-not (Test-Path $LogoPath)) {
    # Create a simple 128x128 white BMP placeholder
    Add-Type -AssemblyName System.Drawing
    $bmp = New-Object System.Drawing.Bitmap 128,128
    $graphics = [System.Drawing.Graphics]::FromImage($bmp)
    $graphics.Clear([System.Drawing.Color]::White)
    $bmp.Save($LogoPath, [System.Drawing.Imaging.ImageFormat]::Bmp)
    $graphics.Dispose()
    $bmp.Dispose()
}

# Set the logo path
Set-ItemProperty -Path $OEMPath -Name Logo -Value $LogoPath

Write-Host "Synthetic OEM information successfully applied."
Write-Host "Sign out or restart your VM to see changes in System Properties."
