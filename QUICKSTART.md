# Quick Setup Guide

## For Complete Beginners

### Step 1: Download the Repository
1. Go to https://github.com/ccaabrw/config_pc
2. Click the green "Code" button
3. Select "Download ZIP"
4. Extract the ZIP file to a location like `C:\config_pc`

### Step 2: Run PowerShell as Administrator
1. Press `Windows + X`
2. Select "Windows PowerShell (Admin)" or "Terminal (Admin)"
3. If prompted by User Account Control, click "Yes"

### Step 3: Navigate to the Repository
```powershell
cd C:\config_pc
```
(Replace with your actual path if different)

### Step 4: Allow Script Execution (One-time setup)
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```
Type `Y` and press Enter when prompted.

### Step 5: Run the Installation
```powershell
.\install-sysadmin-tools.ps1
```

### Step 6: Wait and Restart
- The script will install all tools automatically
- When prompted, restart your computer
- You're done!

## What Gets Installed?

The script installs everything you need for system administration:
- **Terminal Tools**: PowerShell 7, Windows Terminal, Git
- **Remote Access**: PuTTY, WinSCP, mRemoteNG
- **Network Tools**: Wireshark, Postman, Insomnia
- **Code Editors**: VS Code, Notepad++
- **Cloud Tools**: Azure CLI, AWS CLI
- **Monitoring**: Process Explorer, Process Monitor, TCPView
- **Virtualization**: VirtualBox, Docker Desktop
- **Databases**: SQL Server Management Studio, DBeaver
- **Utilities**: 7-Zip, Chrome, Firefox, VLC

## Optional Advanced Tools

If you need additional tools, run:
```powershell
.\install-optional-tools.ps1
```

This installs:
- Infrastructure as Code tools (Terraform, Ansible)
- Kubernetes tools (kubectl, Helm, Lens)
- Programming languages (Python, Node.js, Go)
- Security tools (Nmap, password managers)
- And more!

## Troubleshooting

### "winget: command not found"
**Solution**: Update Windows to the latest version or install winget from the Microsoft Store (App Installer).

### "Scripts are disabled on this system"
**Solution**: Run this command as Administrator:
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Installation Fails or Hangs
**Solution**: 
1. Check your internet connection
2. Close the PowerShell window
3. Open a new PowerShell as Administrator
4. Run the script again

### Some Applications Don't Work
**Solution**: Restart your computer. Many applications need a restart to work properly.

## Need Help?

- Check the main [README.md](README.md) for detailed information
- Review Windows Package Manager docs: https://docs.microsoft.com/en-us/windows/package-manager/

## Pro Tips

1. **Run regularly**: Re-run the script every few months to update all tools
2. **Customize**: Edit `install-sysadmin-tools.ps1` to add or remove tools
3. **Backup first**: Always backup important data before major installations
4. **Test in VM**: If you're unsure, test the script in a virtual machine first
