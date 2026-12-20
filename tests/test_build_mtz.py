import io
import tempfile
import unittest
import zipfile
from pathlib import Path
import xml.etree.ElementTree as ET

from tools.build_mtz import (
    EXPECTED_CONFIGS,
    build_mtz,
    make_description,
    make_transform_config,
    validate_transform_config,
)


class NativeFullMaskMtzTests(unittest.TestCase):
    def test_emits_all_native_full_mask_contracts(self):
        config = make_transform_config()
        validate_transform_config(config)
        root = ET.fromstring(config)
        self.assertEqual(
            {node.attrib["name"]: node.attrib["value"] for node in root},
            EXPECTED_CONFIGS,
        )
        self.assertEqual(len(root), 3)

    def test_uses_full_bleed_mask_without_legacy_compositor(self):
        config = make_transform_config().decode()
        self.assertIn('name="SupportLayerIcon" value="true"', config)
        self.assertIn('name="UseDynamicIcon" value="true"', config)
        self.assertIn('name="ConfigIconMask"', config)
        self.assertNotIn("PointsMapping", config)
        self.assertNotIn('weight=', config)
        self.assertIn("H50H66.7731", config)
        self.assertIn("100 36.7781", config)

    def test_metadata_is_v17(self):
        description = make_description()
        self.assertIn(b"<theme>", description)
        self.assertIn(b"<uiVersion>17</uiVersion>", description)
        self.assertIn(b"<version><![CDATA[1.0.5]]></version>", description)

    def test_build_contains_no_legacy_bitmap_icon_layers(self):
        with tempfile.TemporaryDirectory() as temporary:
            output = Path(temporary) / "samsung-squircle.mtz"
            build_mtz(output)

            with zipfile.ZipFile(output) as mtz:
                self.assertEqual(
                    set(mtz.namelist()),
                    {"description.xml", "icons", "preview/preview_icons_0.jpg"},
                )
                with zipfile.ZipFile(io.BytesIO(mtz.read("icons"))) as icons:
                    self.assertEqual(set(icons.namelist()), {"transform_config.xml"})
                    validate_transform_config(icons.read("transform_config.xml"))
                    self.assertNotIn("res/drawable-xxhdpi/icon_mask.png", icons.namelist())
                    self.assertNotIn("res/drawable-xxhdpi/icon_pattern.png", icons.namelist())
                    self.assertNotIn("res/drawable-xxhdpi/icon_border.png", icons.namelist())
                    self.assertNotIn("res/drawable-xxhdpi/icon_background.png", icons.namelist())

    def test_rejects_legacy_mapping_and_false_layer_contract(self):
        bad = b"""<IconTransform>
          <Config name="SupportLayerIcon" value="false"/>
          <Config name="UseDynamicIcon" value="true"/>
          <Config name="ConfigIconMask" value="M0 0H100V100H0Z"/>
          <PointsMapping/>
        </IconTransform>"""
        with self.assertRaises(ValueError):
            validate_transform_config(bad)


if __name__ == "__main__":
    unittest.main()
