#!/usr/bin/env zsh
# RitualMesh Android API 21 build profile
export ZTARGET=arm-linux-androideabi
export TOOLCHAIN="${BIONIC:-$HOME/AQT80/toolchain/android/arm-api21}"
export PREFIX="$HOME/AQT80/staging/android-api21"
export PATH="$TOOLCHAIN/bin:$PATH"
export CC="$TOOLCHAIN/bin/arm-linux-androideabi-clang"
export CXX="$TOOLCHAIN/bin/arm-linux-androideabi-clang++"
export LD="$TOOLCHAIN/bin/arm-linux-androideabi-ld"
export AR="$TOOLCHAIN/bin/arm-linux-androideabi-ar"
export RANLIB="$TOOLCHAIN/bin/arm-linux-androideabi-ranlib"
export STRIP="$TOOLCHAIN/bin/arm-linux-androideabi-strip"
export OBJCOPY="$TOOLCHAIN/bin/arm-linux-androideabi-objcopy"
export CFLAGS="-O2 -march=armv7-a -mfloat-abi=softfp -fPIE"
export CXXFLAGS="$CFLAGS"
export CPPFLAGS="-I$PREFIX/include"
export LDFLAGS="-pie -L$PREFIX/lib -Wl,-z,relro,-z,now"
export PKG_CONFIG_PATH=""
export PKG_CONFIG_LIBDIR="$PREFIX/lib/pkgconfig:$PREFIX/share/pkgconfig"
mkdir -p "$PREFIX"/{bin,sbin,lib,include,etc,share,var,libexec}
