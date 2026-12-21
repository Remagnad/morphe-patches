import hashlib
import io
import tempfile
import unittest
import zipfile
import xml.etree.ElementTree as ET
from pathlib import Path

from PIL import Image

from tools.build_scale_xy_probe import (
    BASELINE_MASK_SHA256,
    SCALE_X,
    SCALE_Y,
    ROOT_ENTRIES,
    ICON_ENTRIES,
    build_probe,
    validate_probe,
)
from tools.build_mtz import (
    BACKGROUND_ENTRY,
    BORDER_ENTRY,
    MASK_ENTRY,
    PATTERN_ENTRY,
)


class NativeScaleXYProbeTests(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.output = Path(self.temporary.name) / "samsung-squircle-1.0.14-scale-xy.mtz"
        build_probe(self.output)

    def tearDown(self):
        self.temporary.cleanup()

    def test_scale_values_are_present_and_points_mapping_is_absent(self):
        validate_probe(self.output)
        with zipfile.ZipFile(self.output, "r") as mtz:
            with zipfile.ZipFile(io.BytesIO(mtz.read("icons")), "r") as icons:
                root = ET.fromstring(icons.read("transform_config.xml"))

        self.assertEqual(root.findall("PointsMapping"), [])
        self.assertEqual(root.find("ScaleX").attrib, {"value": SCALE_X})
        self.assertEqual(root.find("ScaleY").attrib, {"value": SCALE_Y})

    def test_mask_is_byte_identical_to_verified_baseline(self):
        with zipfile.ZipFile(self.output, "r") as mtz:
            with zipfile.ZipFile(io.BytesIO(mtz.read("icons")), "r") as icons:
                mask = icons.read(MASK_ENTRY)
        self.assertEqual(hashlib.sha256(mask).hexdigest(), BASELINE_MASK_SHA256)

    def test_auxiliary_layers_are_unchanged_and_transparent(self):
        with zipfile.ZipFile(self.output, "r") as mtz:
            with zipfile.ZipFile(io.BytesIO(mtz.read("icons")), "r") as icons:
                self.assertEqual(set(icons.namelist()), ICON_ENTRIES)
                for name in (BACKGROUND_ENTRY, PATTERN_ENTRY, BORDER_ENTRY):
                    with Image.open(io.BytesIO(icons.read(name))) as image:
                        self.assertEqual(image.size, (432, 432))
                        self.assertEqual(image.getchannel("A").getextrema(), (0, 0))

    def test_outer_package_and_metadata_are_valid(self):
        with zipfile.ZipFile(self.output, "r") as mtz:
            self.assertEqual(set(mtz.namelist()), ROOT_ENTRIES)
            description = mtz.read("description.xml")
        metadata = ET.fromstring(description)
        self.assertEqual(metadata.findtext("version"), "1.0.14")
        self.assertEqual(metadata.findtext("uiVersion"), "17")
        self.assertIn(b"ScaleX/ScaleY", description)


if __name__ == "__main__":
    unittest.main()
