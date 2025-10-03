# PowerShell script to update EPRI PV-BESS Hybrid submodule
# Usage: Run from the DNVPowerSystemModels root directory

param(
    [switch]$AutoUpdate = $false
)

$submodulePath = "01_Renewable_Energy_Sources/Hybrid_Power_Plants/EPRI_PV_BESS_Hybrid"

Write-Host "=== EPRI PV-BESS Hybrid Submodule Update Script ===" -ForegroundColor Green
Write-Host "Checking for updates to EPRI PV-BESS Hybrid models..." -ForegroundColor Yellow

# Check if submodule directory exists
if (-not (Test-Path $submodulePath)) {
    Write-Host "Error: Submodule directory not found at $submodulePath" -ForegroundColor Red
    Write-Host "Please run 'git submodule update --init --recursive' first." -ForegroundColor Yellow
    exit 1
}

# Navigate to submodule directory
Push-Location $submodulePath

try {
    # Fetch latest changes from EPRI repository
    Write-Host "Fetching latest changes from EPRI repository..." -ForegroundColor Cyan
    git fetch origin 2>$null
    
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Error: Failed to fetch from EPRI repository. Check internet connection." -ForegroundColor Red
        Pop-Location
        exit 1
    }

    # Check for available updates
    $updates = git log HEAD..origin/main --oneline 2>$null
    
    if ($updates) {
        Write-Host "`nUpdates available:" -ForegroundColor Green
        Write-Host $updates -ForegroundColor White
        
        # Get current and latest commit info
        $currentCommit = git rev-parse HEAD
        $latestCommit = git rev-parse origin/main
        $currentDate = git show -s --format=%ci HEAD
        $latestDate = git show -s --format=%ci origin/main
        
        Write-Host "`nCurrent version: $($currentCommit.Substring(0,8)) ($currentDate)" -ForegroundColor Yellow
        Write-Host "Latest version:  $($latestCommit.Substring(0,8)) ($latestDate)" -ForegroundColor Green
        
        # Ask user for confirmation unless auto-update is enabled
        $shouldUpdate = $AutoUpdate
        if (-not $AutoUpdate) {
            $response = Read-Host "`nDo you want to update to the latest version? (y/n)"
            $shouldUpdate = ($response -eq 'y' -or $response -eq 'Y' -or $response -eq 'yes')
        }
        
        if ($shouldUpdate) {
            Write-Host "Updating submodule..." -ForegroundColor Cyan
            git merge origin/main
            
            if ($LASTEXITCODE -eq 0) {
                Pop-Location
                
                # Update main repository to track the new submodule version
                Write-Host "Updating main repository..." -ForegroundColor Cyan
                git add $submodulePath
                $commitMessage = "Update EPRI PV-BESS Hybrid submodule to $($latestCommit.Substring(0,8))"
                git commit -m $commitMessage
                
                if ($LASTEXITCODE -eq 0) {
                    Write-Host "`n[Success] Submodule updated successfully!" -ForegroundColor Green
                    Write-Host "New version: $($latestCommit.Substring(0,8)) ($latestDate)" -ForegroundColor Green
                } else {
                    Write-Host "Warning: Submodule updated but failed to commit to main repository." -ForegroundColor Yellow
                }
            } else {
                Write-Host "Error: Failed to merge updates. Please resolve conflicts manually." -ForegroundColor Red
                Pop-Location
                exit 1
            }
        } else {
            Write-Host "Update cancelled by user." -ForegroundColor Yellow
            Pop-Location
        }
    } else {
        Write-Host "[Success] No updates available. Submodule is up to date." -ForegroundColor Green
        Pop-Location
    }
    
} catch {
    Write-Host "Error occurred: $($_.Exception.Message)" -ForegroundColor Red
    Pop-Location
    exit 1
}

Write-Host "`n=== Update check completed ===" -ForegroundColor Green
