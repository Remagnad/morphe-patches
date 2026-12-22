import hashlib
import io
import tempfile
import unittest
import zipfile
from pathlib import Path
import xml.etree.ElementTree as ET

from PIL import Image, ImageDraw

from tools.build_spaced_release_mtz import (
    COMPONENT_NAME,
    EXPECTED_COMPONENT_ENTRIES,
    HOME_BOUNDS,
    HOME_CANVAS_SIZE,
    HOME_ICON_PATHS,
    HOME_REFERENCE_CROP,
    HOME_REFERENCE_MASK_SHA256,
    HOME_STROKE_WIDTH_PX,
    HOME_CENTERLINE_SMOOTHING_DEGREES,
    ICON_NAMES,
    TARGET_VERSION,
    THEME_VALUE_PATHS,
    UNCHANGED_NAV_PNG_PATHS,
    build_theme,
    expected_layouts,
    load_home_reference_mask,
    package_entries,
    patch_home_icon,
    patch_theme_values,
    validate_package,
)


def make_values(margin=".2W"):
    normal = f"left[{margin}],recent[1WC];home;back[1WC],right[{margin}]"
    reverse = f"left[{margin}],back[1WC];home;recent[1WC],right[{margin}]"
    lines = [
        '<?xml version="1.0" encoding="utf-8"?>',
        "<MIUI_Theme_Values>",
        f'<string name="config_navBarLayout">{normal}</string>',
        f'<string name="config_navBarLayout_left">{normal}</string>',
        f'<string name="config_navBarLayout_right">{normal}</string>',
        f'<string name="config_navBarLayout_reverse">{reverse}</string>',
        f'<string name="config_navBarLayout_reverse_left">{reverse}</string>',
        f'<string name="config_navBarLayout_reverse_right">{reverse}</string>',
        "</MIUI_Theme_Values>",
        "",
    ]
    return "\n".join(lines).encode()


