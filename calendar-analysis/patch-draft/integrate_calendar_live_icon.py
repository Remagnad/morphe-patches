#!/usr/bin/env python3
"""Integrate the Calendar live-icon bridge into a temporary Morphe source checkout.

This script only edits SOURCE_ROOT. CI checks out mexicam-flys-rebirth into a disposable directory,
overlays these changes, and builds an artifact without committing to any source or release branch.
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
clock_helper = source / "extensions/samsunglauncher/src/main/java/org/ungoogled/samsunglauncher/LiveIcon.java"
patch_path = source / "patches/src/main/kotlin/org/ungoogled/patches/samsunglauncher/misc/EnableNonOneUiPatch.kt"

for path in (helper_source, clock_helper, patch_path):
    if not path.is_file():
        raise SystemExit(f"required file missing: {path}")

# The clean baseline must preserve the already integrated Samsung Clock live-icon path.
# This guard prevents another accidental build against main or an incomplete baseline.
clock_source = clock_helper.read_text(encoding="utf-8")
patch = patch_path.read_text(encoding="utf-8")
if "getSamsungClockIcon" not in clock_source or "getSamsungClockIcon" not in patch:
    raise SystemExit("base checkout is missing the existing Samsung Clock live-icon implementation; expected mexicam-flys-rebirth baseline")
if "android.util.Log" in helper_source.read_text(encoding="utf-8"):
    raise SystemExit("clean Calendar helper must not add debug logging")

helper_target.parent.mkdir(parents=True, exist_ok=True)
shutil.copyfile(helper_source, helper_target)

if "CalendarLiveIcon->getSamsungCalendarIcon" in patch:
    raise SystemExit("Calendar live-icon hook already present; refusing duplicate injection")
if "calendarPackageQuery" in patch:
    raise SystemExit("Calendar package-visibility query already present; refusing duplicate injection")

# The extension manifest is only part of the .mpe bundle; it is NOT merged into the
# patched One UI Home APK. Add package visibility through the launcher's actual resourcePatch.
manifest_marker = '        document("AndroidManifest.xml").use { manifest ->'
if patch.count(manifest_marker) != 1:
    raise SystemExit("expected exactly one resourcePatch AndroidManifest.xml document block")

manifest_injection = r'''
        // Calendar's native LiveIconLoader asks One UI Home's PackageManager for
        // ApplicationInfo and Resources. Add the package visibility declaration to
        // the TARGET LAUNCHER APK manifest (the .mpe extension manifest is not merged).
        val calendarPackageQueryName = "com.samsung.android.calendar"
        val calendarApplicationNode = manifest.getElementsByTagName("application").item(0)
            ?: throw PatchException("no <application> in the manifest for Calendar package visibility")
        val calendarQueriesNodes = manifest.getElementsByTagName("queries")
        val calendarQueries = if (calendarQueriesNodes.length > 0) {
            calendarQueriesNodes.item(0) as Element
        } else {
            val newQueries = manifest.createElement("queries")
            manifest.documentElement.insertBefore(newQueries, calendarApplicationNode)
            newQueries
        }
        val calendarPackageNodes = calendarQueries.getElementsByTagName("package")
        val calendarPackageAlreadyVisible = (0 until calendarPackageNodes.length).any {
            (calendarPackageNodes.item(it) as Element).getAttribute("android:name") == calendarPackageQueryName
        }
        if (!calendarPackageAlreadyVisible) {
            val calendarPackageQuery = manifest.createElement("package")
            calendarPackageQuery.setAttribute("android:name", calendarPackageQueryName)
            calendarQueries.appendChild(calendarPackageQuery)
        }
'''
patch = patch.replace(manifest_marker, manifest_marker + "\n" + manifest_injection, 1)

hook_marker = "        val windows = redirectCalls(WINDOW_CALLS)"
if patch.count(hook_marker) != 1:
    raise SystemExit("expected exactly one systemPrivilegesPatch insertion point")

hook = r'''
        // One UI Home 15.1 already schedules Calendar's date-key refresh. Supply the drawable
        // from Samsung Calendar itself; keep the launcher's cache, formatter and timer intact.
        // This is integrated into the required compatibility patch, not a separate optional patch.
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
patch = patch.replace(hook_marker, hook + "\n" + hook_marker, 1)
patch_path.write_text(patch, encoding="utf-8")

print("Verified base preserves the existing Samsung Clock live-icon implementation.")
print(f"Overlaid helper: {helper_target}")
print("Added Calendar package visibility to the target One UI Home APK manifest resource patch.")
print(f"Integrated Calendar hook into: {patch_path}")
