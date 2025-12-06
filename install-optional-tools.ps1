#Requires -RunAsAdministrator

<#
.SYNOPSIS
    Installs optional advanced system administration tools.

.DESCRIPTION
    This script installs additional specialized tools that may not be needed
    by all administrators but are useful for advanced scenarios.

.NOTES
    - Requires Windows 10 1809+ or Windows 11
    - Must be run as Administrator
    - Winget must be available
#>

[CmdletBinding()]
param()

$ErrorActionPreference = "Continue"

Write-Host "======================================" -ForegroundColor Cyan
Write-Host "Optional Advanced Tools Installation" -ForegroundColor Cyan
Write-Host "======================================" -ForegroundColor Cyan
Write-Host ""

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

# Advanced System Tools
Write-Host "=== Advanced System Tools ===" -ForegroundColor Cyan
Install-Package "Microsoft.PowerToys" "PowerToys"
Install-Package "RARLab.WinRAR" "WinRAR"
Install-Package "voidtools.Everything" "Everything (Fast File Search)"

# Advanced Network Tools
Write-Host ""
Write-Host "=== Advanced Network Tools ===" -ForegroundColor Cyan
Install-Package "Telerik.Fiddler.Everywhere" "Fiddler Everywhere"
Install-Package "angryziber.AngryIPScanner" "Angry IP Scanner"
Install-Package "GNS3.GNS3" "GNS3 (Network Simulator)"

# Advanced Remote Tools
Write-Host ""
Write-Host "=== Advanced Remote Tools ===" -ForegroundColor Cyan
Install-Package "RealVNC.VNCViewer" "VNC Viewer"
Install-Package "TeamViewer.TeamViewer" "TeamViewer"
Install-Package "AnyDeskSoftwareGmbH.AnyDesk" "AnyDesk"

# Infrastructure as Code
Write-Host ""
Write-Host "=== Infrastructure as Code ===" -ForegroundColor Cyan
Install-Package "Hashicorp.Terraform" "Terraform"
Install-Package "Hashicorp.Vagrant" "Vagrant"
Install-Package "Pulumi.Pulumi" "Pulumi"
Install-Package "Ansible.Ansible" "Ansible"

# Kubernetes Tools
Write-Host ""
Write-Host "=== Kubernetes Tools ===" -ForegroundColor Cyan
Install-Package "Kubernetes.kubectl" "kubectl"
Install-Package "Helm.Helm" "Helm"
Install-Package "Mirantis.Lens" "Lens"

# Additional Programming Languages
Write-Host ""
Write-Host "=== Programming Languages ===" -ForegroundColor Cyan
Install-Package "Python.Python.3.12" "Python 3.12"
Install-Package "OpenJS.NodeJS" "Node.js"
Install-Package "GoLang.Go" "Go"

# Additional Database Tools
Write-Host ""
Write-Host "=== Additional Database Tools ===" -ForegroundColor Cyan
Install-Package "MongoDB.Compass.Full" "MongoDB Compass"
Install-Package "RedisInsight.RedisInsight" "Redis Insight"
Install-Package "PostgreSQL.pgAdmin" "pgAdmin 4"

# Security Tools
Write-Host ""
Write-Host "=== Security Tools ===" -ForegroundColor Cyan
Install-Package "Bitwarden.Bitwarden" "Bitwarden Password Manager"
Install-Package "KeePassXCTeam.KeePassXC" "KeePassXC"
Install-Package "Nmap.Nmap" "Nmap"

# Development Tools
Write-Host ""
Write-Host "=== Development Tools ===" -ForegroundColor Cyan
Install-Package "Microsoft.VisualStudio.2022.Community" "Visual Studio 2022 Community"
Install-Package "JetBrains.Toolbox" "JetBrains Toolbox"
Install-Package "Fork.Fork" "Fork Git Client"

# File Sync and Backup
Write-Host ""
Write-Host "=== File Sync and Backup ===" -ForegroundColor Cyan
Install-Package "Google.GoogleDrive" "Google Drive"
Install-Package "Dropbox.Dropbox" "Dropbox"

# Communication Tools
Write-Host ""
Write-Host "=== Communication Tools ===" -ForegroundColor Cyan
Install-Package "SlackTechnologies.Slack" "Slack"
Install-Package "Microsoft.Teams" "Microsoft Teams"
Install-Package "Discord.Discord" "Discord"

Write-Host ""
Write-Host "======================================" -ForegroundColor Green
Write-Host "Optional Tools Installation Complete!" -ForegroundColor Green
Write-Host "======================================" -ForegroundColor Green
Write-Host ""
