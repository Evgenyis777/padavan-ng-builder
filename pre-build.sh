#!/bin/bash

if [ -f "logo.png" ]; then
    # Копируем в стандартный и вендорский логотипы веб-интерфейса
    cp -f logo.png padavan-ng/trunk/user/www/n56u_ribbon_fixed/images/logo.png
    cp -f logo.png padavan-ng/trunk/user/www/n56u_ribbon_fixed/images/logo_tplink.png
    cp -f logo.png padavan-ng/trunk/user/www/n56u_ribbon_fixed/images/TPLINK.png
    
    # Если в папке вендора TP-Link есть свой логотип — заменяем и его
    find padavan-ng/trunk/vendors/TPLINK -iname "*logo*.png" -exec cp -f logo.png {} \; 2>/dev/null || true
    echo "Custom logo.png applied successfully!"
fi
