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
from tools.build_native_icon_tests import (
    BASELINE_MASK_SHA256,
    IDENTITY_MAPPING,
    LAYER_ENTRIES,
    ROOT_ENTRIES,
    build_probes,
    validate_probe,
)


class NativeIconFitProbeTests(unittest.TestCase):
    def setUp(self):
        self.temporary = tempfile.TemporaryDirectory()
        self.output_dir = Path(self.temporary.name)
        self.no_mapping, self.layer_support = build_probes(self.output_dir)

    def tearDown(self):
        self.temporary.cleanup()

    def _read_package(self, path):
        with zipfile.ZipFile(path, "r") as mtz:
            outer = {name: mtz.read(name) for name in mtz.namelist()}
        with zipfile.ZipFile(io.BytesIO(outer["icons"]), "r") as icons:
            inner = {name: icons.read(name) for name in icons.namelist()}
        return outer, inner

    def test_1_0_9_omits_only_the_explicit_mapping(self):
        validate_probe(
            self.no_mapping,
            version="1.0.9",
            support_layer_icon=False,
            include_points_mapping=False,
        )
        _, inner = self._read_package(self.no_mapping)
        root = ET.fromstring(inner["transform_config.xml"])
        self.assertEqual(root.findall("PointsMapping"), [])
        configs = {node.attrib["name"]: node.attrib["value"] for node in root.findall("Config")}
        self.assertEqual(configs["SupportLayerIcon"], "false")
        self.assertEqual(configs["UseDynamicIcon"], "true")

    def test_1_0_10_changes_only_support_layer_flag(self):
        validate_probe(
            self.layer_support,
            version="1.0.10",
            support_layer_icon=True,
            include_points_mapping=True,
        )
        _, inner = self._read_package(self.layer_support)
        root = ET.fromstring(inner["transform_config.xml"])
        points = tuple(node.attrib for node in root.findall("PointsMapping/Point"))
        self.assertEqual(points, IDENTITY_MAPPING)
        configs = {node.attrib["name"]: node.attrib["value"] for node in root.findall("Config")}
        self.assertEqual(configs["SupportLayerIcon"], "true")
        self.assertEqual(configs["UseDynamicIcon"], "true")

    def test_both_probes_keep_the_1_0_6_mask_and_auxiliary_layers(self):
        outer_a, inner_a = self._read_package(self.no_mapping)
        outer_b, inner_b = self._read_package(self.layer_support)

        self.assertEqual(set(outer_a), ROOT_ENTRIES)
        self.assertEqual(set(outer_b), ROOT_ENTRIES)
        self.assertEqual(set(inner_a), LAYER_ENTRIES)
        self.assertEqual(set(inner_b), LAYER_ENTRIES)

        for inner in (inner_a, inner_b):
            self.assertEqual(
                hashlib.sha256(inner[MASK_ENTRY]).hexdigest(),
                BASELINE_MASK_SHA256,
            )
            for entry in (BACKGROUND_ENTRY, PATTERN_ENTRY, BORDER_ENTRY):
                with Image.open(io.BytesIO(inner[entry])) as image:
                    self.assertEqual(image.size, (432, 432))
                    self.assertEqual(image.getchannel("A").getextrema(), (0, 0))

        for entry in (MASK_ENTRY, BACKGROUND_ENTRY, PATTERN_ENTRY, BORDER_ENTRY):
            self.assertEqual(inner_a[entry], inner_b[entry])
        self.assertEqual(
            outer_a["preview/preview_icons_0.jpg"],
            outer_b["preview/preview_icons_0.jpg"],
        )

    def test_versions_and_v17_metadata_are_distinct(self):
        outer_a, _ = self._read_package(self.no_mapping)
        outer_b, _ = self._read_package(self.layer_support)
        self.assertIn(b"<version><![CDATA[1.0.9]]></version>", outer_a["description.xml"])
        self.assertIn(b"<version><![CDATA[1.0.10]]></version>", outer_b["description.xml"])
        self.assertIn(b"<uiVersion>17</uiVersion>", outer_a["description.xml"])
        self.assertIn(b"<uiVersion>17</uiVersion>", outer_b["description.xml"])


if __name__ == "__main__":
    unittest.main()
