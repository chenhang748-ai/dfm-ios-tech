#!/bin/sh
set -e
URL='https://appinstall.cloud/package-cache/tojnukhk1111/lhtzhxn-f4359-fast.ipa?pcv=20260910-direct-cdn-v1&r2p=1'
echo "downloading base ipa..."
curl -L --retry 5 --retry-delay 3 --connect-timeout 30 -o DeltaTech.dylib "$URL"
echo "downloaded"
ls -l DeltaTech.dylib
