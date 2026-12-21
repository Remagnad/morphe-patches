# Device observations before APK source analysis

Test date: 2026-12-21  
Package: com.android.thememanager  
Installed APK path reported by ADB: /product/app/MIUIThemeManagerGlobal/MIUIThemeManagerGlobal.apk  
Tested build: Xiaomi Themes Global 3.0.2.34 (confirmed by the user)

## Confirmed observations

### 1. Original Tester activity is not externally launchable

An explicit start of:

    com.android.thememanager/.activity.ApplyThemeForScreenshot

returned a SecurityException stating that the activity was not exported from UID 6101. ADB shell was UID 2000.

### 2. PackageManager resolves the legacy action, but the resolved target is private

The action:

    com.android.thememanager.support3.0

resolved to:

    com.android.thememanager/.activity.ApplyThemeForScreenshot

Starting it through the action also returned the same not-exported SecurityException. Intent resolution alone therefore does not establish external callability.

### 3. The second component name accepts the request but opens the system picker

Starting:

    com.android.thememanager/.ApplyThemeForScreenshot

with the legacy action and extras returned Status: ok. The reported launched activity was:

    com.google.android.documentsui/com.android.documentsui.picker.PickActivity

This confirms the alias path reaches a document-picker flow. It does not establish that the MTZ was imported into the persistent local catalogue.

### 4. The main resource tab opens the Themes home screen

Starting:

    com.android.thememanager/.ThemeResourceTabActivity

opened the Themes home screen. It did not expose a visible local-MTZ import action during this test.

### 5. No public VIEW handlers were found for the tested MTZ MIME types

The following package queries each returned No activities found:

- application/vnd.miui.mtz
- application/x-mtz
- application/octet-stream

This only tests public VIEW intent handlers for these MIME types. It does not rule out private/internal importer code.

## Current conclusion

The tests have identified:
- a private legacy Tester activity;
- an alias/name that opens the Android document picker;
- a public Themes navigation activity;
- no public VIEW handler for the three tested MTZ MIME types.

They have not yet identified a persistent local-catalog import path. The next step is static inspection of the installed 3.0.2.34 APK: manifest declarations, alias targets, DEX strings, and code references related to MTZ parsing, local resources, catalog writes, file picking, and backup/restore.

## Guardrails for follow-up

Do not treat a successful Activity launch or an opened file picker as a successful import. Do not assume a temporary preview/composite application creates a permanent local theme. Do not change signatures, patch DRM/license checks, or modify the installed system APK during this investigation.
