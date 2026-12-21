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


class SamsungNavigationThemeTests(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.root = Path(self.temporary.name)
        self.output = self.root / "samsung-navigation.mtz"
        self.preview = self.root / "samsung-navigation-preview.png"
        build_theme(self.output, self.preview)

    def tearDown(self):
        self.temporary.cleanup()

    def test_theme_contains_systemui_component(self):
        validate_theme(self.output)
        with zipfile.ZipFile(self.output) as package:
            self.assertIn(COMPONENT, package.namelist())
            metadata = ET.fromstring(package.read("description.xml"))
            self.assertEqual(metadata.findtext("version"), "1.0.22")
            self.assertEqual(metadata.findtext("uiVersion"), "17")

    def test_original_oneui_icon_mask_is_preserved(self):
        with zipfile.ZipFile(self.output) as package:
            with zipfile.ZipFile(io.BytesIO(package.read("icons"))) as icons:
                self.assertEqual(
                    hashlib.sha256(icons.read("res/drawable-xxhdpi/icon_mask.png")).hexdigest(),
                    BASELINE_MASK_SHA256,
                )

    def test_systemui_contains_both_resource_trees(self):
        with zipfile.ZipFile(self.output) as package:
            with zipfile.ZipFile(io.BytesIO(package.read(COMPONENT))) as component:
                expected = {
                    f"{directory}/{name}"
                    for directory in (RESOURCE_DIR, NIGHT_MODE_DIR)
                    for name in ICON_NAMES
                }
                self.assertEqual(set(component.namelist()), expected)

    def test_navigation_images_match_testnet_canvas_and_alpha(self):
        with zipfile.ZipFile(self.output) as package:
            with zipfile.ZipFile(io.BytesIO(package.read(COMPONENT))) as component:
                for directory in (RESOURCE_DIR, NIGHT_MODE_DIR):
                    for name in ICON_NAMES:
                        with Image.open(io.BytesIO(component.read(f"{directory}/{name}"))) as image:
                            self.assertEqual(image.size, (SIZE, SIZE))
                            self.assertEqual(image.mode, "RGBA")
                            self.assertEqual(image.getpixel((0, 0))[3], 0)
                            self.assertIsNotNone(image.getchannel("A").getbbox())
                            expected_alpha = 229 if "_darkmode" in name else 204
                            self.assertEqual(image.getchannel("A").getextrema()[1], expected_alpha)

    def test_light_and_dark_button_variants_use_contrasting_inks(self):
        with zipfile.ZipFile(self.output) as package:
            with zipfile.ZipFile(io.BytesIO(package.read(COMPONENT))) as component:
                light = Image.open(io.BytesIO(component.read(f"{RESOURCE_DIR}/ic_sysbar_back.png"))).convert("RGBA")
                dark = Image.open(io.BytesIO(component.read(f"{RESOURCE_DIR}/ic_sysbar_back_darkmode.png"))).convert("RGBA")
                light_pixels = [pixel for pixel in light.getdata() if pixel[3] > 200]
                dark_pixels = [pixel for pixel in dark.getdata() if pixel[3] > 200]
        self.assertTrue(light_pixels)
        self.assertTrue(dark_pixels)
        self.assertGreater(sum(sum(pixel[:3]) for pixel in light_pixels) / len(light_pixels), 650)
        self.assertLess(sum(sum(pixel[:3]) for pixel in dark_pixels) / len(dark_pixels), 100)

    def test_normal_and_night_mode_assets_are_identical(self):
        with zipfile.ZipFile(self.output) as package:
            with zipfile.ZipFile(io.BytesIO(package.read(COMPONENT))) as component:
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
