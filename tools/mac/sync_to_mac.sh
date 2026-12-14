#!/bin/bash
# Copies the repo's sources (no build outputs) from this laptop to the Mac mini (~/Github/GMCameraPulse).
set -e
cd "$(dirname "$0")/../../.."
tar cf - --exclude=out --exclude='_work*' --exclude=GMCameraPulse.dll --exclude=libGMCameraPulse.dylib --exclude=libGMCameraPulse.so --exclude=GMCameraPulse.zip \
  --exclude='*.xcframework' --exclude=code_gen --exclude='CMakePresets.json' --exclude=cmake --exclude=.git GMCameraPulse \
  | ssh macmini 'mkdir -p ~/Github && cd ~/Github && tar xf -'
