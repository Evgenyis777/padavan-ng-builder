#!/bin/bash

# 1. Заменяем логотип на свой BaboinOS
if [ -f "logo.png" ]; then
    cp -f logo.png padavan-ng/trunk/user/www/n56u_ribbon_fixed/images/logo.png
    cp -f logo.png padavan-ng/trunk/user/www/n56u_ribbon_fixed/images/logo_tplink.png
    cp -f logo.png padavan-ng/trunk/user/www/n56u_ribbon_fixed/images/TPLINK.png
    find padavan-ng/trunk/vendors/TPLINK -iname "*logo*.png" -exec cp -f logo.png {} \; 2>/dev/null || true
    echo "Custom logo.png applied!"
fi

# 2. Исправляем разметку флеш-памяти под родной загрузчик TP-Link WR842N v5 (из /proc/mtd)
cat << 'EOF' > padavan-ng/trunk/configs/boards/TPLINK/pt_tplink_8m.config
{
	name:	"Bootloader",
	offset:	0x0,
	size:	0x20000,
}, {
	name:	"Firmware",
	offset: 0x20000,
	size:	0x7a0000,
}, {
	name:	"Storage",
	offset: 0x7c0000,
	size:	0x10000,
}, {
	name:	"Config",
	offset: 0x7d0000,
	size:	0x10000,
}, {
	name:	"Romfile",
	offset: 0x7e0000,
	size:	0x10000,
}, {
	name:	"Factory",
	offset: 0x7f0000,
	size:	0x10000,
}
EOF
echo "Patched pt_tplink_8m.config for stock U-Boot!"
