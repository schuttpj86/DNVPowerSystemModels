# PowerShell script to generate a comprehensive inventory of all models in the DNV Power System Models repository
# This script dynamically discovers models and generates a structured inventory report
# Usage: Run from the DNVPowerSystemModels root directory

param(
    [string]$OutputFormat = "markdown",  # Options: "markdown", "html", "json", "csv"
    [string]$OutputFile = "MODEL_INVENTORY.md"
)

# Color-coded console output
function Write-ColorOutput($ForegroundColor, $Message) {
    $fc = $host.UI.RawUI.ForegroundColor
    $host.UI.RawUI.ForegroundColor = $ForegroundColor
    Write-Output $Message
    $host.UI.RawUI.ForegroundColor = $fc
}

Write-ColorOutput Green "=== DNV Power System Models - Inventory Generator ==="
Write-ColorOutput Cyan "Scanning repository for models..."

# Model category descriptions (fallback if README not available)
$categoryDescriptions = @{
    "01_Renewable_Energy_Sources" = @{
        "Name" = "Renewable Energy Sources"
        "Description" = "Models for renewable energy generation technologies including solar, wind, battery storage, and hybrid power plants."
    }
    "02_Conventional_Generation" = @{
        "Name" = "Conventional Generation"
        "Description" = "Traditional power generation technologies including synchronous generators, gas turbines, steam turbines, and diesel generators."
    }
    "03_Transmission_Systems" = @{
        "Name" = "Transmission Systems"
        "Description" = "High voltage transmission and distribution system components including HVDC, HVAC lines, transformers, and submarine cables."
    }
    "04_Power_Electronics" = @{
        "Name" = "Power Electronics"
        "Description" = "Power electronic devices and their control systems including inverters, converters, and FACTS devices."
    }
    "05_Control_Systems" = @{
        "Name" = "Control Systems"
        "Description" = "Advanced control systems for modern power systems including grid-forming, grid-following, and protection systems."
    }
    "06_Loads_and_Demand" = @{
        "Name" = "Loads and Demand"
        "Description" = "Various load models representing different types of electrical consumers including static, dynamic, and motor loads."
    }
    "07_Test_Cases_and_Validation" = @{
        "Name" = "Test Cases and Validation"
        "Description" = "Benchmark models, validation results, and test cases for verifying model accuracy and performance."
    }
}

# Model type descriptions from README parsing
$modelTypeDescriptions = @{
    "PV_Solar" = "Photovoltaic solar panel models with inverters, grid-tied and standalone PV systems, and MPPT controllers."
    "Wind_Power" = "Wind turbine generator models including Type 3 and Type 4 turbines for offshore and onshore configurations."
    "Battery_Storage" = "Battery energy storage system (BESS) models with different chemistries and battery management systems for grid-scale and distributed applications."
    "Hybrid_Power_Plants" = "Combined renewable energy systems including PV + Battery, Wind + Battery, and multi-source hybrid configurations with integrated control strategies."
    "Synchronous_Generators" = "Salient pole and round rotor synchronous generators with excitation systems, governors, and transient stability models."
    "Gas_Turbines" = "Single and combined cycle gas turbines including fast-start peaking units and industrial gas turbine models with emissions modeling."
    "Steam_Turbines" = "Thermal power plant models with reheat and non-reheat configurations including steam turbine governors and boiler models."
    "Diesel_Generators" = "Emergency and backup generator models for islanded operation, load sharing, and marine/industrial applications."
    "HVDC_Systems" = "High voltage DC transmission systems including LCC and VSC HVDC technologies with multi-terminal configurations and advanced control schemes."
    "HVAC_Lines" = "High voltage AC transmission line models including overhead lines, cable models, and frequency-dependent distributed parameter line models."
    "Transformers" = "Power transformer models including auto-transformers, on-load tap changers (OLTC), and phase-shifting transformer configurations."
    "Submarine_Cables" = "Submarine power cable models with thermal modeling, reactive power compensation, and cable fault analysis capabilities."
    "Inverters" = "Grid-tied and standalone inverter models with multi-level topologies and various inverter control strategies."
    "Converters" = "AC/DC, DC/DC, and bidirectional converter models including resonant converter topologies."
    "FACTS_Devices" = "Flexible AC Transmission Systems including SVC, STATCOM, UPFC, and TCSC for power quality and system stability enhancement."
    "Grid_Forming_Controls" = "Virtual synchronous machine (VSM) controls, droop control strategies, virtual inertia, and microgrid formation controls."
    "Grid_Following_Controls" = "Phase-locked loop (PLL) models, current control loops, power control strategies, and fault ride-through capabilities."
    "Protection_Systems" = "Overcurrent, distance, differential, and wide-area protection systems for power system protection."
    "Static_Loads" = "Constant impedance, constant current, constant power, and composite load models for steady-state analysis."
    "Dynamic_Loads" = "Motor loads, thermostatically controlled loads, electronic loads, and load frequency dependence models for dynamic studies."
    "Motor_Loads" = "Induction motor and synchronous motor models for industrial and commercial motor-driven load representation."
    "Benchmark_Models" = "Standard benchmark test cases and reference models for validation and comparison purposes."
    "Validation_Results" = "Documented validation results, performance metrics, and accuracy assessments for various power system models."
}

