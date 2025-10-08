#!/bin/bash

# Exit immediately if a command exits with a non-zero status.
set -e

DIR=$(dirname $0)
VERSION=1.19.0
BUILD=25876
DATE=20250729_1159
ARCH=amd64

# The file is split into parts to be able to upload it to Git LFS (maximum of 100MB per file).
# To split the file, use the following command:
# split -b 100m st-stm32cubeclt_1.19.0_25876_20250729_1159_amd64.deb_bundle.sh.zip st-stm32cubeclt_1.19.0_25876_20250729_1159_amd64.deb_bundle.sh.zip.part_
git lfs pull
cat $DIR/st-stm32cubeclt_${VERSION}_${BUILD}_${DATE}_${ARCH}.deb_bundle.sh.zip.part_* > /tmp/st-stm32cubeclt_${VERSION}_${BUILD}_${DATE}_${ARCH}.deb_bundle.sh.zip

unzip -o /tmp/st-stm32cubeclt_${VERSION}_${BUILD}_${DATE}_${ARCH}.deb_bundle.sh.zip -d /tmp
sudo sh /tmp/st-stm32cubeclt_${VERSION}_${BUILD}_${DATE}_${ARCH}.deb_bundle.sh
/opt/st/stm32cubeclt_${VERSION}/STM32CubeCLT_metadata.sh -j | jq -r 'to_entries[] | "export \(.key)=\(.value)"'
