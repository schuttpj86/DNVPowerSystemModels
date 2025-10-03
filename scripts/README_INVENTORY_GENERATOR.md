# Model Inventory Generator - User Guide

## Overview

The `generate_model_inventory.ps1` script is a dynamic PowerShell tool that automatically scans the DNV Power System Models repository and creates a comprehensive, structured inventory of all models. The script is designed to automatically detect new models as they are added to the repository without requiring any manual configuration.

## Features

- **Automatic Discovery**: Dynamically scans all category directories and subdirectories
- **Model Type Detection**: Identifies various model file formats (`.pscx`, `.dyr`, `.raw`, `.sav`, `.dyd`, `.iidm`, `.m`, `.slx`, `.mdl`, `.pdf`, `.xlsx`)
- **Submodule Recognition**: Detects and tracks Git submodules with their source repositories and commit versions
- **Multiple Output Formats**: Supports Markdown, JSON, and CSV output formats
- **Structured Organization**: Organizes models by category and type with descriptions
- **File Statistics**: Counts and categorizes model files by type
- **Clean Formatting**: Generates professional, easy-to-read reports

## Usage

### Basic Usage

Run from the repository root directory:

```powershell
.\scripts\generate_model_inventory.ps1
```

This will generate a `MODEL_INVENTORY.md` file in the repository root.

### Advanced Usage

#### Specify Output Format

```powershell
# Generate as Markdown (default)
.\scripts\generate_model_inventory.ps1 -OutputFormat markdown

# Generate as JSON
.\scripts\generate_model_inventory.ps1 -OutputFormat json

# Generate as CSV
.\scripts\generate_model_inventory.ps1 -OutputFormat csv
```

#### Specify Output Filename

```powershell
.\scripts\generate_model_inventory.ps1 -OutputFile "MyInventory.md"

.\scripts\generate_model_inventory.ps1 -OutputFormat json -OutputFile "inventory_data.json"
```

## Output Format Details

### Markdown Format (Default)

The Markdown output includes:
- **Header Section**: Generation timestamp, repository path, total model count
- **Table of Contents**: Quick navigation links to all categories
- **Category Sections**: Detailed information for each category
  - Category name and description
  - Model type sections with descriptions
  - File locations and counts
  - File type breakdowns
  - Submodule information (if applicable)
- **Usage Notes**: Instructions for updating the inventory and file type descriptions

### JSON Format

The JSON output provides a structured data format suitable for:
- Programmatic access
- Integration with other tools
- Data analysis and processing

Structure:
```json
{
  "GeneratedDate": "2025-10-03 12:00:00",
  "RepositoryPath": "...",
  "TotalModels": 5,
  "Categories": [
    {
      "Id": "01_Renewable_Energy_Sources",
      "Name": "Renewable Energy Sources",
      "Description": "...",
      "ModelTypes": [...]
    }
  ]
}
```

### CSV Format

The CSV output provides a flat table format suitable for:
- Excel analysis
- Database imports
- Quick filtering and sorting

Columns:
- Category
- ModelType
- Description
- Path
- FileCount
- IsSubmodule

## How It Works

### 1. Directory Scanning

The script scans all directories matching the pattern `##_*` (e.g., `01_Renewable_Energy_Sources`, `02_Conventional_Generation`, etc.)

### 2. Model Detection

For each subdirectory, the script searches for model files with recognized extensions:
- Simulation files: `.pscx`, `.dyr`, `.raw`, `.sav`, `.dyd`, `.iidm`
- MATLAB/Simulink: `.m`, `.slx`, `.mdl`
- Documentation: `.pdf`, `.xlsx`

### 3. Submodule Detection

The script checks for Git submodules by:
- Looking for `.git` directories
- Extracting remote repository URLs
- Capturing current commit information

### 4. Description Mapping

Model descriptions are maintained in the script's internal dictionary for consistency. These can be easily updated as new model types are added.

### 5. Report Generation

The script compiles all discovered information and formats it according to the selected output format.

## Automatic Updates

The script is designed to be future-proof:

1. **New Categories**: Automatically detected if they follow the naming pattern `##_Category_Name`
2. **New Model Types**: Automatically discovered if they contain recognized file types
3. **New Submodules**: Automatically identified and tracked
4. **No Manual Configuration**: Just run the script to get an updated inventory

## Customization

### Adding New File Extensions

Edit the `$extensions` array in the `Get-ModelFiles` function:

```powershell
$extensions = @("*.pscx", "*.dyr", "*.raw", "*.sav", "*.dyd", "*.iidm", "*.m", "*.slx", "*.mdl", "*.pdf", "*.xlsx", "*.new_extension")
```

### Adding Model Type Descriptions

Edit the `$modelTypeDescriptions` hashtable:

```powershell
$modelTypeDescriptions = @{
    "New_Model_Type" = "Description of the new model type and its applications."
    # ... existing entries
}
```

### Adding Category Descriptions

Edit the `$categoryDescriptions` hashtable:

```powershell
$categoryDescriptions = @{
    "09_New_Category" = @{
        "Name" = "New Category Name"
        "Description" = "Description of the new category."
    }
    # ... existing entries
}
```

## Best Practices

1. **Run After Updates**: Execute the script after adding new models or updating submodules
2. **Commit Inventory**: Include the generated `MODEL_INVENTORY.md` in your repository commits
3. **Regular Updates**: Schedule periodic inventory updates to keep documentation current
4. **Review Output**: Review the generated inventory to ensure all models are properly categorized
5. **Version Control**: Track inventory changes to see repository growth over time

## Troubleshooting

### No Models Found

**Problem**: Script reports 0 models found  
**Solutions**:
- Verify you're running from the repository root directory
- Check that model files have recognized extensions
- Ensure directory structure follows the `##_Category_Name` pattern

### Submodule Not Detected

**Problem**: Submodule shown as regular directory  
**Solutions**:
- Verify the submodule is properly initialized: `git submodule update --init`
- Check that `.git` file/directory exists in the submodule folder

### Missing Descriptions

**Problem**: Model type shows generic description  
**Solution**: Add the model type to `$modelTypeDescriptions` hashtable in the script

## Integration with CI/CD

The script can be integrated into automated workflows:

```yaml
# Example GitHub Actions workflow
- name: Generate Model Inventory
  run: |
    cd DNVPowerSystemModels
    .\scripts\generate_model_inventory.ps1
    git add MODEL_INVENTORY.md
    git commit -m "Auto-update model inventory"
```

## Support

For issues or feature requests related to the inventory script, please:
1. Check this user guide
2. Review the script comments
3. Contact the repository maintainers

---

*This guide is part of the DNV Power System Models repository documentation.*
