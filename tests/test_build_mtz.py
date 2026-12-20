import io
import tempfile
import unittest
import zipfile
from pathlib import Path

from PIL import Image

from tools.build_mtz import (
    BACKGROUND_ENTRY,
    BORDER_ENTRY,
    MASK_ENTRY,
    PATTERN_ENTRY,
    build_mtz,
    make_config_path,
    squircle_points,
)


class SquircleMtzTests(unittest.TestCase):
    def test_contour_is_closed_in_theme_coordinate_space(self):
        points = squircle_points(3.0)
        self.assertEqual(len(points), 192)
        self.assertTrue(all(0.0 <= x <= 100.0 and 0.0 <= y <= 100.0 for x, y in points))
        self.assertTrue(make_config_path(3.0).startswith("M100 50"))

    def test_builds_mask_only_archive_without_decorative_layers(self):
        with tempfile.TemporaryDirectory() as temporary:
            output = Path(temporary) / "samsung-squircle.mtz"
            build_mtz(output)

            with zipfile.ZipFile(output) as mtz:
                self.assertIn("description.xml", mtz.namelist())
                self.assertIn("icons", mtz.namelist())
                self.assertIn("preview/preview_icons_0.jpg", mtz.namelist())

                with zipfile.ZipFile(io.BytesIO(mtz.read("icons"))) as icons:
                    for entry in (
                        "transform_config.xml",
                        MASK_ENTRY,
                        BACKGROUND_ENTRY,
                        PATTERN_ENTRY,
                        BORDER_ENTRY,
                    ):
                        self.assertIn(entry, icons.namelist())

                    config = icons.read("transform_config.xml")
                    self.assertIn(b'name="SupportLayerIcon" value="false"', config)
                    self.assertIn(b'name="UseDynamicIcon" value="true"', config)
                    self.assertIn(b'name="ConfigIconMask"', config)

                    for entry in (BACKGROUND_ENTRY, PATTERN_ENTRY, BORDER_ENTRY):
                        with Image.open(io.BytesIO(icons.read(entry))) as layer:
                            self.assertEqual(layer.getchannel("A").getextrema(), (0, 0))


if __name__ == "__main__":
    unittest.main()
