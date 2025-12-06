#Requires -RunAsAdministrator

<#
.SYNOPSIS
    Configures a Windows workstation with standard system administration tools.

.DESCRIPTION
    This script installs a comprehensive set of applications for systems administration
    using the winget package manager (Windows Package Manager).

.NOTES
    - Requires Windows 10 1809+ or Windows 11
    - Must be run as Administrator
    - Winget must be available (included in Windows 11 and recent Windows 10 updates)
#>

[CmdletBinding()]
param(
    [switch]$SkipUpgrade
)

$ErrorActionPreference = "Continue"

Write-Host "======================================" -ForegroundColor Cyan
Write-Host "Windows Sysadmin Workstation Setup" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""

# Function to check if winget is available
function Test-WingetAvailable {
    try {
        $wingetVersion = winget --version
        Write-Host "✓ Winget is available (version: $wingetVersion)" -ForegroundColor Green
        return $true
    }
    catch {
        Write-Host "✗ Winget is not available" -ForegroundColor Red
        Write-Host "Please install winget from: https://github.com/microsoft/winget-cli/releases" -ForegroundColor Yellow
        return $false
    }
}

# Function to install a package
function Install-Package {
    param(
        [string]$PackageId,
        [string]$DisplayName
    )
    
    Write-Host "Installing $DisplayName..." -ForegroundColor Yellow
    try {
        winget install --id=$PackageId --exact --accept-package-agreements --accept-source-agreements --silent
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  ✓ $DisplayName installed successfully" -ForegroundColor Green
        }
        else {
            Write-Host "  ! $DisplayName may already be installed or encountered an issue" -ForegroundColor Yellow
        }
    }
    catch {
        Write-Host "  ✗ Failed to install $DisplayName" -ForegroundColor Red
    }
}

# Check if winget is available
if (-not (Test-WingetAvailable)) {
    Write-Host ""
    Write-Host "Cannot proceed without winget. Exiting." -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Starting installation of system administration tools..." -ForegroundColor Cyan
Write-Host ""

# Core System Tools
Write-Host "=== Core System Tools ===" -ForegroundColor Cyan
Install-Package "Microsoft.PowerShell" "PowerShell 7"
Install-Package "Microsoft.WindowsTerminal" "Windows Terminal"
Install-Package "Git.Git" "Git"
Install-Package "GitHub.cli" "GitHub CLI"

# Code Editors and IDEs
Write-Host ""
Write-Host "=== Code Editors ===" -ForegroundColor Cyan
Install-Package "Microsoft.VisualStudioCode" "Visual Studio Code"
Install-Package "Notepad++.Notepad++" "Notepad++"

# Remote Access Tools
Write-Host ""
Write-Host "=== Remote Access Tools ===" -ForegroundColor Cyan
Install-Package "PuTTY.PuTTY" "PuTTY"
Install-Package "WinSCP.WinSCP" "WinSCP"
Install-Package "mRemoteNG.mRemoteNG" "mRemoteNG"

# Network Tools
Write-Host ""
Write-Host "=== Network Tools ===" -ForegroundColor Cyan
Install-Package "WiresharkFoundation.Wireshark" "Wireshark"
Install-Package "Insomnia.Insomnia" "Insomnia"
Install-Package "Postman.Postman" "Postman"

# System Monitoring and Management
Write-Host ""
Write-Host "=== System Monitoring Tools ===" -ForegroundColor Cyan
Install-Package "Microsoft.Sysinternals.ProcessExplorer" "Process Explorer"
Install-Package "Microsoft.Sysinternals.ProcessMonitor" "Process Monitor"
Install-Package "Microsoft.Sysinternals.TCPView" "TCPView"

# Virtualization Tools
Write-Host ""
Write-Host "=== Virtualization ===" -ForegroundColor Cyan
Install-Package "Oracle.VirtualBox" "VirtualBox"
Install-Package "Docker.DockerDesktop" "Docker Desktop"

# Cloud CLI Tools
Write-Host ""
Write-Host "=== Cloud CLI Tools ===" -ForegroundColor Cyan
Install-Package "Microsoft.AzureCLI" "Azure CLI"
Install-Package "Amazon.AWSCLI" "AWS CLI"

# Utilities
Write-Host ""
Write-Host "=== Utilities ===" -ForegroundColor Cyan
Install-Package "7zip.7zip" "7-Zip"
Install-Package "Mozilla.Firefox" "Firefox"
Install-Package "Google.Chrome" "Google Chrome"
Install-Package "VideoLAN.VLC" "VLC Media Player"

# Database Tools
Write-Host ""
Write-Host "=== Database Tools ===" -ForegroundColor Cyan
Install-Package "Microsoft.SQLServerManagementStudio" "SQL Server Management Studio"
Install-Package "dbeaver.dbeaver" "DBeaver"

# Optional: Upgrade all packages
if (-not $SkipUpgrade) {
    Write-Host ""
    Write-Host "=== Upgrading Existing Packages ===" -ForegroundColor Cyan
    Write-Host "Checking for package updates..." -ForegroundColor Yellow
    winget upgrade --all --accept-package-agreements --accept-source-agreements
}

Write-Host ""
Write-Host "======================================" -ForegroundColor Green
Write-Host "Installation Complete!" -ForegroundColor Green
Write-Host "======================================" -ForegroundColor Green
Write-Host ""
Write-Host "Some applications may require a system restart to function properly." -ForegroundColor Yellow
Write-Host "It's recommended to restart your computer now." -ForegroundColor Yellow
Write-Host ""

# Ask user if they want to restart
$restart = Read-Host "Would you like to restart now? (y/n)"
if ($restart -eq 'y' -or $restart -eq 'Y') {
    Write-Host "Restarting in 10 seconds... (Press Ctrl+C to cancel)" -ForegroundColor Yellow
    Start-Sleep -Seconds 10
    Restart-Computer -Force
}
