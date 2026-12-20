#!/bin/bash
set -euxo pipefail
cd "$(dirname "$0")"
mkdir -p Captures
xcrun simctl list devices available
device=$(xcrun simctl list devices available -j | python3 -c 'import json,sys,os
devices=json.load(sys.stdin)["devices"]
print(next(d["udid"] for k in sorted(devices, reverse=True) if "iOS-26" in k for d in devices[k] if d["name"].startswith(os.getenv("FORM","iPhone")) and "Max" not in d["name"]))')
xcrun simctl boot "$device" || true
xcodebuild -project Recovered.xcodeproj -scheme Recovered -configuration Debug \
  -destination "generic/platform=iOS Simulator" ARCHS="$(uname -m)" ONLY_ACTIVE_ARCH=YES -derivedDataPath SimBuild \
  CODE_SIGNING_ALLOWED=NO build >SimBuild.log || { grep -C 3 'error:' SimBuild.log; exit 1; }
xcrun simctl bootstatus "$device" -b
xcrun simctl install "$device" SimBuild/Build/Products/Debug-iphonesimulator/Recovered.app
app=dev.zongruichd.Recovered
data=$(xcrun simctl get_app_container "$device" "$app" data)
for screen in ${SCREENS:-inbox dark agents profile workspace intro computer trust conversation context commands model runtime usage voice review details side search customize components}; do
  style=light
  if [[ "$screen" == dark ]]; then style=dark; fi
  xcrun simctl ui "$device" appearance "$style"
  SIMCTL_CHILD_RECOVER_CAPTURE="$screen" xcrun simctl launch --terminate-running-process "$device" "$app"
  set +x
  for attempt in {1..75}; do
    if [[ -f "$data/Documents/preview-ready" && "$(cat "$data/Documents/preview-ready")" == "$screen" ]]; then break; fi
    sleep 1
  done
  set -x
  test "$(cat "$data/Documents/preview-ready")" = "$screen"
  sleep 2
  xcrun simctl io "$device" screenshot "Captures/$screen.png"
  xcrun simctl terminate "$device" "$app"
done
