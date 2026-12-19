# RoundTheCorners — iOS 12 port

## Changes
- Changed the deployment target to iOS 12.0.
- Switched the package from rootless to rootful.
- Limited the build architecture to arm64 for the iPod touch 6th generation.
- Lowered the firmware dependency to iOS 12.
- Changed the respring executable path from the rootless `/var/jb` path to `/usr/bin/sbreload`.
- Kept the original preference domain and slider key so the tweak and preferences use the same settings.

## Build
The Makefiles use `latest` so Theos can select the newest SDK actually installed in `$THEOS/sdks`.
If your build environment has a different SDK folder, change the SDK selector in both Makefiles to match an SDK that actually exists.

## Important
This is a source-level compatibility port, not a verified device-tested build. Test on a spare/test device or with a way to disable the tweak, and keep a jailbreak recovery path available. The tweak rounds SpringBoard `UIWindow` layers, so some overlays may also be rounded.
