import hashlib
import io
import tempfile
import unittest
import zipfile
from pathlib import Path
import xml.etree.ElementTree as ET

from tools.build_spaced_release_mtz import (
    COMPONENT_NAME,
    EXPECTED_COMPONENT_ENTRIES,
    ICON_NAMES,
    TARGET_VERSION,
    THEME_VALUE_PATHS,
    build_theme,
    expected_layouts,
    package_entries,
    patch_theme_values,
    validate_package,
)


def make_values(margin=".2W"):
    normal = f"left[{margin}],recent[1WC];home;back[1WC],right[{margin}]"
    reverse = f"left[{margin}],back[1WC];home;recent[1WC],right[{margin}]"
    lines = [
        '<?xml version="1.0" encoding="utf-8"?>',
        "<MIUI_Theme_Values>",
        f'    <string name="config_navBarLayout">{normal}</string>',
        f'    <string name="config_navBarLayout_left">{normal}</string>',
        f'    <string name="config_navBarLayout_right">{normal}</string>',
        f'    <string name="config_navBarLayout_reverse">{reverse}</string>',
        f'    <string name="config_navBarLayout_reverse_left">{reverse}</string>',
        f'    <string name="config_navBarLayout_reverse_right">{reverse}</string>',
        "</MIUI_Theme_Values>",
        "",
    ]
    return "\n".join(lines).encode()


def make_fixture(path: Path):
    component_buffer = io.BytesIO()
    with zipfile.ZipFile(component_buffer, "w", zipfile.ZIP_DEFLATED) as component:
        for name in ICON_NAMES:
            component.writestr(name, b"PNG artwork " + name.encode())
            component.writestr("nightmode/" + name, b"PNG artwork " + name.encode())
        component.writestr("theme_values.xml", make_values())
        component.writestr("nightmode/theme_values.xml", make_values())

    icons_buffer = io.BytesIO()
    with zipfile.ZipFile(icons_buffer, "w", zipfile.ZIP_DEFLATED) as icons:
        icons.writestr("res/drawable-xxhdpi/icon_mask.png", b"approved icon mask")
        icons.writestr("transform_config.xml", b"approved transform")

    description = (
        b"<?xml version='1.0' encoding='utf-8'?>\n"
        b"<theme><version>1.0.29</version><uiVersion>17</uiVersion></theme>\n"
    )
    with zipfile.ZipFile(path, "w", zipfile.ZIP_DEFLATED) as mtz:
        mtz.writestr("description.xml", description)
        mtz.writestr("icons", icons_buffer.getvalue())
        mtz.writestr(COMPONENT_NAME, component_buffer.getvalue())
        mtz.writestr("preview/preview_icons_0.jpg", b"approved preview")


class ReleaseSpacingPatchTests(unittest.TestCase):
    def test_patch_changes_only_outer_weights_and_keeps_xml_layout(self):
        source = make_values(".2W")
        output = patch_theme_values(source)
        root = ET.fromstring(output)
        layouts = {
            node.attrib["name"]: (node.text or "").strip()
            for node in root.findall("string")
        }
        self.assertEqual(layouts, expected_layouts(".175W"))
        self.assertEqual(source.count(b".2W"), 12)
        self.assertEqual(output.count(b".175W"), 12)

    def test_rejects_an_unrecognized_source_weight(self):
        with self.assertRaises(ValueError):
            patch_theme_values(make_values(".5W"))

    def test_build_preserves_everything_except_two_xmls_and_version(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            source_path = root / "source.mtz"
            output_path = root / "output.mtz"
            make_fixture(source_path)

            manifest = build_theme(source_path, output_path, expected_source_sha256=None)
            source = package_entries(source_path.read_bytes())
            output = package_entries(output_path.read_bytes())

            self.assertEqual(set(source), set(output))
            self.assertEqual(source["icons"], output["icons"])
            self.assertEqual(source["preview/preview_icons_0.jpg"], output["preview/preview_icons_0.jpg"])
            self.assertEqual(
                ET.fromstring(output["description.xml"]).findtext("version"),
                TARGET_VERSION,
            )

            src_component = package_entries(source[COMPONENT_NAME])
            out_component = package_entries(output[COMPONENT_NAME])
            changed = [name for name in src_component if src_component[name] != out_component[name]]
            self.assertEqual(sorted(changed), sorted(THEME_VALUE_PATHS))
            self.assertEqual(set(src_component), EXPECTED_COMPONENT_ENTRIES)

            for name in set(src_component) - set(THEME_VALUE_PATHS):
                self.assertEqual(src_component[name], out_component[name], name)
            for path in THEME_VALUE_PATHS:
                self.assertEqual(
                    hashlib.sha256(out_component[path]).hexdigest(),
                    hashlib.sha256(patch_theme_values(src_component[path])).hexdigest(),
                )

            self.assertEqual(manifest["changed_outer_entries"], ["com.android.systemui", "description.xml"])
            self.assertEqual(manifest["changed_systemui_entries"], sorted(THEME_VALUE_PATHS))
            self.assertTrue(manifest["unchanged"]["navigation_pngs_byte_identical"])

    def test_source_hash_guard_rejects_another_theme(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            source_path = root / "source.mtz"
            output_path = root / "output.mtz"
            make_fixture(source_path)
            with self.assertRaises(ValueError):
                build_theme(source_path, output_path, expected_source_sha256="0" * 64)

    def test_validator_rejects_extra_or_missing_component_files(self):
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            source_path = root / "source.mtz"
            output_path = root / "output.mtz"
            make_fixture(source_path)
            source = package_entries(source_path.read_bytes())

            component_buffer = io.BytesIO()
            with zipfile.ZipFile(io.BytesIO(source[COMPONENT_NAME])) as original:
                with zipfile.ZipFile(component_buffer, "w") as component:
                    for item in original.infolist():
                        component.writestr(item, original.read(item.filename))
                    component.writestr("theme_values_extra.xml", b"<bad/>")

            with zipfile.ZipFile(output_path, "w") as mtz:
                mtz.writestr("description.xml", source["description.xml"])
                mtz.writestr("icons", source["icons"])
                mtz.writestr(COMPONENT_NAME, component_buffer.getvalue())
                mtz.writestr("preview/preview_icons_0.jpg", source["preview/preview_icons_0.jpg"])

            with self.assertRaises(ValueError):
                validate_package(source_path.read_bytes(), output_path.read_bytes())


if __name__ == "__main__":
    unittest.main()
