#!/bin/sh

echo "make..."
time rm1g/make || exit 1

echo "modules..."
rm -rf rm1g/usr/lib/modules
time rm1g/make modules_install || exit 1

echo "image..."
rm -f rm1g/boot/Image-custom
mkdir -p rm1g/boot
cp -a arch/arm64/boot/Image rm1g/boot/Image-custom || exit 1

echo "dtbs..."
rm -rf rm1g/boot/dtbs/allwinner/*.dtb
mkdir -p rm1g/boot/dtbs/allwinner
cp -a arch/arm64/boot/dts/allwinner/*.dtb rm1g/boot/dtbs/allwinner/ || exit 1

echo "package..."
rm -f rm1g/kernel.tar.gz
tar czf rm1g/kernel.tar.gz -C rm1g --owner root --group root boot usr || exit 1

echo "done."

