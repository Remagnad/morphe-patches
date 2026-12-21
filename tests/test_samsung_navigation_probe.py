import hashlib
import io
import tempfile
import unittest
import zipfile
import xml.etree.ElementTree as ET
from pathlib import Path

from PIL import Image

from tools.build_samsung_navigation_probe import (
    BASELINE_MASK_SHA256,
    COMPONENT,
    ICON_NAMES,
    NIGHT_MODE_DIR,
    RESOURCE_DIR,
    SIZE,
    NAVIGATION_LAYOUTS,
    SYSTEMUI_VALUES_PATH,
    build_theme,
    validate_theme,
)

EXPECTED_BOUNDS = {
    "home": (34, 34, 86, 86),
    "recent": (34, 34, 86, 86),
}
EXPECTED_OPTICAL_CENTERS = {
    "recent": 60.0,
    "home": 60.0,
    "back": 59.5,
}
TARGET_MEAN_ALPHA = {
    "back": 5.58,
    "home": 14.08,
    "recent": 13.28,
}


def visible_metrics(data):
    with Image.open(io.BytesIO(data)) as source:
        alpha = source.convert("RGBA").getchannel("A")
        maximum = alpha.getextrema()[1]
        threshold = round(maximum * 0.5)
        bounds = alpha.point(lambda value: 255 if value >= threshold else 0).getbbox()
        histogram = alpha.histogram()
        mean_alpha = sum(value * count for value, count in enumerate(histogram)) / (
            alpha.width * alpha.height
        )
        normalized_mean = mean_alpha * 204 / maximum
        return bounds, normalized_mean, maximum


