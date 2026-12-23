# Samsung Calendar live-icon compatibility investigation

This directory contains the Samsung Calendar APK analysis and the isolated compatibility patch draft for One UI Home.

## Findings

The APK declares \`LiveIconSupport=true\` and exposes \`com.samsung.android.calendar.LiveIconLoader.getLiveIcon(Context)\`. The loader draws the current day using Samsung's own resources and returns the correct themed or adaptive drawable.

See [findings.md](findings.md) for the decoded APK details, the exact One UI Home cache path, and the recommended integration.

## Patch draft

The helper and bytecode hook are in [patch-draft](patch-draft/README.md). They reuse the same package-context/reflection approach used by the Samsung Clock live-icon hook, preserve One UI Home's existing badge decoration, and retain the current platform-icon fallback.

The patch source is isolated here; it has not yet been integrated into the compiled Morphe extension or device-tested.

## Pinned APK

- Package: \`com.samsung.android.calendar\`
- Version: \`12.5.06.5\`
- Version code: \`1250605000\`
- Release asset: \`Calendar/com.samsung.android.calendar_12.5.06.5-1250605000_minAPI33.arm64-v8a.armeabi-v7a.nodpi._apkmirror.com.apk\`
- SHA-256: \`c910586aa81b63ca1605ec06d1264fc1b4f9d37d1a90b4924e72b4fd38267707\`

The workflow verifies this digest before decoding. The original APK is not committed to the repository or uploaded as an artifact.

## Workflow

Workflow: [.github/workflows/analyze-samsung-calendar.yml](../.github/workflows/analyze-samsung-calendar.yml)

It downloads the pinned release asset, verifies SHA-256, decodes the manifest/resources/smali with APKTool 3.0.3, decompiles DEX with JADX 1.5.7, and uploads focused analysis files as a temporary Actions artifact. It can also be started manually from GitHub Actions.

Successful run: [51263515582](https://github.com/Remagnad/morphe-patches/actions/runs/51263515582).

## Scope

All analysis and patch draft files remain on \`investigate/oneui\`. No changes have been made to \`moscas-caidas\`, \`mexicam-flys-rebirth\`, or release branches.
