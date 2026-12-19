package org.ungoogled.patches.samsungclock.misc

import app.morphe.patcher.patch.PatchException
import app.morphe.patcher.patch.resourcePatch
import org.ungoogled.patches.samsungclock.SamsungClockConstants.COMPATIBILITY_SAMSUNG_CLOCK
import org.w3c.dom.Element
import java.io.File

private const val CLOCK_ICON = "ic_launcher_clock"
private const val DYNAMIC_FOREGROUND = "clock_adaptive_fg_dynamic"

/**
 * Exposes the clock hands through Launcher3's public dynamic-clock metadata and RotateDrawable layers.
 * The existing pre-composed foreground remains available as a source asset; the adaptive icon uses
 * separate hands so launchers implementing Launcher3's ClockDrawableWrapper can update their rotation.
 */
@Suppress("unused")
val standardDynamicClockIconPatch = resourcePatch(
    name = "Standard dynamic clock icon",
    description = "Adds Launcher3-compatible dynamic-clock metadata and standard drawable layers for launchers that implement ClockDrawableWrapper.",
    default = true,
) {
    compatibleWith(COMPATIBILITY_SAMSUNG_CLOCK)

    execute {
        decode("res/mipmap*", "res/drawable*")
        val res = this["res"]

        val mipmapDirs = res.listFiles().orEmpty()
            .filter { it.isDirectory && it.name.startsWith("mipmap-") }

        val iconFiles = mipmapDirs
            .map { File(it, "$CLOCK_ICON.xml") }
            .filter { it.isFile }

        if (iconFiles.size < 3) {
            throw PatchException("expected at least three density variants of $CLOCK_ICON.xml, found ${iconFiles.size}")
        }

        val requiredAssets = listOf(
            "clock_adaptive_dial_default.png",
            "clock_adaptive_hour_default.png",
            "clock_adaptive_min_default.png",
        )
        for (asset in requiredAssets) {
            if (mipmapDirs.none { File(it, asset).isFile }) {
                throw PatchException("required clock icon layer not found: $asset")
            }
        }

        val drawableDir = File(res, "drawable")
        if (!drawableDir.exists() && !drawableDir.mkdirs()) {
            throw PatchException("could not create drawable resource directory")
        }

        File(drawableDir, "$DYNAMIC_FOREGROUND.xml").writeText(
            """
            <?xml version="1.0" encoding="utf-8"?>
            <layer-list xmlns:android="http://schemas.android.com/apk/res/android">
                <item android:drawable="@mipmap/clock_adaptive_dial_default" />
                <item>
                    <rotate
                        android:drawable="@mipmap/clock_adaptive_hour_default"
                        android:fromDegrees="300.0"
                        android:toDegrees="5300.0"
                        android:pivotX="50.0%"
                        android:pivotY="50.0%" />
                </item>
                <item>
                    <rotate
                        android:drawable="@mipmap/clock_adaptive_min_default"
                        android:fromDegrees="60.0"
                        android:toDegrees="60060.0"
                        android:pivotX="50.0%"
                        android:pivotY="50.0%" />
                </item>
            </layer-list>
            """.trimIndent(),
        )

        for (icon in iconFiles) {
            document("res/${icon.parentFile.name}/${icon.name}").use { xml ->
                val root = xml.documentElement
                if (root.tagName != "adaptive-icon") {
                    throw PatchException("${icon.name} is no longer an adaptive icon")
                }

                val background = root.getElementsByTagName("background").item(0) as? Element
                val foreground = root.getElementsByTagName("foreground").item(0) as? Element
                val monochrome = root.getElementsByTagName("monochrome").item(0) as? Element

                if (background?.getAttribute("android:drawable") != "@mipmap/clock_adaptive_bg" ||
                    foreground?.getAttribute("android:drawable") != "@mipmap/clock_adaptive_fg" ||
                    monochrome?.getAttribute("android:drawable") != "@mipmap/clock_adaptive_mono"
                ) {
                    throw PatchException("${icon.name} no longer references the expected Samsung clock icon layers")
                }

                foreground.setAttribute("android:drawable", "@drawable/$DYNAMIC_FOREGROUND")
            }
        }

        document("AndroidManifest.xml").use { manifest ->
            val applications = manifest.getElementsByTagName("application")
            val application = applications.item(0) as? Element
                ?: throw PatchException("application element not found")

            if (application.getAttribute("android:icon") != "@mipmap/$CLOCK_ICON") {
                throw PatchException("application icon no longer points to @mipmap/$CLOCK_ICON")
            }

            fun setMetadata(name: String, resource: String? = null, value: String? = null) {
                val children = (0 until application.childNodes.length)
                    .map { application.childNodes.item(it) }
                    .filterIsInstance<Element>()
                val item = children.firstOrNull {
                    it.tagName == "meta-data" && it.getAttribute("android:name") == name
                } ?: manifest.createElement("meta-data").also { application.appendChild(it) }

                item.setAttribute("android:name", name)
                if (resource != null) {
                    item.removeAttribute("android:value")
                    item.setAttribute("android:resource", resource)
                } else {
                    item.removeAttribute("android:resource")
                    item.setAttribute("android:value", value ?: throw PatchException("metadata value missing for $name"))
                }
            }

            setMetadata(
                "com.android.launcher3.LEVEL_PER_TICK_ICON_ROUND",
                resource = "@mipmap/$CLOCK_ICON",
            )
            setMetadata("com.android.launcher3.HOUR_LAYER_INDEX", value = "1")
            setMetadata("com.android.launcher3.MINUTE_LAYER_INDEX", value = "2")
            setMetadata("com.android.launcher3.DEFAULT_HOUR", value = "10")
            setMetadata("com.android.launcher3.DEFAULT_MINUTE", value = "10")
        }
    }
}
