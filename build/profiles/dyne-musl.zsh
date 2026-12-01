#!/usr/bin/env zsh
# RitualMesh Dyne musl ARMv7 static PIE profile
export ZTARGET=arm-linux-musleabihf
export TOOLCHAIN="${DYNE_TOOLCHAIN:-$HOME/AQT80/toolchain/dyne/gcc-musl}"
export PREFIX="$HOME/AQT80/staging/dyne-musl-pie"
export PATH="$TOOLCHAIN/bin:$PATH"
export CC="$TOOLCHAIN/bin/$ZTARGET-gcc"
export CXX="$TOOLCHAIN/bin/$ZTARGET-g++"
export LD="$TOOLCHAIN/bin/$ZTARGET-ld"
export AR="$TOOLCHAIN/bin/$ZTARGET-ar"
export RANLIB="$TOOLCHAIN/bin/$ZTARGET-ranlib"
export STRIP="$TOOLCHAIN/bin/$ZTARGET-strip"
export OBJCOPY="$TOOLCHAIN/bin/$ZTARGET-objcopy"
export CFLAGS="-O2 -march=armv7-a -mtune=cortex-a7 -mfpu=neon-vfpv4 -mfloat-abi=hard -fPIE"
export CXXFLAGS="$CFLAGS"
export CPPFLAGS="-I$PREFIX/include"
export LDFLAGS="-static-pie -L$PREFIX/lib -Wl,-z,relro,-z,now"
export PKG_CONFIG_PATH=""
export PKG_CONFIG_LIBDIR="$PREFIX/lib/pkgconfig:$PREFIX/share/pkgconfig"
mkdir -p "$PREFIX"/{bin,sbin,lib,include,etc,share,var,libexec}
