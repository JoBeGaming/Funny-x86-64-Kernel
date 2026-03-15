#!/bin/bash

export BUILD_DIR=$(pwd)/build
export SOURCE_BASE_DIR=$(pwd)/src
export PROJECT_BASE_DIR=$(pwd)

src/boot/build.sh
src/kernel/build.sh
src/drivers/build.sh

dd if=/dev/zero of=build/main.img bs=1M count=1
