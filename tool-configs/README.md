# Tool Configuration Files

Pre-made configuration files for popular debloat tools.

## ADB AppControl

Plain-text package lists for ADB AppControl (one package name per line, not XML).

**Usage:**
1. Download ADB AppControl: https://adbappcontrol.com/
2. Import config file: File > Import
3. Review selections
4. Apply

## Universal Android Debloater (UAD)

This directory does not contain UAD presets. `scripts/export-to-uad.sh` builds a UAD JSON file from the package lists.

## Files

- `adb-appcontrol-conservative.txt` - Safe removals only
- `adb-appcontrol-s26-ultra.txt` - Verified Galaxy S26 Ultra safe extras (OneUI 8.5)
- `adb-appcontrol-z-fold8.txt` - Galaxy Z Fold 8 safe extras (OneUI 9)
- `adb-appcontrol-tab-s12-plus.txt` - Galaxy Tab S12+ safe extras (OneUI 9)

---

**Last Updated:** December 2026
