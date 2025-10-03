# Quick Reference: EPRI PV-BESS Hybrid Submodule Integration

## Summary

✅ **Successfully integrated** the EPRI PV-BESS Hybrid models into the DNV Power System Models repository using **git submodules**.

## What Was Implemented

### 1. Git Submodule Integration
- **Repository:** https://github.com/epri-dev/PV-BESS-Hybrid.git
- **Location:** `01_Renewable_Energy_Sources/Hybrid_Power_Plants/EPRI_PV_BESS_Hybrid/`
- **Method:** Git submodule (NOT a fork or direct clone)

### 2. Why Submodules? (vs. Fork or Clone)

| Approach | Pros | Cons | Our Choice |
|----------|------|------|------------|
| **Direct Clone** | Simple | No update tracking, clutters history | ❌ |
| **Fork** | Can contribute back | More complex, requires GitHub management | ❌ |
| **Submodule** | Clean updates, version control, organized | Slight learning curve | ✅ BEST |

**Submodule Benefits:**
- ✅ Maintains link to original EPRI repository
- ✅ Easy to pull updates from EPRI when they release new versions
- ✅ Keeps our DNV repository clean and organized
- ✅ Tracks exact version of EPRI models we're using
- ✅ No accidental modifications to EPRI's original files

### 3. Files Created

1. **Submodule Configuration:**
   - `.gitmodules` - Git submodule configuration file
   - `01_Renewable_Energy_Sources/Hybrid_Power_Plants/EPRI_PV_BESS_Hybrid/` - EPRI models

2. **Documentation:**
   - `01_Renewable_Energy_Sources/Hybrid_Power_Plants/README_SUBMODULE_MANAGEMENT.md` - Complete management guide
   - Updated main `README.md` with submodule information

3. **Automation:**
   - `scripts/update_epri_submodule.ps1` - PowerShell script for easy updates

### 4. EPRI Model Contents

The submodule includes:
- `PV_BESS_Hybrid.pscx` - PowerSuite model file
- `Hybrid PV-BESS - User Manual.pdf` - Complete documentation
- `Hybrid PV-BESS_3rd Party Software.xlsx` - Dependencies list

## How to Keep Models Updated

### Option 1: Automated Script (Recommended)
```powershell
# From repository root
.\scripts\update_epri_submodule.ps1
```

The script will:
1. Check for updates from EPRI
2. Show what's changed
3. Ask for confirmation
4. Update and commit automatically

### Option 2: Auto-update (No Prompts)
```powershell
.\scripts\update_epri_submodule.ps1 -AutoUpdate
```

### Option 3: Manual Update
```powershell
# Navigate to submodule
cd "01_Renewable_Energy_Sources/Hybrid_Power_Plants/EPRI_PV_BESS_Hybrid"

# Check for and apply updates
git fetch origin
git merge origin/main

# Go back and commit the update
cd ../../..
git add "01_Renewable_Energy_Sources/Hybrid_Power_Plants/EPRI_PV_BESS_Hybrid"
git commit -m "Update EPRI submodule"
```

## Recommended Update Schedule

- **Monthly:** First Monday of each month
- **Before Projects:** Always check before starting new analysis
- **After EPRI Announcements:** When EPRI releases updates

## If Someone Else Clones This Repository

They need to initialize the submodule:

```powershell
# After cloning the main repository
git submodule update --init --recursive
```

This will download the EPRI models into the correct folder.

## Key Advantages of Our Approach

1. **Clear Separation:** DNV models vs. EPRI models are clearly separated
2. **Attribution:** EPRI gets proper credit and licensing is clear
3. **Version Control:** We know exactly which version of EPRI models we're using
4. **Update Control:** We decide when to update, not automatic
5. **Collaboration:** Multiple team members can work with same model versions
6. **Rollback:** Easy to revert to previous EPRI model versions if needed

## Repository Structure Now

```
DNVPowerSystemModels/
├── README.md
├── .gitmodules (submodule config)
├── 01_Renewable_Energy_Sources/
│   └── Hybrid_Power_Plants/
│       ├── EPRI_PV_BESS_Hybrid/ (submodule - EPRI models)
│       │   ├── PV_BESS_Hybrid.pscx
│       │   ├── Hybrid PV-BESS - User Manual.pdf
│       │   └── Hybrid PV-BESS_3rd Party Software.xlsx
│       └── README_SUBMODULE_MANAGEMENT.md
├── scripts/
│   └── update_epri_submodule.ps1
└── [other DNV model folders...]
```

## Next Steps

1. ✅ **Done:** EPRI models integrated as submodule
2. 📝 **Consider:** Add other external model repositories as submodules
3. 🔄 **Schedule:** Set up monthly update reminders
4. 📖 **Document:** Create integration examples showing how to use EPRI models with DNV models
5. ✅ **Validate:** Test EPRI models work correctly in your PowerSuite environment

## Questions or Issues?

- **Script not working?** Check you're in the repository root directory
- **Updates not appearing?** Check internet connection and EPRI repository access
- **Merge conflicts?** See detailed guide in `README_SUBMODULE_MANAGEMENT.md`
- **Need help?** Contact DNV Power Systems Engineering team

---

**Created:** October 2025  
**Last Updated:** October 2025  
**Status:** ✅ Operational and tested