def make_home_icon(color, opacity, radius=12):
    scale = 8
    stroke = 6
    mask = Image.new("L", (HOME_CANVAS_SIZE * scale, HOME_CANVAS_SIZE * scale), 0)
    draw = ImageDraw.Draw(mask)
    left, top, right, bottom = HOME_BOUNDS
    draw.rounded_rectangle(
        tuple(value * scale for value in (left, top, right, bottom)),
        radius=radius * scale,
        fill=255,
    )
    draw.rounded_rectangle(
        tuple(value * scale for value in (left + stroke, top + stroke, right - stroke, bottom - stroke)),
        radius=(radius - stroke) * scale,
        fill=0,
    )
    mask = mask.resize((HOME_CANVAS_SIZE, HOME_CANVAS_SIZE), Image.Resampling.LANCZOS)
    crop = mask.crop(HOME_BOUNDS)
    clipped = Image.new("L", (HOME_CANVAS_SIZE, HOME_CANVAS_SIZE), 0)
    clipped.paste(crop, HOME_BOUNDS[:2])
    alpha = clipped.point(lambda value: (value * opacity + 127) // 255)
    image = Image.new("RGBA", (HOME_CANVAS_SIZE, HOME_CANVAS_SIZE), (*color, 0))
    image.putalpha(alpha)
    output = io.BytesIO()
    image.save(output, format="PNG", optimize=False)
    return output.getvalue()


def make_fixture(path: Path):
    component_buffer = io.BytesIO()
    with zipfile.ZipFile(component_buffer, "w", zipfile.ZIP_DEFLATED) as component:
        for name in ICON_NAMES:
            for relative_name in (name, "nightmode/" + name):
                if "ic_sysbar_home" in name:
                    dark = "darkmode" in name
                    component.writestr(
                        relative_name,
                        make_home_icon((0, 0, 0) if dark else (255, 255, 255), 229 if dark else 204),
                    )
                else:
                    component.writestr(relative_name, b"PNG artwork " + relative_name.encode())
        component.writestr("theme_values.xml", make_values())
        component.writestr("nightmode/theme_values.xml", make_values())

    icons_buffer = io.BytesIO()
    with zipfile.ZipFile(icons_buffer, "w", zipfile.ZIP_DEFLATED) as icons:
        icons.writestr("res/drawable-xxhdpi/icon_mask.png", b"approved icon mask")
        icons.writestr("transform_config.xml", b"approved transform")

    description = (
        b"<?xml version='1.0' encoding='utf-8'?>\n"
        b"<theme><version>1.0.29</version><uiVersion>17</uiVersion></theme>\n"
    )
    with zipfile.ZipFile(path, "w", zipfile.ZIP_DEFLATED) as mtz:
        mtz.writestr("description.xml", description)
        mtz.writestr("icons", icons_buffer.getvalue())
        mtz.writestr(COMPONENT_NAME, component_buffer.getvalue())
        mtz.writestr("preview/preview_icons_0.jpg", b"approved preview")


class HomeIconPatchTests(unittest.TestCase):
    def test_reference_mask_is_the_expected_screenshot_crop(self):
        mask = load_home_reference_mask()
        self.assertEqual(mask.size, (54, 54))
        self.assertEqual(mask.getbbox(), (0, 0, 54, 54))
        self.assertEqual(HOME_REFERENCE_CROP, (238, 36, 271, 69))
        midline = [0, 1, 2, 3, 4, 48, 49, 50, 51, 52]
        self.assertEqual([x for x in range(54) if mask.getpixel((x, 27)) >= 128], midline)
        self.assertEqual([y for y in range(54) if mask.getpixel((27, y)) >= 128], midline)
        self.assertEqual(HOME_STROKE_WIDTH_PX, 5.2)
        self.assertEqual(HOME_CENTERLINE_SMOOTHING_DEGREES, 0.8)

    def test_home_icon_uses_reference_shape_and_keeps_native_bounds(self):
        source_bytes = make_home_icon((255, 255, 255), 204, radius=12)
        output_bytes = patch_home_icon(source_bytes)
        reference = load_home_reference_mask()
        expected = Image.new("L", (HOME_CANVAS_SIZE, HOME_CANVAS_SIZE), 0)
        expected.paste(reference, HOME_BOUNDS[:2])
        expected = expected.point(lambda value: (value * 204 + 127) // 255)

        with Image.open(io.BytesIO(source_bytes)) as source, Image.open(io.BytesIO(output_bytes)) as output:
            source_alpha = source.getchannel("A")
            output_alpha = output.getchannel("A")
            self.assertEqual(output.size, source.size)
            self.assertEqual(output_alpha.getbbox(), source_alpha.getbbox())
            self.assertEqual(output_alpha.getbbox(), HOME_BOUNDS)
            self.assertEqual(output_alpha.tobytes(), expected.tobytes())
            self.assertNotEqual(output_alpha.tobytes(), source_alpha.tobytes())
            self.assertEqual(max(output_alpha.getdata()), 204)

    def test_darkmode_home_icon_keeps_black_foreground_and_opacity(self):
        source = make_home_icon((0, 0, 0), 229, radius=12)
        output = patch_home_icon(source)
        with Image.open(io.BytesIO(output)) as image:
            pixels = [pixel for pixel in image.getdata() if pixel[3] > 0]
            self.assertEqual({pixel[:3] for pixel in pixels}, {(0, 0, 0)})
            self.assertEqual(max(pixel[3] for pixel in pixels), 229)

    def test_rejects_unexpected_home_icon_canvas(self):
        image = Image.new("RGBA", (64, 64), (255, 255, 255, 0))
        output = io.BytesIO()
        image.save(output, format="PNG")
        with self.assertRaises(ValueError):
            patch_home_icon(output.getvalue())


class ReleaseSpacingPatchTests(unittest.TestCase):
    def test_patch_changes_only_outer_weights_and_keeps_xml_layout(self):
        source = make_values(".2W")
        output = patch_theme_values(source)
        root = ET.fromstring(output)
        layouts = {
            node.attrib["name"]: (node.text or "").strip()
            for node in root.findall("string")
        }
        self.assertEqual(layouts, expected_layouts(".175W"))
        self.assertEqual(source.count(b".2W"), 12)
        self.assertEqual(output.count(b".175W"), 12)

    def test_rejects_an_unrecognized_source_weight(self):
        with self.assertRaises(ValueError):
            patch_theme_values(make_values(".5W"))

    def test_build_preserves_everything_except_layouts_and_four_home_icons(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            source_path = root / "source.mtz"
            output_path = root / "output.mtz"
            make_fixture(source_path)

            manifest = build_theme(source_path, output_path, expected_source_sha256=None)
            source = package_entries(source_path.read_bytes())
            output = package_entries(output_path.read_bytes())

            self.assertEqual(set(source), set(output))
            self.assertEqual(source["icons"], output["icons"])
            self.assertEqual(source["preview/preview_icons_0.jpg"], output["preview/preview_icons_0.jpg"])
            self.assertEqual(
                ET.fromstring(output["description.xml"]).findtext("version"),
                TARGET_VERSION,
            )

            src_component = package_entries(source[COMPONENT_NAME])
            out_component = package_entries(output[COMPONENT_NAME])
            changed = [name for name in src_component if src_component[name] != out_component[name]]
            self.assertEqual(
                sorted(changed),
                sorted((*THEME_VALUE_PATHS, *HOME_ICON_PATHS)),
            )
            self.assertEqual(set(src_component), EXPECTED_COMPONENT_ENTRIES)

            for name in UNCHANGED_NAV_PNG_PATHS:
                self.assertEqual(src_component[name], out_component[name], name)
            for path in HOME_ICON_PATHS:
                self.assertEqual(out_component[path], patch_home_icon(src_component[path]))
            for path in THEME_VALUE_PATHS:
                self.assertEqual(
                    hashlib.sha256(out_component[path]).hexdigest(),
                    hashlib.sha256(patch_theme_values(src_component[path])).hexdigest(),
                )

            self.assertEqual(
                manifest["changed_outer_entries"],
                ["com.android.systemui", "description.xml"],
            )
            self.assertEqual(
                manifest["changed_systemui_entries"],
                sorted((*THEME_VALUE_PATHS, *HOME_ICON_PATHS)),
            )
            self.assertEqual(len(manifest["home_icons"]), 4)
            self.assertEqual(manifest["home_reference"]["mask_sha256"], HOME_REFERENCE_MASK_SHA256)
            self.assertEqual(manifest["home_reference"]["crop_box"], list(HOME_REFERENCE_CROP))
            self.assertEqual(
                manifest["home_reference"]["method"],
                "smoothed reference centerline with constant-width stroke",
            )
            self.assertEqual(
                manifest["home_reference"]["stroke_width_px"],
                HOME_STROKE_WIDTH_PX,
            )
            self.assertEqual(
                manifest["home_reference"]["centerline_smoothing_sigma_degrees"],
                HOME_CENTERLINE_SMOOTHING_DEGREES,
            )
            self.assertEqual(len(manifest["unchanged"]["unchanged_navigation_png_paths"]), 8)
            self.assertTrue(manifest["unchanged"]["unchanged_navigation_pngs_byte_identical"])

    def test_source_hash_guard_rejects_another_theme(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            source_path = root / "source.mtz"
            output_path = root / "output.mtz"
            make_fixture(source_path)
            with self.assertRaises(ValueError):
                build_theme(source_path, output_path, expected_source_sha256="0" * 64)

    def test_validator_rejects_extra_or_missing_component_files(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            source_path = root / "source.mtz"
            output_path = root / "output.mtz"
            make_fixture(source_path)
            source = package_entries(source_path.read_bytes())

            component_buffer = io.BytesIO()
            with zipfile.ZipFile(io.BytesIO(source[COMPONENT_NAME])) as original:
                with zipfile.ZipFile(component_buffer, "w") as component:
                    for item in original.infolist():
                        component.writestr(item, original.read(item.filename))
                    component.writestr("theme_values_extra.xml", b"<bad/>")

            with zipfile.ZipFile(output_path, "w") as mtz:
                mtz.writestr("description.xml", source["description.xml"])
                mtz.writestr("icons", source["icons"])
                mtz.writestr(COMPONENT_NAME, component_buffer.getvalue())
                mtz.writestr("preview/preview_icons_0.jpg", source["preview/preview_icons_0.jpg"])

            with self.assertRaises(ValueError):
                validate_package(source_path.read_bytes(), output_path.read_bytes())


if __name__ == "__main__":
    unittest.main()

# CI run for screenshot-matched Home icon geometry.

# CI run: verify constant-width Home stroke and softened transitions.

# CI rerun after correcting the antialiased edge pixel guard.
