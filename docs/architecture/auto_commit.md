# Auto-Commit Scripts

## Overview

Safe automation scripts for frequent Git commits that never commit secrets and can be enabled/disabled.

## Scripts

- `scripts/auto_commit.sh` - Mac/Linux script
- `scripts/auto_commit.ps1` - Windows script (optional)

## Safety Features

1. **No Changes Check**: Aborts if no changes to commit
2. **Secret Detection**: Refuses to commit if `.env` or secrets changed
3. **Safe Patterns**: Only commits safe file types
4. **Remote Push**: Only pushes if remote is configured

## Usage

### Manual Execution

```bash
# Mac/Linux
./scripts/auto_commit.sh

# Windows (PowerShell)
.\scripts\auto_commit.ps1
```

### Automated Execution

#### Option A: launchd (macOS)

Create `~/Library/LaunchAgents/com.steadfast.auto-commit.plist`:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key>
  <string>com.steadfast.auto-commit</string>
  <key>ProgramArguments</key>
  <array>
    <string>/path/to/steadfast-flutter/scripts/auto_commit.sh</string>
  </array>
  <key>StartInterval</key>
  <integer>3600</integer>
  <key>RunAtLoad</key>
  <true/>
</dict>
</plist>
```

Load:
```bash
launchctl load ~/Library/LaunchAgents/com.steadfast.auto-commit.plist
```

Unload:
```bash
launchctl unload ~/Library/LaunchAgents/com.steadfast.auto-commit.plist
```

#### Option B: cron (Linux)

Edit crontab:
```bash
crontab -e
```

Add (runs every hour):
```
0 * * * * /path/to/steadfast-flutter/scripts/auto_commit.sh
```

#### Option C: Windows Task Scheduler

1. Open Task Scheduler
2. Create Basic Task
3. Set trigger (e.g., hourly)
4. Set action to run PowerShell script: `scripts/auto_commit.ps1`

## Commit Message Format

```
chore: auto snapshot YYYY-MM-DD HH:MM
```

Example:
```
chore: auto snapshot 2025-01-27 14:30
```

## Secret Detection

The script checks for:
- `.env` file changes
- Files containing "secret", "key", "password", "token" in name
- Common secret file patterns

## Disabling

### Temporary
- Don't run the script manually
- Unload launchd service / remove cron job

### Permanent
- Delete the launchd plist / cron entry
- Remove script execution permissions

## Best Practices

- **Review Commits**: Periodically review auto-commits
- **Branch Safety**: Script should only commit to safe branches (e.g., `main`, `develop`)
- **Conflict Handling**: Script should handle merge conflicts gracefully
- **Logging**: Script logs its actions for debugging

## Troubleshooting

- **No commits**: Check git status, ensure there are changes
- **Secret detection**: Review `.gitignore` to ensure secrets are ignored
- **Permission errors**: Ensure script has execute permissions (`chmod +x`)
- **Remote push fails**: Check remote configuration and authentication
