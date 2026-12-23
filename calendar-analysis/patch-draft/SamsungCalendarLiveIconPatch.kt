package org.ungoogled.patches.samsunglauncher.misc

import app.morphe.patcher.extensions.InstructionExtensions.addInstructionsWithLabels
import app.morphe.patcher.patch.ApkFileType
import app.morphe.patcher.patch.AppTarget
import app.morphe.patcher.patch.Compatibility
import app.morphe.patcher.patch.PatchException
import app.morphe.patcher.patch.bytecodePatch
import app.morphe.patcher.util.smali.ExternalLabel

private val COMPATIBILITY_SAMSUNG_CALENDAR_LIVE_ICON = Compatibility(
    name = "One UI Home - Samsung Calendar live icon",
    packageName = "com.sec.android.app.launcher",
    apkFileType = ApkFileType.APK,
    appIconColor = 0x3E91FF,
    targets = listOf(
        AppTarget(
            version = "15.1.03.75",
            minSdk = 33,
            description = "analysed One UI Home build",
        ),
    ),
)

private const val SAMSUNG_CALENDAR_PACKAGE = "com.samsung.android.calendar"
private const val LIVE_ICON_SUPPLIER_COMPANION =
    "Lcom/honeyspace/ui/common/iconview/LiveIconSupplier\$Companion;"

@Suppress("unused")
val samsungCalendarLiveIconPatch = bytecodePatch(
    name = "Samsung Calendar dynamic icon",
    description = "Uses Samsung Calendar's native LiveIconLoader for One UI Home's live app icon.",
    default = true,
) {
    compatibleWith(COMPATIBILITY_SAMSUNG_CALENDAR_LIVE_ICON)
    dependsOn(enableNonOneUiPatch)

    execute {
        val version = packageMetadata.versionName ?: "(unknown)"
        if (version != "15.1.03.75") {
            throw PatchException(
                "Samsung Calendar live-icon hook is currently matched to One UI Home 15.1.03.75; found $version"
            )
        }

        val companion = mutableClassDefByOrNull(LIVE_ICON_SUPPLIER_COMPANION)
            ?: throw PatchException("LiveIconSupplier.Companion not found")

        val liveIconMethod = companion.methods.firstOrNull {
            it.name == "getIconFromLauncherApps" &&
                it.returnType == "Landroid/graphics/drawable/Drawable;" &&
                it.parameterTypes.map { type -> type.toString() } == listOf(
                    "Landroid/content/Context;",
                    "Lcom/honeyspace/sdk/source/entity/ComponentKey;",
                )
        } ?: throw PatchException(
            "LiveIconSupplier.getIconFromLauncherApps(Context, ComponentKey) not found"
        )

        val implementation = liveIconMethod.implementation
            ?: throw PatchException("LiveIconSupplier.getIconFromLauncherApps has no implementation")
        val originalEntry = implementation.instructions.firstOrNull()
            ?: throw PatchException("LiveIconSupplier.getIconFromLauncherApps is empty")

        companion.methods.firstOrNull {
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

        liveIconMethod.addInstructionsWithLabels(
            0,
            """
                const-string v0, "$SAMSUNG_CALENDAR_PACKAGE"
                invoke-virtual { p2 }, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;
                move-result-object v1
                invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
                move-result v0
                if-eqz v0, :calendar_platform_icon_fallback
                invoke-static { p1 }, Lorg/ungoogled/samsunglauncher/CalendarLiveIcon;->getSamsungCalendarIcon(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
                move-result-object v0
                if-eqz v0, :calendar_platform_icon_fallback
                invoke-direct { p0, v0, p1, p2 }, $LIVE_ICON_SUPPLIER_COMPANION->getDecoratedIcon(Landroid/graphics/drawable/Drawable;Landroid/content/Context;Lcom/honeyspace/sdk/source/entity/ComponentKey;)Landroid/graphics/drawable/Drawable;
                move-result-object v0
                return-object v0
            """,
            ExternalLabel("calendar_platform_icon_fallback", originalEntry),
        )
    }
}
