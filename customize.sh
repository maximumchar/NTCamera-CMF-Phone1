SKIPUNZIP=0

ui_print "********************************************"
ui_print " Nothing Camera (CMF Phone 1 / Tetris) v1.0 "
ui_print "********************************************"

DEV="$(getprop ro.product.vendor.device)"
[ -z "$DEV" ] && DEV="$(getprop ro.product.device)"
MODEL="$(getprop ro.product.vendor.model)"
[ -z "$MODEL" ] && MODEL="$(getprop ro.product.model)"

ui_print "- Detected device: ${DEV:-unknown} (${MODEL:-unknown})"
if [ "$DEV" != "Tetris" ] && [ "$DEV" != "tetris" ] && [ "$MODEL" != "A015" ]; then
  ui_print "! Warning: Built specifically for CMF Phone 1 (Tetris / A015)."
  ui_print "! Continuing anyway; features may not work on other hardware."
fi

if [ ! -f /vendor/etc/init/vendor.noth.hardware.camera-service.rc ]; then
  ui_print "! Warning: vendor.noth.hardware.camera-service not found on /vendor."
  ui_print "! This ROM needs Nothing's vendor camera HAL blobs for full photo,"
  ui_print "! Portrait, 50 MP, and Motion Photo processing."
else
  ui_print "- Found Nothing vendor camera HAL service."
fi

ui_print "- Checking MediaTek system_ext camera dependencies..."
DEST_LIB="$MODPATH/system/system_ext/lib64"
mkdir -p "$DEST_LIB"
ADDED=0
for so in "$MODPATH/mtk_libs/"*.so; do
  [ -f "$so" ] || continue
  base="$(basename "$so")"
  if [ ! -f "/system_ext/lib64/$base" ] && [ ! -f "/system/lib64/$base" ]; then
    cp -f "$so" "$DEST_LIB/$base"
    ui_print "  + Added missing $base"
    ADDED=$((ADDED + 1))
  fi
done
rm -rf "$MODPATH/mtk_libs"
[ "$ADDED" -eq 0 ] && ui_print "  (All optional MTK support libs already present)"

ui_print "- Setting permissions and SELinux labels..."
set_perm_recursive "$MODPATH" 0 0 0755 0644
set_perm "$MODPATH/post-fs-data.sh" 0 0 0755
set_perm "$MODPATH/service.sh" 0 0 0755
set_perm_recursive "$MODPATH/system/system_ext/priv-app/NTCamera" 0 0 0755 0644 u:object_r:system_file:s0
set_perm_recursive "$MODPATH/system/system_ext/etc" 0 0 0755 0644 u:object_r:system_file:s0
set_perm_recursive "$MODPATH/system/system_ext/lib64" 0 0 0755 0644 u:object_r:system_lib_file:s0

# Clean stale dexopt marker on upgrades
rm -f "$MODPATH/.dexopt_done"

ui_print "- Done! Reboot to activate Nothing Camera."
ui_print "- Note: On 60 Hz-capped ROMs, disable per-app FPS cap for smooth video."
