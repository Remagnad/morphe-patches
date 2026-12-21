import hashlib
import io
import tempfile
import unittest
import zipfile
import xml.etree.ElementTree as ET
from pathlib import Path

from PIL import Image

from tools.build_mtz import (
    BACKGROUND_ENTRY,
    BORDER_ENTRY,
    MASK_ENTRY,
    PATTERN_ENTRY,
)
from tools.build_content_fit_probe import (
    BASELINE_MASK_SHA256,
    IDENTITY_MAPPING,
    ROOT_ENTRIES,
    LAYER_ENTRIES,
    build_probe,
    validate_probe,
)


class PerIconContentFitTests(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.output = Path(self.temporary.name) / "samsung-squircle-1.0.11-content-fit.mtz"
        build_probe(self.output)

    def tearDown(self):
        self.temporary.cleanup()

    def _read_package(self):
        with zipfile.ZipFile(self.output, "r") as mtz:
            self.assertEqual(set(mtz.namelist()), ROOT_ENTRIES)
            description = mtz.read("description.xml")
            with zipfile.ZipFile(io.BytesIO(mtz.read("icons")), "r") as icons:
                layers = {name: icons.read(name) for name in icons.namelist()}
        return description, layers

    def test_only_irregular_content_target_is_added(self):
        validate_probe(self.output)
        _, layers = self._read_package()
        root = ET.fromstring(layers["transform_config.xml"])

        width = root.findall("OverridedIrregularContentWidth")
        height = root.findall("OverridedIrregularContentHeight")
        self.assertEqual(len(width), 1)
        self.assertEqual(len(height), 1)
        self.assertEqual(width[0].attrib, {"value": "44dp"})
        self.assertEqual(height[0].attrib, {"value": "44dp"})

        # These are per-drawable target bounds, not a global scale matrix.
        self.assertEqual(
            tuple(point.attrib for point in root.findall("PointsMapping/Point")),
            IDENTITY_MAPPING,
        )

    def test_original_one_ui_mask_is_unchanged(self):
        _, layers = self._read_package()
        self.assertEqual(
            hashlib.sha256(layers[MASK_ENTRY]).hexdigest(),
            BASELINE_MASK_SHA256,
        )

    def test_original_auxiliary_layers_are_preserved(self):
        _, layers = self._read_package()
        self.assertEqual(set(layers), LAYER_ENTRIES)
        for entry in (BACKGROUND_ENTRY, PATTERN_ENTRY, BORDER_ENTRY):
            with Image.open(io.BytesIO(layers[entry])) as image:
                self.assertEqual(image.size, (432, 432))
                self.assertEqual(image.getchannel("A").getextrema(), (0, 0))

    def test_metadata_stays_v17(self):
        description, _ = self._read_package()
        self.assertIn(b"<version><![CDATA[1.0.11]]></version>", description)
        self.assertIn(b"<uiVersion>17</uiVersion>", description)


if __name__ == "__main__":
    unittest.main()
