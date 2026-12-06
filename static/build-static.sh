#!/bin/bash

# Fully static hifiasm binary (no glibc requirement at run time).
# Needs gcc, g++, make and the static archives of zlib and glibc
# (e.g. on Debian/Ubuntu: zlib1g-dev libc6-dev).
# Run from anywhere; the build happens in <repo>/builds/static (the source
# tree is left clean) and the binary is written to <repo>/hifiasm_linux_x86-64.

set -ex

root=$(cd "$(dirname "$0")/.." && pwd)
build=$root/builds/static

rm -rf $build
mkdir -p $build
cp $root/Makefile $root/*.cpp $root/*.c $root/*.h $build/
cd $build
make -j${THREADS:-4} LIBS="-static -lz -lpthread -lm"

# Check and move the result
mv $build/hifiasm $root/hifiasm_linux_x86-64
file $root/hifiasm_linux_x86-64 | grep -q "statically linked"
$root/hifiasm_linux_x86-64 --version
md5sum $root/hifiasm_linux_x86-64
