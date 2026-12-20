import tempfile
import unittest
import zipfile
from pathlib import Path

from tools.build_mtz import MASK_ENTRY, build_mtz, make_config_path, squircle_points


class SquircleMtzTests(unittest.TestCase):
    def test_contour_is_closed_in_theme_coordinate_space(self):
        points = squircle_points(4.0)
        self.assertEqual(len(points), 192)
        self.assertTrue(all(0.0 <= x <= 100.0 and 0.0 <= y <= 100.0 for x, y in points))
        self.assertTrue(make_config_path(4.0).startswith("M100 50"))

    def test_builds_nested_icons_archive_and_preview(self):
        with tempfile.TemporaryDirectory() as temporary:
            output = Path(temporary) / "samsung-squircle.mtz"
            build_mtz(output)

            with zipfile.ZipFile(output) as mtz:
                self.assertIn("description.xml", mtz.namelist())
                self.assertIn("icons", mtz.namelist())
                self.assertIn("preview/preview_icons_0.jpg", mtz.namelist())

                with zipfile.ZipFile(__import__("io").BytesIO(mtz.read("icons"))) as icons:
                    self.assertIn("transform_config.xml", icons.namelist())
                    self.assertIn(MASK_ENTRY, icons.namelist())
                    config = icons.read("transform_config.xml")
                    self.assertIn(b'name="ConfigIconMask"', config)
                    self.assertIn(b'name="UseDynamicIcon" value="true"', config)


if __name__ == "__main__":
    unittest.main()
