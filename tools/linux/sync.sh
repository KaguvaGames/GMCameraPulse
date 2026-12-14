#!/bin/bash
# Copies the repo's sources (no build outputs) from this laptop to the Ubuntu VM (~/Github/GMCameraPulse).
# sync.sh core copies only the C++ sources and the tests.
set -e
cd "$(dirname "$0")/../../.."
FROM=GMCameraPulse
[ "$1" = core ] && FROM="GMCameraPulse/tests GMCameraPulse/source/GMCameraPulse_gml/extensions/GMCameraPulse/source/src"
tar cf - --exclude=out --exclude='_work*' --exclude=GMCameraPulse.dll --exclude=libGMCameraPulse.dylib --exclude=libGMCameraPulse.so --exclude=GMCameraPulse.zip \
  --exclude='*.xcframework' --exclude='*.wasm' --exclude=.git $FROM | ssh ubuntuvm 'mkdir -p ~/Github && cd ~/Github && tar xf -' 2>/dev/null
