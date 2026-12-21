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
    EXPECTED_CONFIGS,
    EXPECTED_POINTS_MAPPING,
    MASK_ENTRY,
    PATTERN_ENTRY,
)
from tools.build_content_aware_fit_probe import (
    BASELINE_MASK_SHA256,
    ROOT_ENTRIES,
    TARGET_MAPPING,
    VERSION,
    build_probe,
    rewrite_transform_config,
)


class ContentAwareTransformTests(unittest.TestCase):
    def test_filter_uses_per_bitmap_alpha_bounds(self):
        with tempfile.TemporaryDirectory() as temporary:
            output = build_probe(Path(temporary) / "content-aware.mtz")
            with zipfile.ZipFile(output) as mtz:
                with zipfile.ZipFile(io.BytesIO(mtz.read("icons"))) as icons:
                    root = ET.fromstring(icons.read("transform_config.xml"))
                    filters = root.findall("IconFilters")
                    self.assertEqual(len(filters), 1)
                    filter_nodes = filters[0].findall("Filter")
                    self.assertEqual([node.attrib["name"] for node in filter_nodes], ["Convolution", "Transform"])
                    alpha_params = {
                        p.attrib["name"]: p.attrib["value"]
                        for p in filter_nodes[0].findall("Param")
                    }
                    self.assertEqual(
                        alpha_params,
                        {
                            "Matrix": "1,1,1,1,1,1,1,1,1",
                            "Divisor": "9",
                            "RepeatCount": "3",
                            "Channel": "A",
                        },
                    )
                    transform_params = {
                        p.attrib["name"]: p.attrib["value"]
                        for p in filter_nodes[1].findall("Param")
                    }
                    self.assertEqual(
                        transform_params,
                        {
                            "PointsMapping": TARGET_MAPPING,
                            "BasedOnContent": "true",
                            "ContentKeepAspectRatio": "true",
                            "MinVisibleAlpha": "1",
                        },
                    )

    def test_content_target_stays_full_viewport(self):
        # The safety adjustment belongs in alpha-bound detection, not global scaling.
        self.assertEqual(TARGET_MAPPING, "0,0,90,0,90,90,0,90")

    def test_global_mapping_stays_identity(self):
        with tempfile.TemporaryDirectory() as temporary:
            output = build_probe(Path(temporary) / "content-aware.mtz")
            with zipfile.ZipFile(output) as mtz:
                with zipfile.ZipFile(io.BytesIO(mtz.read("icons"))) as icons:
                    root = ET.fromstring(icons.read("transform_config.xml"))
                    points = tuple(
                        point.attrib for point in root.findall("PointsMapping/Point")
                    )
                    self.assertEqual(points, EXPECTED_POINTS_MAPPING)

    def test_mask_and_theme_structure_are_preserved(self):
        with tempfile.TemporaryDirectory() as temporary:
            output = build_probe(Path(temporary) / "content-aware.mtz")
            with zipfile.ZipFile(output) as mtz:
                self.assertEqual(set(mtz.namelist()), ROOT_ENTRIES)
                metadata = ET.fromstring(mtz.read("description.xml"))
                self.assertEqual(metadata.findtext("version"), VERSION)
                self.assertEqual(metadata.findtext("uiVersion"), "17")
                with zipfile.ZipFile(io.BytesIO(mtz.read("icons"))) as icons:
                    self.assertEqual(
                        __import__("hashlib").sha256(icons.read(MASK_ENTRY)).hexdigest(),
                        BASELINE_MASK_SHA256,
                    )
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
                    for layer in (BACKGROUND_ENTRY, PATTERN_ENTRY, BORDER_ENTRY):
                        with Image.open(io.BytesIO(icons.read(layer))) as image:
                            self.assertEqual(image.getchannel("A").getextrema(), (0, 0))

    def test_xml_uses_only_recognized_transform_filter_parameters(self):
        from tools.build_mtz import make_transform_config

        transformed = ET.fromstring(
            rewrite_transform_config(make_transform_config())
        )
        self.assertEqual(
            {
                node.attrib["name"]: node.attrib["value"]
                for node in transformed.findall("Config")
            },
            EXPECTED_CONFIGS,
        )
        filter_nodes = transformed.findall("IconFilters/Filter")
        self.assertEqual([node.attrib["name"] for node in filter_nodes], ["Convolution", "Transform"])

    def test_alpha_threshold_is_a_real_filter_parameter(self):
        # The Xiaomi setter is setMinVisibleAlpha(int); XML values are parsed by reflection.
        transformed = ET.fromstring(
            rewrite_transform_config(__import__("tools.build_mtz", fromlist=["make_transform_config"]).make_transform_config())
        )
        params = {
            p.attrib["name"]: p.attrib["value"]
            for p in transformed.findall("IconFilters/Filter[@name='Transform']/Param")
        }
        self.assertEqual(params["MinVisibleAlpha"], "1")
        self.assertEqual(params["BasedOnContent"], "true")


if __name__ == "__main__":
    unittest.main()
