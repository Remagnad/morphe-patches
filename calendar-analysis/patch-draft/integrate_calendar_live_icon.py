#!/usr/bin/env python3
"""Overlay the Calendar live-icon bridge into a temporary Morphe source checkout.

This script only edits the directory passed as SOURCE_ROOT. In CI that is a disposable,
read-only checkout used to produce an artifact; no protected branch is changed.
"""
from pathlib import Path
import shutil
import sys

if len(sys.argv) != 3:
    raise SystemExit("usage: integrate_calendar_live_icon.py SOURCE_ROOT INVESTIGATION_ROOT")

source = Path(sys.argv[1]).resolve()
investigation = Path(sys.argv[2]).resolve()

helper_source = investigation / "calendar-analysis/patch-draft/CalendarLiveIcon.java"
helper_target = source / "extensions/samsunglauncher/src/main/java/org/ungoogled/samsunglauncher/CalendarLiveIcon.java"
manifest_path = source / "extensions/samsunglauncher/src/main/AndroidManifest.xml"
patch_path = source / "patches/src/main/kotlin/org/ungoogled/patches/samsunglauncher/misc/EnableNonOneUiPatch.kt"

for path in (helper_source, manifest_path, patch_path):
    if not path.is_file():
        raise SystemExit(f"required file missing: {path}")

helper_target.parent.mkdir(parents=True, exist_ok=True)
shutil.copyfile(helper_source, helper_target)

# LiveIconLoader.getCalendarResources() calls getApplicationInfo() and
# getResourcesForApplication() for this exact package. Android 11+ package
# visibility can make those calls behave like the package is not installed
# unless the launcher declares the package in <queries>.
manifest = manifest_path.read_text(encoding="utf-8")
package_query = '<package android:name="com.samsung.android.calendar" />'
if package_query not in manifest:
    if "<manifest/>" in manifest:
        manifest = manifest.replace(
            "<manifest/>",
            '<manifest xmlns:android="http://schemas.android.com/apk/res/android">\n'
            "    <queries>\n"
            f"        {package_query}\n"
            "    </queries>\n"
            "</manifest>\n",
            1,
        )
    elif "</queries>" in manifest:
        manifest = manifest.replace("</queries>", f"        {package_query}\n    </queries>", 1)
    elif "</manifest>" in manifest:
        manifest = manifest.replace(
            "</manifest>",
            f"    <queries>\n        {package_query}\n    </queries>\n</manifest>",
            1,
        )
    else:
        raise SystemExit("could not add Calendar package visibility query to extension manifest")
    manifest_path.write_text(manifest, encoding="utf-8")

patch = patch_path.read_text(encoding="utf-8")
marker = "        val windows = redirectCalls(WINDOW_CALLS)"
if patch.count(marker) != 1:
    raise SystemExit("expected exactly one systemPrivilegesPatch insertion point")
if "CalendarLiveIcon->getSamsungCalendarIcon" in patch:
    raise SystemExit("Calendar live-icon hook already present; refusing duplicate injection")

hook = r'''
        // One UI Home 15.1 already schedules Calendar's date-key refresh. Supply the drawable
        // from Samsung Calendar itself; keep the launcher cache, date formatter and timer intact.
        // This is part of the existing system-privileges patch so it cannot be missed as a
        // separately selectable compatibility patch.
        if (oneUi61Build) {
            val calendarLiveIconCompanion = "Lcom/honeyspace/ui/common/iconview/LiveIconSupplier\$Companion;"
            val calendarLiveIconSupplier = mutableClassDefByOrNull(calendarLiveIconCompanion)
                ?: throw PatchException("LiveIconSupplier.Companion not found for Calendar live icon")
            val calendarLiveIconMethod = calendarLiveIconSupplier.methods.firstOrNull {
                it.name == "getIconFromLauncherApps" &&
                    it.returnType == "Landroid/graphics/drawable/Drawable;" &&
                    it.parameterTypes.map { type -> type.toString() } == listOf(
                        "Landroid/content/Context;",
                        "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
                    )
            } ?: throw PatchException(
                "LiveIconSupplier.getIconFromLauncherApps(Context, ComponentKey) not found for Calendar"
            )
            val calendarImplementation = calendarLiveIconMethod.implementation
                ?: throw PatchException("Calendar live-icon supplier has no implementation")
            val calendarOriginalEntry = calendarImplementation.instructions.firstOrNull()
                ?: throw PatchException("Calendar live-icon supplier is empty")

            calendarLiveIconSupplier.methods.firstOrNull {
                it.name == "getDecoratedIcon" &&
                    it.returnType == "Landroid/graphics/drawable/Drawable;" &&
                    it.parameterTypes.map { type -> type.toString() } == listOf(
                        "Landroid/graphics/drawable/Drawable;",
                        "Landroid/content/Context;",
                        "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
                    )
            } ?: throw PatchException(
                "LiveIconSupplier.getDecoratedIcon(Drawable, Context, ComponentKey) not found"
            )

            calendarLiveIconMethod.addInstructionsWithLabels(
                0,
                """
                    const-string v0, "com.samsung.android.calendar"
                    invoke-virtual { p2 }, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;
                    move-result-object v1
                    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
                    move-result v0
                    if-eqz v0, :calendar_platform_icon_fallback
                    invoke-static { p1 }, $EXT/CalendarLiveIcon;->getSamsungCalendarIcon(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
                    move-result-object v0
                    if-eqz v0, :calendar_platform_icon_fallback
                    invoke-direct { p0, v0, p1, p2 }, $calendarLiveIconCompanion->getDecoratedIcon(Landroid/graphics/drawable/Drawable;Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Landroid/graphics/drawable/Drawable;
                    move-result-object v0
                    return-object v0
                """,
                ExternalLabel("calendar_platform_icon_fallback", calendarOriginalEntry),
            )
            log.info("Samsung Calendar native live-icon hook installed in systemPrivilegesPatch")
        }
'''
patch = patch.replace(marker, hook + "\n" + marker, 1)
patch_path.write_text(patch, encoding="utf-8")

print(f"Overlaid helper: {helper_target}")
print(f"Added package visibility query: {package_query}")
print(f"Integrated Calendar hook into: {patch_path}")
