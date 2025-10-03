# EPRI PV-BESS Hybrid Submodule Management

## Overview

The EPRI PV-BESS Hybrid models are included in this repository as a **git submodule**. This approach allows us to:

- Keep the original EPRI repository structure intact
- Receive updates from the upstream EPRI repository
- Maintain clear attribution and licensing
- Organize the models within our DNV folder structure

## Submodule Location

```
01_Renewable_Energy_Sources/Hybrid_Power_Plants/EPRI_PV_BESS_Hybrid/
```

## Contents

The EPRI PV-BESS Hybrid submodule contains:

- **PV_BESS_Hybrid.pscx** - Main PowerSuite model file
- **Hybrid PV-BESS - User Manual.pdf** - Comprehensive user documentation
- **Hybrid PV-BESS_3rd Party Software.xlsx** - Third-party software dependencies

## Updating the Submodule

### To check for updates from EPRI:

```powershell
# Navigate to the submodule directory
cd "01_Renewable_Energy_Sources/Hybrid_Power_Plants/EPRI_PV_BESS_Hybrid"

# Fetch latest changes from EPRI repository
git fetch origin

# Check what's new
git log HEAD..origin/main --oneline

# If updates are available, merge them
git merge origin/main
```

### To update the main repository with new submodule version:

```powershell
# Navigate back to main repository root
cd "../../.."

# Add and commit the submodule update
git add "01_Renewable_Energy_Sources/Hybrid_Power_Plants/EPRI_PV_BESS_Hybrid"
git commit -m "Update EPRI PV-BESS Hybrid submodule to latest version"
```

### Automated Update Script

You can create a PowerShell script to automate the update process:

```powershell
# update_epri_submodule.ps1
$submodulePath = "01_Renewable_Energy_Sources/Hybrid_Power_Plants/EPRI_PV_BESS_Hybrid"

Write-Host "Checking for updates to EPRI PV-BESS Hybrid models..."

# Navigate to submodule
Push-Location $submodulePath

# Fetch and check for updates
git fetch origin
$updates = git log HEAD..origin/main --oneline

if ($updates) {
    Write-Host "Updates available:"
    Write-Host $updates
    
    # Ask user if they want to update
    $response = Read-Host "Do you want to update? (y/n)"
    if ($response -eq 'y' -or $response -eq 'Y') {
        git merge origin/main
        Pop-Location
        
        # Update main repository
        git add $submodulePath
        git commit -m "Update EPRI PV-BESS Hybrid submodule to latest version"
        Write-Host "Submodule updated successfully!"
    }
} else {
    Write-Host "No updates available."
}

Pop-Location
```

## Working with the Models

### To use the EPRI models:

1. **PowerSuite Integration:**
   - Open PowerSuite
   - Load the `PV_BESS_Hybrid.pscx` file
   - Follow the user manual for setup and configuration

2. **Model Documentation:**
   - Refer to `Hybrid PV-BESS - User Manual.pdf` for detailed instructions
   - Check `Hybrid PV-BESS_3rd Party Software.xlsx` for dependencies

3. **Integration with DNV Models:**
   - Use these models as reference for developing DNV-specific versions
   - Validate DNV models against EPRI benchmarks
   - Maintain compatibility with EPRI parameter sets

## Best Practices

### Regular Update Schedule

- **Monthly Check:** First Monday of each month, check for EPRI updates
- **Before Major Projects:** Always update before starting new analysis projects
- **After EPRI Releases:** Monitor EPRI announcements for model updates

### Version Control

- Always commit submodule updates with descriptive messages
- Tag major submodule updates for easy rollback if needed
- Document any local modifications or adaptations

### Backup Strategy

- The submodule approach provides automatic backup of EPRI models
- Original EPRI repository serves as the authoritative source
- Local DNV repository maintains our organizational structure

## Troubleshooting

### Common Issues

1. **Submodule appears empty after cloning:**
   ```powershell
   git submodule update --init --recursive
   ```

2. **Permission issues with EPRI repository:**
   - Ensure you have access to the public EPRI repository
   - Check internet connectivity

3. **Merge conflicts during updates:**
   - Review conflicts carefully
   - Prioritize EPRI's updates unless you have specific DNV modifications
   - Document any resolution decisions

### Getting Help

- For EPRI model questions: Refer to EPRI documentation and support
- For DNV integration questions: Contact DNV Power Systems team
- For git submodule issues: Check git documentation or IT support

## License and Attribution

The EPRI PV-BESS Hybrid models are subject to EPRI's licensing terms. Please ensure compliance with:

- EPRI license agreements
- Attribution requirements
- Distribution restrictions
- Commercial use limitations

Always credit EPRI appropriately when using these models in DNV projects or publications.

---

**Last Updated:** October 2025  
**Responsible Team:** DNV Power Systems Engineering  
**EPRI Repository:** https://github.com/epri-dev/PV-BESS-Hybrid.git