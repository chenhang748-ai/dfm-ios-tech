#!/bin/sh
set -eu
echo "== qiangge skeleton esp cloud build =="
curl -sL --retry 3 https://codeload.github.com/Revealer-team/Terminus/tar.gz/b5756377e387df3cd8c91cf848fa032ff838de3f -o /tmp/up.tgz
mkdir -p up && tar -xzf /tmp/up.tgz -C up --strip-components=1
curl -sL --retry 3 https://codeload.github.com/chenhang748-ai/qiangge-esp/tar.gz/refs/heads/main -o /tmp/qg.tgz
mkdir -p qg && tar -xzf /tmp/qg.tgz -C qg --strip-components=1
cp qg/src/dfs_*.h qg/src/dfs_*.m qg/src/main.m up/src/
cp qg/sources/krw/target_profile.m up/sources/krw/target_profile.m
cd up
set -o pipefail
xcodebuild -project Terminus.xcodeproj -target Terminus -configuration Release \
  -sdk iphoneos ARCHS=arm64e ONLY_ACTIVE_ARCH=NO \
  CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO CODE_SIGN_IDENTITY="" \
  IPHONEOS_DEPLOYMENT_TARGET=16.0 CONFIGURATION_BUILD_DIR="$PWD/out" build 2>&1 | tail -n 120
mkdir -p Payload
cp -R out/Terminus.app Payload/
zip -qry ../DeltaTech.dylib Payload
cd ..
ls -l DeltaTech.dylib
