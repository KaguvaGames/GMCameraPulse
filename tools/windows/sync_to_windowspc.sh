#!/bin/bash
# Copies the repo (with extgen's generated CMake files, without build outputs) from this laptop to the Windows PC
# (C:\gmx\gmcamerapulse\GMCameraPulse). Run tools/mac/pull_generated.sh first after an extgen run.
set -e
cd "$(dirname "$0")/../../.."
tar cf - --exclude=out --exclude='_work*' --exclude=GMCameraPulse.dll --exclude=libGMCameraPulse.dylib --exclude=libGMCameraPulse.so --exclude=GMCameraPulse.zip \
  --exclude='*.xcframework' --exclude=.git GMCameraPulse \
  | ssh windowspc "cd /d C:\gmx\gmcamerapulse && tar xf -"
