#!/system/bin/sh
# Re-ensure aux camera whitelist after boot (some vendor init scripts overwrite it late)
# and speed-compile com.nothing.camera once for smooth UI/video performance.
MODDIR="${0%/*}"

while [ "$(getprop sys.boot_completed)" != "1" ]; do
  sleep 2
done

CUR="$(resetprop vendor.camera.aux.packagelist 2>/dev/null)"
case ",$CUR," in
  *,com.nothing.camera,*) ;;
  ,,) resetprop vendor.camera.aux.packagelist "com.nothing.camera" ;;
  *) resetprop vendor.camera.aux.packagelist "${CUR},com.nothing.camera" ;;
esac

if [ ! -f "$MODDIR/.dexopt_done" ]; then
  sleep 5
  if cmd package compile -m speed -f com.nothing.camera >/dev/null 2>&1; then
    touch "$MODDIR/.dexopt_done"
  fi
fi
