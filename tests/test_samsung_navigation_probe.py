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
    build_theme,
    validate_theme,
)

EXPECTED_BOUNDS = {
    "home": (34, 34, 86, 86),
    "recent": (11, 34, 63, 86),
}
EXPECTED_OPTICAL_CENTERS = {
    "recent": 37.0,
    "home": 60.0,
    "back": 85.5,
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
            self.assertEqual(metadata.findtext("version"), "1.0.26")
            self.assertEqual(metadata.findtext("uiVersion"), "17")

    def test_original_oneui_icon_mask_is_preserved(self):
        with zipfile.ZipFile(self.output) as package:
            with zipfile.ZipFile(io.BytesIO(package.read("icons"))) as icons:
                self.assertEqual(
                    hashlib.sha256(icons.read("res/drawable-xxhdpi/icon_mask.png")).hexdigest(),
                    BASELINE_MASK_SHA256,
                )

    def test_systemui_contains_both_resource_trees(self):
        with self._component() as component:
            expected = {
                f"{directory}/{name}"
                for directory in (RESOURCE_DIR, NIGHT_MODE_DIR)
                for name in ICON_NAMES
            }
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

    def test_side_buttons_have_wider_gaps_from_home(self):
        with self._component() as component:
            centers = {}
            for name in ("recent", "home", "back"):
                data = component.read(f"{RESOURCE_DIR}/ic_sysbar_{name}.png")
                bounds, _, _ = visible_metrics(data)
                centers[name] = (bounds[0] + bounds[2]) / 2
        self.assertAlmostEqual(centers["recent"], EXPECTED_OPTICAL_CENTERS["recent"], delta=0.6)
        self.assertAlmostEqual(centers["home"], EXPECTED_OPTICAL_CENTERS["home"], delta=0.6)
        self.assertAlmostEqual(centers["back"], EXPECTED_OPTICAL_CENTERS["back"], delta=0.6)
        self.assertLess(centers["recent"], centers["home"] - 20)
        self.assertGreater(centers["back"], centers["home"] + 20)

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
        self.assertEqual(runs, [(11, 17), (34, 40), (57, 63)])

    def test_normal_and_night_mode_assets_are_identical(self):
        with self._component() as component:
            for name in ICON_NAMES:
                self.assertEqual(
                    component.read(f"{RESOURCE_DIR}/{name}"),
                    component.read(f"{NIGHT_MODE_DIR}/{name}"),
                )

    def test_navigation_preview_is_generated(self):
        self.assertTrue(self.preview.is_file())
        with Image.open(self.preview) as image:
            self.assertEqual(image.size, (540, 160))


if __name__ == "__main__":
    unittest.main()
