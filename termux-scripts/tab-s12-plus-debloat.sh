#!/data/data/com.termux/files/usr/bin/bash
# Galaxy Tab S12+ Debloat Script - OneUI 9 (Android 17)
# Safe additional removals for a Galaxy Tab S12+ (SM-X848U)
# Run in Termux with: bash tab-s12-plus-debloat.sh

echo "========================================="
echo "Galaxy Tab S12+ Debloat - OneUI 9"
echo "========================================="
echo ""
echo "This removes safe Tab S12+ extras:"
echo "- Samsung extras (People edge, Warranty Care, GPUWatch)"
echo "- Unused Google/Android components (Voice Access, Linux terminal, easter egg)"
echo "- Spanish (US) Text-to-Speech voice pack"
echo ""
echo "S Pen, DeX, Second Screen, GPU drivers, Daily Board and Samsung Flow are NOT touched."
echo "See 09-tab-s12-plus.txt for optional removals and the KEEP list."
echo ""
echo "Press Ctrl+C to cancel, or Enter to continue..."
read

echo ""
echo "Connecting to ADB..."
adb connect localhost:5555

if [ $? -ne 0 ]; then
    echo "Error: Could not connect to ADB"
    echo "Make sure Wireless Debugging is enabled in Developer Options"
    exit 1
fi

echo ""
echo "Starting debloat..."
echo ""

echo "Removing Samsung extras..."
adb shell pm uninstall --user 0 com.samsung.android.service.peoplestripe
adb shell pm uninstall --user 0 com.samsung.android.warrantycare
adb shell pm uninstall --user 0 com.samsung.gpuwatchapp

echo ""
echo "Removing unused Google and Android components..."
adb shell pm uninstall --user 0 com.google.android.apps.accessibility.voiceaccess
adb shell pm uninstall --user 0 com.android.virtualization.terminal
adb shell pm uninstall --user 0 com.android.egg

echo ""
echo "Removing the Spanish (US) Text-to-Speech voice pack..."
adb shell pm uninstall --user 0 com.samsung.SMT.lang_es_us_l01

echo ""
echo "========================================="
echo "Tab S12+ debloat complete!"
echo "========================================="
echo ""
echo "Next steps:"
echo "1. Reboot your tablet"
echo "2. Test the S Pen, DeX, Second Screen and any features you use"
echo "3. For optional removals, review 09-tab-s12-plus.txt"
echo ""
echo "To reboot: adb reboot"
echo ""
