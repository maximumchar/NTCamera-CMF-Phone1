#!/system/bin/sh
# Safely append com.nothing.camera to vendor.camera.aux.packagelist without overwriting ROM entries.
CUR="$(resetprop vendor.camera.aux.packagelist 2>/dev/null)"
case ",$CUR," in
  *,com.nothing.camera,*) ;;
  ,,) resetprop vendor.camera.aux.packagelist "com.nothing.camera" ;;
  *) resetprop vendor.camera.aux.packagelist "${CUR},com.nothing.camera" ;;
esac
