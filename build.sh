#!/bin/bash

export TC="/home/$USER/Android/ToolChain/ZyClang-23/"

export CROSS_COMPILE=$TC/bin/aarch64-linux-gnu-
export LD=$TC/bin/ld.lld
export OBJCOPY=$TC/bin/llvm-objcopy
export AS=$TC/bin/llvm-as
export NM=$TC/bin/llvm-nm
export STRIP=$TC/bin/llvm-strip
export OBJDUMP=$TC/bin/llvm-objdump
export READELF=$TC/bin/llvm-readelf
export CC=$TC/bin/clang
export KBUILD_BUILD_USER="Lordify"
export KBUILD_BUILD_HOST="Meow"

make O=out ARCH=arm64 LLVM=1 LLVM_IAS=1 vendor/kona-perf_defconfig vendor/oplus.config vendor/ksu.config
make O=out ARCH=arm64 LLVM=1 LLVM_IAS=1 -j$(nproc)