class SamsungNavigationThemeTests(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.root = Path(self.temporary.name)
        self.output = self.root / "samsung-navigation.mtz"
        self.preview = self.root / "samsung-navigation-preview.png"
        build_theme(self.output, self.preview)

    def tearDown(self):
        self.temporary.cleanup()

    def _component(self):
        with zipfile.ZipFile(self.output) as package:
            return zipfile.ZipFile(io.BytesIO(package.read(COMPONENT)))

    def test_theme_contains_systemui_component(self):
        validate_theme(self.output)
        with zipfile.ZipFile(self.output) as package:
            self.assertIn(COMPONENT, package.namelist())
            metadata = ET.fromstring(package.read("description.xml"))
            self.assertEqual(metadata.findtext("version"), "1.0.33")
            self.assertEqual(metadata.findtext("uiVersion"), "17")

    def test_original_oneui_icon_mask_is_preserved(self):
        with zipfile.ZipFile(self.output) as package:
            with zipfile.ZipFile(io.BytesIO(package.read("icons"))) as icons:
                self.assertEqual(
                    hashlib.sha256(icons.read("res/drawable-xxhdpi/icon_mask.png")).hexdigest(),
                    BASELINE_MASK_SHA256,
                )

    def test_app_icon_archive_contents_match_the_1_0_26_baseline(self):
        expected_hashes = {
            "res/drawable-xxhdpi/icon_background.png": "7903e90b0ebdd0e2ba5dfbbd382dfc6dc75cb81977c93938552f23f16152e7a6",
            "res/drawable-xxhdpi/icon_border.png": "7903e90b0ebdd0e2ba5dfbbd382dfc6dc75cb81977c93938552f23f16152e7a6",
            "res/drawable-xxhdpi/icon_mask.png": BASELINE_MASK_SHA256,
            "res/drawable-xxhdpi/icon_pattern.png": "7903e90b0ebdd0e2ba5dfbbd382dfc6dc75cb81977c93938552f23f16152e7a6",
            "transform_config.xml": "c7f3de7acd507a5792af75795ac6e28a152f9b5ff3002a733edc23f065ff399b",
        }
        with zipfile.ZipFile(self.output) as package:
            with zipfile.ZipFile(io.BytesIO(package.read("icons"))) as icons:
                self.assertEqual(set(icons.namelist()), set(expected_hashes))
                for path, expected in expected_hashes.items():
                    self.assertEqual(hashlib.sha256(icons.read(path)).hexdigest(), expected, path)

    def test_systemui_contains_both_resource_trees(self):
        with self._component() as component:
            expected = {
                f"{directory}/{name}"
                for directory in (RESOURCE_DIR, NIGHT_MODE_DIR)
                for name in ICON_NAMES
            }
            expected.add(SYSTEMUI_VALUES_PATH)
            self.assertEqual(set(component.namelist()), expected)

    def test_navigation_images_keep_testnet_canvas_and_opacity(self):
        with self._component() as component:
            for directory in (RESOURCE_DIR, NIGHT_MODE_DIR):
                for name in ICON_NAMES:
                    with Image.open(io.BytesIO(component.read(f"{directory}/{name}"))) as image:
                        self.assertEqual(image.size, (SIZE, SIZE))
                        self.assertEqual(image.mode, "RGBA")
                        self.assertEqual(image.getpixel((0, 0))[3], 0)
                        self.assertIsNotNone(image.getchannel("A").getbbox())
                        expected_alpha = 229 if "_darkmode" in name else 204
                        self.assertEqual(image.getchannel("A").getextrema()[1], expected_alpha)

    def test_all_three_symbols_are_about_15_percent_taller(self):
        with self._component() as component:
            for name in ("back", "home", "recent"):
                data = component.read(f"{RESOURCE_DIR}/ic_sysbar_{name}.png")
                bounds, _, _ = visible_metrics(data)
                self.assertEqual(bounds[3] - bounds[1], 52, name)
                self.assertEqual(bounds[1], 34, name)
                self.assertEqual(bounds[3], 86, name)
                if name in EXPECTED_BOUNDS:
                    self.assertEqual(bounds, EXPECTED_BOUNDS[name], name)

    def test_all_navigation_artwork_is_centered_on_its_png_canvas(self):
        with self._component() as component:
            centers = {}
            for name in ("recent", "home", "back"):
                data = component.read(f"{RESOURCE_DIR}/ic_sysbar_{name}.png")
                bounds, _, _ = visible_metrics(data)
                centers[name] = (bounds[0] + bounds[2]) / 2
        for name, expected in EXPECTED_OPTICAL_CENTERS.items():
            self.assertAlmostEqual(centers[name], expected, delta=0.6, msg=name)
        for center in centers.values():
            self.assertAlmostEqual(center, 60.0, delta=0.6)

    def test_symbol_area_matches_the_larger_target(self):
        with self._component() as component:
            for name, expected in TARGET_MEAN_ALPHA.items():
                for variant in ("", "_darkmode"):
                    data = component.read(f"{RESOURCE_DIR}/ic_sysbar_{name}{variant}.png")
                    _, normalized_mean, _ = visible_metrics(data)
                    self.assertAlmostEqual(normalized_mean, expected, delta=0.75, msg=name)

    def test_home_is_a_52px_rounded_square_not_a_circle(self):
        with self._component() as component:
            home = Image.open(
                io.BytesIO(component.read(f"{RESOURCE_DIR}/ic_sysbar_home.png"))
            ).convert("RGBA")
        alpha = home.getchannel("A")
        self.assertGreater(alpha.getpixel((60, 34)), 150)
        self.assertGreater(alpha.getpixel((34, 60)), 150)
        self.assertLess(alpha.getpixel((60, 60)), 5)
        self.assertLess(alpha.getpixel((35, 35)), 5)

    def test_recents_has_larger_wider_spaced_vertical_strokes(self):
        with self._component() as component:
            image = Image.open(
                io.BytesIO(component.read(f"{RESOURCE_DIR}/ic_sysbar_recent.png"))
            ).convert("RGBA")
        alpha = image.getchannel("A")
        runs = []
        active = False
        for x in range(alpha.width):
            visible = alpha.getpixel((x, 60)) >= 102
            if visible and not active:
                start = x
                active = True
            elif active and not visible:
                runs.append((start, x))
                active = False
        if active:
            runs.append((start, alpha.width))
        self.assertEqual(runs, [(34, 40), (57, 63), (80, 86)])

    def test_normal_and_night_mode_assets_are_identical(self):
        with self._component() as component:
            for name in ICON_NAMES:
                self.assertEqual(
                    component.read(f"{RESOURCE_DIR}/{name}"),
                    component.read(f"{NIGHT_MODE_DIR}/{name}"),
                )


    def test_navigation_pngs_match_1_0_27_exactly(self):
        expected_hashes = {
            "ic_sysbar_back.png": "b389cc6db3c061675a7fece9c8c19cf9eb6b6cd54e5cd5980dab03bedfbfd5f8",
            "ic_sysbar_back_darkmode.png": "41eb8a0134ef9b5c69e3602d2f90adb50377f82dc25017d183ae117e0a82657c",
            "ic_sysbar_home.png": "06c37f9e16b085c5934666476c47794262eda44f1b289a317ecd4c7e611a8fd1",
            "ic_sysbar_home_darkmode.png": "218652528de7ec0a491ffd809093be21bf5302d83034d60fbc8acdc2f1a5065c",
            "ic_sysbar_recent.png": "7090f5038a5a652450654a270bf7f7e10edaf788648651d1626ddb0ca9bb72ac",
            "ic_sysbar_recent_darkmode.png": "aa27a697d19af650c7a6d487869febfbe9bc9d7d1a96b7014431335c4a99830b",
        }
        with self._component() as component:
            for name, expected in expected_hashes.items():
                for directory in (RESOURCE_DIR, NIGHT_MODE_DIR):
                    data = component.read(f"{directory}/{name}")
                    self.assertEqual(hashlib.sha256(data).hexdigest(), expected, name)

    def test_theme_values_override_all_weighted_navigation_variants(self):
        with self._component() as component:
            values = ET.fromstring(component.read(SYSTEMUI_VALUES_PATH))
            self.assertEqual(values.tag, "MIUI_Theme_Values")
            self.assertEqual(values.attrib, {})
            layouts = {
                node.attrib["name"]: (node.text or "").strip()
                for node in values.findall("string")
            }
            self.assertEqual(layouts, NAVIGATION_LAYOUTS)
            self.assertEqual(len(layouts), 6)
            self.assertFalse(any(path.startswith("nightmode/") and path.endswith("theme_values.xml")
                                 for path in component.namelist()))

            normal = "left[.18W],recent[1WC];home;back[1WC],right[.18W]"
            reverse = "left[.18W],back[1WC];home;recent[1WC],right[.18W]"
            for key in ("config_navBarLayout", "config_navBarLayout_left", "config_navBarLayout_right"):
                self.assertEqual(layouts[key], normal)
            for key in ("config_navBarLayout_reverse", "config_navBarLayout_reverse_left",
                        "config_navBarLayout_reverse_right"):
                self.assertEqual(layouts[key], reverse)

    def test_navigation_preview_is_generated(self):
        self.assertTrue(self.preview.is_file())
        with Image.open(self.preview) as image:
            self.assertEqual(image.size, (540, 160))


if __name__ == "__main__":
    unittest.main()
