import hashlib
import io
import tempfile
import unittest
import zipfile
import xml.etree.ElementTree as ET
from pathlib import Path

from PIL import Image

from tools.build_centered_mapping_probe import (
    BASELINE_MASK_SHA256,
    CENTERED_MAPPING,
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


class CenteredMappingProbeTests(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.output = Path(self.temporary.name) / "samsung-squircle-1.0.15-centered-zoom.mtz"
        build_probe(self.output)

    def tearDown(self):
        self.temporary.cleanup()

    def test_mapping_is_symmetric_and_scales_around_center(self):
        validate_probe(self.output)
        with zipfile.ZipFile(self.output, "r") as mtz:
            with zipfile.ZipFile(io.BytesIO(mtz.read("icons")), "r") as icons:
                root = ET.fromstring(icons.read("transform_config.xml"))

        self.assertEqual(root.findall("ScaleX"), [])
        self.assertEqual(root.findall("ScaleY"), [])
        actual = tuple(point.attrib for point in root.findall("PointsMapping/Point"))
        self.assertEqual(actual, CENTERED_MAPPING)

        source_min = float(CENTERED_MAPPING[0]["fromX"])
        source_max = float(CENTERED_MAPPING[2]["fromX"])
        target_min = float(CENTERED_MAPPING[0]["toX"])
        target_max = float(CENTERED_MAPPING[2]["toX"])
        self.assertAlmostEqual((target_max - target_min) / (source_max - source_min), 1.25)
        self.assertAlmostEqual((source_min + source_max) / 2, 45.0)
        self.assertAlmostEqual((target_min + target_max) / 2, 45.0)

    def test_mask_is_byte_identical_to_verified_baseline(self):
        with zipfile.ZipFile(self.output, "r") as mtz:
            with zipfile.ZipFile(io.BytesIO(mtz.read("icons")), "r") as icons:
                mask = icons.read(MASK_ENTRY)
        self.assertEqual(hashlib.sha256(mask).hexdigest(), BASELINE_MASK_SHA256)

    def test_auxiliary_layers_remain_transparent(self):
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
        self.assertEqual(metadata.findtext("version"), "1.0.15")
        self.assertEqual(metadata.findtext("uiVersion"), "17")
        self.assertIn(b"PointsMapping", description)


if __name__ == "__main__":
    unittest.main()