# Function to extract model files
function Get-ModelFiles($path) {
    $modelFiles = @()
    $extensions = @("*.pscx", "*.dyr", "*.raw", "*.sav", "*.dyd", "*.iidm", "*.m", "*.slx", "*.mdl", "*.pdf", "*.xlsx")
    
    foreach ($ext in $extensions) {
        $files = Get-ChildItem -Path $path -Filter $ext -Recurse -ErrorAction SilentlyContinue
        $modelFiles += $files
    }
    
    return $modelFiles
}

# Function to detect if a directory contains models
function Test-ModelDirectory($path) {
    $modelFiles = Get-ModelFiles $path
    return ($modelFiles.Count -gt 0)
}

# Function to get submodule information
function Get-SubmoduleInfo($path) {
    $gitPath = Join-Path $path ".git"
    if (Test-Path $gitPath) {
        Push-Location $path
        try {
            $remoteUrl = git config --get remote.origin.url 2>$null
            $currentCommit = git rev-parse --short HEAD 2>$null
            Pop-Location
            return @{
                "IsSubmodule" = $true
                "RemoteUrl" = $remoteUrl
                "Commit" = $currentCommit
            }
        } catch {
            Pop-Location
            return @{ "IsSubmodule" = $false }
        }
    }
    return @{ "IsSubmodule" = $false }
}

# Initialize inventory structure
$inventory = @{
    "GeneratedDate" = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    "RepositoryPath" = (Get-Location).Path
    "Categories" = @()
    "TotalModels" = 0
}

# Scan all category directories
$categoryDirs = Get-ChildItem -Path . -Directory | Where-Object { $_.Name -match "^\d{2}_" } | Sort-Object Name

