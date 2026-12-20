import io
import tempfile
import unittest
import zipfile
from pathlib import Path

from PIL import Image

from tools.build_mtz import (
    CONFIG_ICON_MASK,
    MASK_ENTRY,
    MASK_SIZE,
    MASK_SOURCE,
    build_mtz,
    make_mask_png,
    make_transform_config,
    validate_mask,
    validate_transform_config,
)


class ReferenceMaskMtzTests(unittest.TestCase):
    def test_uses_reference_bezier_path_and_transform_settings(self):
        config = make_transform_config(1.0)
        validate_transform_config(config)
        self.assertIn(b'name="SupportLayerIcon" value="false"', config)
        self.assertIn(b'name="ConfigIconMask" weight="0"', config)
        self.assertNotIn(b"UseDynamicIcon", config)
        self.assertIn(CONFIG_ICON_MASK.encode(), config)

    def test_mapping_matches_working_reference(self):
        config = make_transform_config(1.0).decode()
        self.assertIn('toX="-4.9" toY="-4.9"', config)
        self.assertIn('toX="-4.9" toY="94.9"', config)
        self.assertIn('toX="93.0" toY="94.9"', config)
        self.assertIn('toX="94.9" toY="-4.9"', config)

    def test_mask_is_the_black_400px_reference_asset(self):
        self.assertTrue(MASK_SOURCE.is_file())
        self.assertEqual(make_mask_png(), MASK_SOURCE.read_bytes())
        validate_mask(make_mask_png())
        with Image.open(io.BytesIO(make_mask_png())) as image:
            self.assertEqual(image.size, (MASK_SIZE, MASK_SIZE))
            self.assertEqual(image.getpixel((MASK_SIZE // 2, MASK_SIZE // 2)), (0, 0, 0, 255))
            self.assertEqual(image.getpixel((0, 0))[3], 0)

    def test_builds_only_global_mask_and_transform_resources(self):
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
                        {"transform_config.xml", MASK_ENTRY},
                    )
                    validate_transform_config(icons.read("transform_config.xml"))
                    validate_mask(icons.read(MASK_ENTRY))

    def test_scaled_mapping_is_validated_against_requested_scale(self):
        config = make_transform_config(0.8)
        validate_transform_config(config, 0.8)
        self.assertNotIn('toX="-4.9"', config.decode())

    def test_content_scale_validation(self):
        with self.assertRaises(ValueError):
            make_transform_config(1.3)
        with self.assertRaises(ValueError):
            make_transform_config(0.4)


if __name__ == "__main__":
    unittest.main()
