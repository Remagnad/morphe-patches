import hashlib
import io
import tempfile
import unittest
import zipfile
from pathlib import Path
import xml.etree.ElementTree as ET

from PIL import Image

from tools.build_mtz import (
    BACKGROUND_ENTRY,
    BORDER_ENTRY,
    EXPECTED_CONFIGS,
    EXPECTED_POINTS_MAPPING,
    MASK_ENTRY,
    MASK_SIZE,
    ONE_UI_MASK_PATH,
    PATTERN_ENTRY,
    build_mtz,
    make_description,
    make_mask_png,
    make_transform_config,
    one_ui_contour,
    validate_transform_config,
)


class OneUiMaskTests(unittest.TestCase):
    def test_uses_the_exact_one_ui_cubic_path(self):
        expected = (
            "M99 50"
            "C99 6.935 77.063 1 50 1"
            "C22.935 1 1 6.935 1 50"
            "C1 93.063 22.935 99 50 99"
            "C77.063 99 99 93.063 99 50"
            "Z"
        )
        self.assertEqual(ONE_UI_MASK_PATH, expected)

        points = one_ui_contour()
        self.assertEqual(len(points), 4 * 512)
        self.assertAlmostEqual(points[0][0], 99.0, places=6)
        self.assertAlmostEqual(points[0][1], 50.0, places=6)
        self.assertAlmostEqual(points[512][0], 50.0, places=6)
        self.assertAlmostEqual(points[512][1], 1.0, places=6)

    def test_transform_uses_same_path_and_stable_layer_contract(self):
        config = make_transform_config()
        validate_transform_config(config)
        root = ET.fromstring(config)
        configs = {
            node.attrib["name"]: node.attrib["value"]
            for node in root.findall("Config")
        }
        self.assertEqual(configs, EXPECTED_CONFIGS)
        self.assertEqual(configs["SupportLayerIcon"], "false")
        self.assertEqual(configs["UseDynamicIcon"], "true")
        self.assertEqual(configs["ConfigIconMask"], ONE_UI_MASK_PATH)
        points = tuple(
            node.attrib for node in root.findall("PointsMapping/Point")
        )
        self.assertEqual(points, EXPECTED_POINTS_MAPPING)
        self.assertEqual(points[0]["fromX"], "3.333333")
        self.assertEqual(points[0]["toX"], "0.0")
        self.assertEqual(points[2]["fromX"], "86.666667")
        self.assertEqual(points[2]["toX"], "90.0")
        for point in points:
            for key in ("fromX", "fromY", "toX", "toY"):
                self.assertGreaterEqual(float(point[key]), 0.0)
                self.assertLessEqual(float(point[key]), 90.0)

    def test_png_mask_is_byte_identical_to_the_verified_1_0_6_mask(self):
        digest = hashlib.sha256(make_mask_png()).hexdigest()
        self.assertEqual(
            digest,
            "5eb5302acc196d4370e480c008a240c3ba7aa73d8375e93fd6f2b462c371136e",
        )

    def test_png_mask_keeps_one_ui_one_percent_inset(self):
        with Image.open(io.BytesIO(make_mask_png())) as mask:
            self.assertEqual(mask.size, (MASK_SIZE, MASK_SIZE))
            alpha = mask.getchannel("A")
            middle = MASK_SIZE // 2
            self.assertGreater(alpha.getpixel((middle, middle)), 250)
            for point in (
                (0, 0),
                (MASK_SIZE - 1, 0),
                (0, MASK_SIZE - 1),
                (MASK_SIZE - 1, MASK_SIZE - 1),
                (middle, 0),
                (0, middle),
                (middle, MASK_SIZE - 1),
                (MASK_SIZE - 1, middle),
            ):
                self.assertLess(alpha.getpixel(point), 8, f"Expected transparent at {point}")
            self.assertGreater(alpha.getpixel((middle, 12)), 240)

    def test_metadata_is_current_v17(self):
        description = make_description()
        self.assertIn(b"<theme>", description)
        self.assertIn(b"<uiVersion>17</uiVersion>", description)
        self.assertIn(b"<version><![CDATA[1.0.8]]></version>", description)

    def test_build_contains_matching_mask_and_empty_auxiliary_layers(self):
        with tempfile.TemporaryDirectory() as temporary:
            output = Path(temporary) / "samsung-squircle.mtz"
            build_mtz(output)
            with zipfile.ZipFile(output) as mtz:
                self.assertEqual(
                    set(mtz.namelist()),
                    {"description.xml", "icons", "preview/preview_icons_0.jpg"},
                )
                with zipfile.ZipFile(io.BytesIO(mtz.read("icons"))) as icons:
                    self.assertEqual(
                        set(icons.namelist()),
                        {
                            "transform_config.xml",
                            MASK_ENTRY,
                            BACKGROUND_ENTRY,
                            PATTERN_ENTRY,
                            BORDER_ENTRY,
                        },
                    )
                    validate_transform_config(icons.read("transform_config.xml"))
                    for layer in (BACKGROUND_ENTRY, PATTERN_ENTRY, BORDER_ENTRY):
                        with Image.open(io.BytesIO(icons.read(layer))) as image:
                            self.assertEqual(image.getchannel("A").getextrema(), (0, 0))

    def test_rejects_changed_support_layer_or_path(self):
        bad = b"""<IconTransform>
          <Config name="SupportLayerIcon" value="true"/>
          <Config name="UseDynamicIcon" value="true"/>
          <Config name="ConfigIconMask" value="M0 0H100V100H0Z"/>
          <PointsMapping>
            <Point fromX="0.0" fromY="0.0" toX="0.0" toY="0.0"/>
            <Point fromX="0.0" fromY="90.0" toX="0.0" toY="90.0"/>
            <Point fromX="90.0" fromY="90.0" toX="90.0" toY="90.0"/>
            <Point fromX="90.0" fromY="0.0" toX="90.0" toY="0.0"/>
          </PointsMapping>
        </IconTransform>"""
        with self.assertRaises(ValueError):
            validate_transform_config(bad)


if __name__ == "__main__":
    unittest.main()