foreach ($categoryDir in $categoryDirs) {
    Write-ColorOutput Yellow "  Scanning: $($categoryDir.Name)..."
    
    $category = @{
        "Id" = $categoryDir.Name
        "Name" = $categoryDescriptions[$categoryDir.Name].Name
        "Description" = $categoryDescriptions[$categoryDir.Name].Description
        "ModelTypes" = @()
    }
    
    # Scan subdirectories for model types
    $modelTypeDirs = Get-ChildItem -Path $categoryDir.FullName -Directory | Sort-Object Name
    
    foreach ($modelTypeDir in $modelTypeDirs) {
        # Check if this directory or its subdirectories contain models
        $hasModels = Test-ModelDirectory $modelTypeDir.FullName
        
        if ($hasModels) {
            $modelFiles = Get-ModelFiles $modelTypeDir.FullName
            $submoduleInfo = Get-SubmoduleInfo $modelTypeDir.FullName
            
            # Get description
            $description = $modelTypeDescriptions[$modelTypeDir.Name]
            if (-not $description) {
                $description = "Power system models for $($modelTypeDir.Name -replace '_', ' ')."
            }
            
            # Count model files by type
            $fileTypes = $modelFiles | Group-Object Extension | ForEach-Object {
                @{
                    "Extension" = $_.Name
                    "Count" = $_.Count
                }
            }
            
            $modelType = @{
                "Name" = $modelTypeDir.Name
                "Description" = $description
                "Path" = $modelTypeDir.FullName -replace [regex]::Escape((Get-Location).Path + "\"), ""
                "FileCount" = $modelFiles.Count
                "FileTypes" = $fileTypes
                "IsSubmodule" = $submoduleInfo.IsSubmodule
            }
            
            if ($submoduleInfo.IsSubmodule) {
                $modelType["SubmoduleUrl"] = $submoduleInfo.RemoteUrl
                $modelType["SubmoduleCommit"] = $submoduleInfo.Commit
            }
            
            $category.ModelTypes += $modelType
            $inventory.TotalModels++
        }
    }
    
    if ($category.ModelTypes.Count -gt 0) {
        $inventory.Categories += $category
    }
}

Write-ColorOutput Green "`nInventory scan complete!"
Write-ColorOutput Cyan "Total model categories found: $($inventory.TotalModels)"

# Generate output based on format
Write-ColorOutput Cyan "`nGenerating inventory report: $OutputFile"

switch ($OutputFormat.ToLower()) {
    "markdown" {
        $output = @"
# DNV Power System Models - Repository Inventory

**Generated:** $($inventory.GeneratedDate)  
**Repository Path:** ``$($inventory.RepositoryPath)``  
**Total Model Categories:** $($inventory.TotalModels)

---

## Table of Contents

"@
        # Generate TOC
        foreach ($category in $inventory.Categories) {
            $output += "- [$($category.Name)](#$($category.Name.ToLower() -replace ' ', '-'))`n"
        }
        
        $output += "`n---`n`n"
        
        # Generate detailed sections
        foreach ($category in $inventory.Categories) {
            $output += "## $($category.Name)`n`n"
            $output += "**Description:** $($category.Description)`n`n"
            
            foreach ($modelType in $category.ModelTypes) {
                $output += "### $($modelType.Name -replace '_', ' ')`n`n"
                $output += "**Description:** $($modelType.Description)`n`n"
                $output += "**Location:** ``$($modelType.Path)``  `n"
                $output += "**File Count:** $($modelType.FileCount)  `n"
                
                if ($modelType.FileTypes.Count -gt 0) {
                    $output += "**File Types:** "
                    $fileTypeStr = ($modelType.FileTypes | ForEach-Object { "$($_.Extension) ($($_.Count))" }) -join ", "
                    $output += "$fileTypeStr  `n"
                }
                
                if ($modelType.IsSubmodule) {
                    $output += "**Type:** Submodule  `n"
                    $output += "**Source Repository:** $($modelType.SubmoduleUrl)  `n"
                    $output += "**Current Commit:** ``$($modelType.SubmoduleCommit)``  `n"
                }
                
                $output += "`n"
            }
            
            $output += "---`n`n"
        }
        
        $output += @"
## Usage Notes

This inventory is automatically generated by the ``scripts/generate_model_inventory.ps1`` script.  
To update this inventory, run: ``.\scripts\generate_model_inventory.ps1``

### Model File Types

- **.pscx** - PSS®E simulation case files
- **.dyr** - PSS®E dynamic model data files
- **.raw** - PSS®E power flow raw data files
- **.sav** - PSS®E saved case files
- **.dyd** - Dynamic model definition files
- **.iidm** - IIDM (iTesla Internal Data Model) files
- **.m** - MATLAB script files
- **.slx/.mdl** - Simulink model files
- **.pdf** - Documentation and user manuals
- **.xlsx** - Data sheets and specifications

---

*Last updated: $($inventory.GeneratedDate)*
"@
        
        $output | Out-File -FilePath $OutputFile -Encoding UTF8
    }
    
    "json" {
        $OutputFile = $OutputFile -replace "\.md$", ".json"
        $inventory | ConvertTo-Json -Depth 10 | Out-File -FilePath $OutputFile -Encoding UTF8
    }
    
    "csv" {
        $OutputFile = $OutputFile -replace "\.md$", ".csv"
        $csvData = @()
        foreach ($category in $inventory.Categories) {
            foreach ($modelType in $category.ModelTypes) {
                $csvData += [PSCustomObject]@{
                    Category = $category.Name
                    ModelType = $modelType.Name
                    Description = $modelType.Description
                    Path = $modelType.Path
                    FileCount = $modelType.FileCount
                    IsSubmodule = $modelType.IsSubmodule
                }
            }
        }
        $csvData | Export-Csv -Path $OutputFile -NoTypeInformation -Encoding UTF8
    }
    
    "html" {
        $OutputFile = $OutputFile -replace "\.md$", ".html"
        # HTML generation can be added here if needed
        Write-ColorOutput Yellow "HTML format not yet implemented. Using Markdown format."
        $OutputFormat = "markdown"
    }
}

Write-ColorOutput Green "`n[Success] Inventory report generated: $OutputFile"
Write-ColorOutput Cyan "Format: $OutputFormat"
Write-ColorOutput Green "`n=== Inventory generation completed ==="
