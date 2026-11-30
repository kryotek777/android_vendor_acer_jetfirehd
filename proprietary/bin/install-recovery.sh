#!/system/bin/sh
if ! applypatch -c EMMC:/dev/block/platform/mtk-msdc.0/11230000.MSDC0/by-name/recovery:9212160:1a5133c9db9c059ee50ec1fedbbf759921f04e5a; then
  applypatch -b /system/etc/recovery-resource.dat EMMC:/dev/block/platform/mtk-msdc.0/11230000.MSDC0/by-name/boot:8282368:30cfce493ab54388ba777ba5ae7945c5a630687b EMMC:/dev/block/platform/mtk-msdc.0/11230000.MSDC0/by-name/recovery 1a5133c9db9c059ee50ec1fedbbf759921f04e5a 9212160 30cfce493ab54388ba777ba5ae7945c5a630687b:/system/recovery-from-boot.p && log -t recovery "Installing new recovery image: succeeded" || log -t recovery "Installing new recovery image: failed"
else
  log -t recovery "Recovery image already installed"
fi
