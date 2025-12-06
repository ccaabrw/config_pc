# Windows Workstation Configuration

This repository contains scripts and configurations for setting up a Windows workstation with a standard set of system administration tools.

## Overview

The configuration includes installation and setup of essential tools for:
- System administration
- Remote access and management
- Network diagnostics
- Cloud infrastructure management
- Development and scripting
- Virtualization
- Database management

## Prerequisites

- Windows 10 (version 1809 or later) or Windows 11
- Administrator privileges
- Windows Package Manager (winget) - included by default in Windows 11 and recent Windows 10 updates

If winget is not installed, download it from: https://github.com/microsoft/winget-cli/releases

## Quick Start

### Installing All Tools

Open PowerShell as Administrator and run:

```powershell
# Navigate to the repository directory
cd path\to\config_pc

# Execute the installation script
.\install-sysadmin-tools.ps1
```

### Skip Package Upgrades

To skip upgrading existing packages:

```powershell
.\install-sysadmin-tools.ps1 -SkipUpgrade
```

## Included Applications

### Core System Tools
- **PowerShell 7** - Modern PowerShell environment
- **Windows Terminal** - Modern terminal application
- **Git** - Version control system
- **GitHub CLI** - GitHub command-line interface

### Code Editors
- **Visual Studio Code** - Powerful code editor with extensions
- **Notepad++** - Advanced text editor

### Remote Access Tools
- **PuTTY** - SSH and telnet client
- **WinSCP** - SFTP and SCP client
- **mRemoteNG** - Multi-protocol remote connections manager

### Network Tools
- **Wireshark** - Network protocol analyzer
- **Insomnia** - API testing and debugging tool
- **Postman** - API development and testing platform

### System Monitoring
- **Process Explorer** - Advanced process viewer (Sysinternals)
- **Process Monitor** - Real-time file system and registry monitoring (Sysinternals)
- **TCPView** - Network connection viewer (Sysinternals)

### Virtualization
- **VirtualBox** - Open-source virtualization platform
- **Docker Desktop** - Container platform

### Cloud CLI Tools
- **Azure CLI** - Microsoft Azure command-line interface
- **AWS CLI** - Amazon Web Services command-line interface

### Utilities
- **7-Zip** - File archiver with high compression ratio
- **Firefox** - Web browser
- **Google Chrome** - Web browser
- **VLC Media Player** - Multimedia player

### Database Tools
- **SQL Server Management Studio** - Microsoft SQL Server management
- **DBeaver** - Universal database management tool

## Customization

To customize the installed applications, edit the `install-sysadmin-tools.ps1` script:

1. Comment out packages you don't need by adding `#` at the start of the `Install-Package` line
2. Add new packages using the format:
   ```powershell
   Install-Package "PackageId" "Display Name"
   ```

To find package IDs, use:
```powershell
winget search <application-name>
```

## Post-Installation

### Recommended Configuration Steps

1. **Configure Git:**
   ```bash
   git config --global user.name "Your Name"
   git config --global user.email "your.email@example.com"
   ```

2. **Set PowerShell 7 as default in Windows Terminal:**
   - Open Windows Terminal
   - Go to Settings
   - Set PowerShell 7 as the default profile

3. **Install VSCode Extensions:**
   - PowerShell
   - Remote - SSH
   - GitLens
   - Docker
   - YAML

4. **Configure SSH Keys:**
   ```powershell
   ssh-keygen -t ed25519 -C "your.email@example.com"
   ```

5. **Sign in to Cloud CLIs:**
   ```powershell
   # Azure
   az login
   
   # AWS
   aws configure
   ```

## Troubleshooting

### Winget Not Found
If you get an error that winget is not recognized:
1. Update Windows to the latest version
2. Install App Installer from the Microsoft Store
3. Or download winget from: https://github.com/microsoft/winget-cli/releases

### Execution Policy Error
If you cannot run PowerShell scripts:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Package Installation Fails
- Check your internet connection
- Ensure you have sufficient disk space
- Try running the script again
- Check the specific package's requirements

### Applications Not Launching
Some applications may require:
- A system restart
- Additional dependencies
- Manual configuration

## Manual Installation

If you prefer to install applications individually:

```powershell
# Example: Install only Git and VSCode
winget install --id=Git.Git --exact
winget install --id=Microsoft.VisualStudioCode --exact
```

## Uninstallation

To uninstall any application:

```powershell
winget uninstall <PackageId>

# Example
winget uninstall Git.Git
```

## Contributing

To add or modify the configuration:
1. Fork the repository
2. Make your changes
3. Test the installation script
4. Submit a pull request

## License

This configuration is provided as-is for system administration purposes.

## Additional Resources

- [Winget Documentation](https://docs.microsoft.com/en-us/windows/package-manager/)
- [PowerShell Documentation](https://docs.microsoft.com/en-us/powershell/)
- [Windows Terminal Documentation](https://docs.microsoft.com/en-us/windows/terminal/)
- [Sysinternals Suite](https://docs.microsoft.com/en-us/sysinternals/)