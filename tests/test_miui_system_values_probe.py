import io
import tempfile
import unittest
import zipfile
import xml.etree.ElementTree as ET
from pathlib import Path

from tools.build_miui_system_values_probe import (
    ICON_CONTENT_DP,
    ICON_SIZE_DP,
    IRREGULAR_CONTENT_DP,
    ROOT_ENTRIES,
    FRAMEWORK_COMPONENT,
    FRAMEWORK_VALUES_PATH,
    build_probe,
    validate_probe,
)
from tools.build_mtz import MASK_ENTRY
import hashlib


class MiuiSystemValuesProbeTests(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.output = Path(self.temporary.name) / "samsung-squircle-1.0.13-framework-values.mtz"
        build_probe(self.output)

    def tearDown(self):
        self.temporary.cleanup()

    def test_component_uses_framework_miui_res_layout(self):
        validate_probe(self.output)
        with zipfile.ZipFile(self.output, "r") as mtz:
            self.assertEqual(set(mtz.namelist()), ROOT_ENTRIES)
            self.assertIn(FRAMEWORK_COMPONENT, mtz.namelist())
            with zipfile.ZipFile(io.BytesIO(mtz.read(FRAMEWORK_COMPONENT)), "r") as module:
                self.assertEqual(set(module.namelist()), {FRAMEWORK_VALUES_PATH})
                values = ET.fromstring(module.read(FRAMEWORK_VALUES_PATH))
        self.assertEqual(values.tag, "MIUI_Theme_Values")
        dimensions = {
            node.attrib["name"]: (node.text or "").strip()
            for node in values.findall("dimen")
        }
        self.assertEqual(
            dimensions,
            {
                "customizer_icon_content_size": ICON_CONTENT_DP,
                "customizer_irregular_content_size": IRREGULAR_CONTENT_DP,
                "customizer_icon_size": ICON_SIZE_DP,
            },
        )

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
        self.assertEqual(len(config.findall("PointsMapping")), 1)

    def test_version_and_metadata(self):
        with zipfile.ZipFile(self.output, "r") as mtz:
            description = mtz.read("description.xml")
        self.assertIn(b"<version><![CDATA[1.0.13]]></version>", description)
        self.assertIn(b"<uiVersion>17</uiVersion>", description)


if __name__ == "__main__":
    unittest.main()
