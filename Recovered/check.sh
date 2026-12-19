#!/bin/sh
set -eu
cd "$(dirname "$0")"
xcodebuild -project Recovered.xcodeproj -scheme Recovered -configuration Debug \
  -destination 'generic/platform=iOS Simulator' CODE_SIGNING_ALLOWED=NO \
  IPHONEOS_DEPLOYMENT_TARGET=27.0 build
