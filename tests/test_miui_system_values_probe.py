import io
import tempfile
import unittest
import zipfile
import xml.etree.ElementTree as ET
from pathlib import Path

from tools.build_miui_system_values_probe import (
    IRREGULAR_CONTENT_DP,
    ROOT_ENTRIES,
    SYSTEM_COMPONENT,
    SYSTEM_VALUES_PATH,
    build_probe,
    validate_probe,
)
from tools.build_mtz import MASK_ENTRY
import hashlib


class MiuiSystemValuesProbeTests(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.output = Path(self.temporary.name) / "samsung-squircle-1.0.12-miui-system-values.mtz"
        build_probe(self.output)

    def tearDown(self):
        self.temporary.cleanup()

    def test_component_targets_miui_system_package(self):
        validate_probe(self.output)
        with zipfile.ZipFile(self.output, "r") as mtz:
            self.assertEqual(set(mtz.namelist()), ROOT_ENTRIES)
            with zipfile.ZipFile(io.BytesIO(mtz.read(SYSTEM_COMPONENT)), "r") as module:
                self.assertEqual(set(module.namelist()), {SYSTEM_VALUES_PATH})
                values = ET.fromstring(module.read(SYSTEM_VALUES_PATH))
        self.assertEqual(values.tag, "MIUI_Theme_Values")
        dims = values.findall("dimen")
        self.assertEqual(len(dims), 1)
        self.assertEqual(dims[0].attrib, {"name": "customizer_irregular_content_size"})
        self.assertEqual((dims[0].text or "").strip(), IRREGULAR_CONTENT_DP)

    def test_mask_is_left_unchanged(self):
        with zipfile.ZipFile(self.output, "r") as mtz:
            with zipfile.ZipFile(io.BytesIO(mtz.read("icons")), "r") as icons:
                self.assertEqual(
                    hashlib.sha256(icons.read(MASK_ENTRY)).hexdigest(),
                    "5eb5302acc196d4370e480c008a240c3ba7aa73d8375e93fd6f2b462c371136e",
                )

    def test_no_transform_config_scaling_flags_are_added(self):
        with zipfile.ZipFile(self.output, "r") as mtz:
            with zipfile.ZipFile(io.BytesIO(mtz.read("icons")), "r") as icons:
                config = ET.fromstring(icons.read("transform_config.xml"))
        self.assertFalse(config.findall("OverridedIrregularContentWidth"))
        self.assertFalse(config.findall("OverridedIrregularContentHeight"))
        self.assertFalse(config.findall("PointsMapping"))  # validated by baseline helper

    def test_version_and_metadata(self):
        with zipfile.ZipFile(self.output, "r") as mtz:
            description = mtz.read("description.xml")
        self.assertIn(b"<version><![CDATA[1.0.12]]></version>", description)
        self.assertIn(b"<uiVersion>17</uiVersion>", description)


if __name__ == "__main__":
    unittest.main()
