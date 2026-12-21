import hashlib
import io
import tempfile
import unittest
import zipfile
import xml.etree.ElementTree as ET
from pathlib import Path

from PIL import Image

from tools.build_per_app_override_probe import (
    BASELINE_MASK_SHA256,
    ICON_ENTRIES,
    OVERRIDE_ENTRY,
    ROOT_ENTRIES,
    build_probe,
    validate_probe,
)
from tools.build_mtz import MASK_ENTRY


class PerAppOverrideProbeTests(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.output = Path(self.temporary.name) / "samsung-squircle-1.0.16-per-app-probe.mtz"
        build_probe(self.output)

    def tearDown(self):
        self.temporary.cleanup()

    def test_only_one_package_specific_icon_is_added(self):
        validate_probe(self.output)
        with zipfile.ZipFile(self.output, "r") as mtz:
            self.assertEqual(set(mtz.namelist()), ROOT_ENTRIES)
            with zipfile.ZipFile(io.BytesIO(mtz.read("icons")), "r") as icons:
                self.assertEqual(set(icons.namelist()), ICON_ENTRIES)
                self.assertIn(OVERRIDE_ENTRY, icons.namelist())

    def test_one_ui_mask_is_unchanged(self):
        with zipfile.ZipFile(self.output, "r") as mtz:
            with zipfile.ZipFile(io.BytesIO(mtz.read("icons")), "r") as icons:
                self.assertEqual(
                    hashlib.sha256(icons.read(MASK_ENTRY)).hexdigest(),
                    BASELINE_MASK_SHA256,
                )

    def test_no_global_zoom_is_present(self):
        with zipfile.ZipFile(self.output, "r") as mtz:
            with zipfile.ZipFile(io.BytesIO(mtz.read("icons")), "r") as icons:
                root = ET.fromstring(icons.read("transform_config.xml"))
        self.assertEqual(root.findall("ScaleX"), [])
        self.assertEqual(root.findall("ScaleY"), [])

    def test_per_app_override_is_rgba_one_ui_squircle(self):
        with zipfile.ZipFile(self.output, "r") as mtz:
            with zipfile.ZipFile(io.BytesIO(mtz.read("icons")), "r") as icons:
                with Image.open(io.BytesIO(icons.read(OVERRIDE_ENTRY))) as image:
                    self.assertEqual(image.mode, "RGBA")
                    self.assertEqual(image.size, (432, 432))
                    alpha = image.getchannel("A")
                    self.assertGreater(alpha.getpixel((216, 216)), 250)
                    self.assertLess(alpha.getpixel((0, 0)), 8)


if __name__ == "__main__":
    unittest.main()
