#!/usr/bin/env bash

# libraylib-android-arm64v8a-arm64-api24.a
# libraylib-android-armv7a-arm-api24.a
# libraylib-android-x86_64-x86_64-api24.a
# libraylib-linux-x86_64.a

set -epv

# !! The build.sh script assumes you are on x86_64 linux !!

CFLAGS="-xc -c -DRAYGUI_IMPLEMENTATION -I../include -o raygui.o ../include/raygui.h -O3"

zig cc -target x86_64-linux-gnu $CFLAGS
ar rcs libraygui-linux-x86_64.a raygui.o

$ANDROID_NDK_ROOT/toolchains/llvm/prebuilt/linux-x86_64/bin/aarch64-linux-android24-clang $CFLAGS
ar rcs libraygui-android-arm64v8a-arm64-api24.a raygui.o

$ANDROID_NDK_ROOT/toolchains/llvm/prebuilt/linux-x86_64/bin/armv7a-linux-androideabi24-clang $CFLAGS
ar rcs libraygui-android-armv7a-arm-api24.a raygui.o

$ANDROID_NDK_ROOT/toolchains/llvm/prebuilt/linux-x86_64/bin/x86_64-linux-android24-clang $CFLAGS
ar rcs libraygui-android-x86_64-x86_64-api24.a raygui.o
