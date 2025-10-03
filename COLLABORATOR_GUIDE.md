# Collaborator Guide - DNVPowerSystemModels

This guide provides instructions for collaborators to clone and contribute to the DNVPowerSystemModels repository.

## Step 1: Accept the Collaboration Invitation

1. Check your email for an invitation from GitHub
2. Click the link to accept the invitation, or
3. Go to: `https://github.com/schuttpj86/DNVPowerSystemModels` and accept the invitation banner at the top

## Step 2: Clone the Repository

Open a terminal (PowerShell, Git Bash, or Command Prompt) and run:

```powershell
git clone https://github.com/schuttpj86/DNVPowerSystemModels.git
cd DNVPowerSystemModels
```

## Step 3: Verify Your Setup

```powershell
git remote -v
git status
```

## Step 4: Working on the Repository

### For new features or changes:

```powershell
# Create a new branch for your work
git checkout -b feature/your-feature-name

# Make your changes, then stage and commit
git add .
git commit -m "Description of your changes"

# Push your branch to GitHub
git push origin feature/your-feature-name
```

### To update your local copy with latest changes:

```powershell
git checkout main
git pull origin main
```

## Repository Structure

The repo contains power system models organized by category:

- `01_Renewable_Energy_Sources/` - Solar, Wind, Battery, Hybrid systems
- `02_Conventional_Generation/` - Generators, Turbines
- `03_Transmission_Systems/` - HVAC, HVDC, Transformers
- `04_Power_Electronics/` - Converters, Inverters, FACTS
- `05_Control_Systems/` - Grid controls and protection
- `06_Loads_and_Demand/` - Various load types
- `07_Test_Cases_and_Validation/` - Benchmarks and validation
- `08_Documentation/` - Technical references and guides
- `scripts/` - Automation scripts

## Best Practices

- **Always work on a feature branch**, not directly on `main`
- **Pull the latest changes** before starting new work
- **Write clear commit messages** describing what and why
- **Push your branches regularly** to back up your work
- **Use descriptive branch names** like `feature/add-wind-turbine-model` or `fix/transformer-bug`

## Common Git Commands Reference

| Command | Purpose |
|---------|---------|
| `git status` | Check current status and see what's changed |
| `git branch` | List all branches (current branch marked with *) |
| `git checkout -b branch-name` | Create and switch to a new branch |
| `git checkout branch-name` | Switch to an existing branch |
| `git add .` | Stage all changes for commit |
| `git commit -m "message"` | Commit staged changes with a message |
| `git push origin branch-name` | Push your branch to GitHub |
| `git pull origin main` | Get latest changes from main branch |
| `git log --oneline` | View commit history |

## Need Help?

If you encounter any issues or have questions:
- Contact the repository owner: @schuttpj86
- Check existing issues on GitHub
- Refer to the README.md for project overview

## Additional Resources

- [Git Documentation](https://git-scm.com/doc)
- [GitHub Guides](https://guides.github.com/)
- [MODEL_INVENTORY.md](MODEL_INVENTORY.md) - Complete list of models in the repository
