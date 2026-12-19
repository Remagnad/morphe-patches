package za;

import android.support.v4.media.e;
import com.sec.android.app.launcher.R;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final HashMap f26265a;

    static {
        HashMap map = new HashMap(11);
        f26265a = map;
        e.v(R.layout.dialog_folder_container, map, "layout/dialog_folder_container_0", R.layout.drag_out_guide, "layout/drag_out_guide_0", R.layout.drag_out_guide_bottom, "layout/drag_out_guide_bottom_0", R.layout.folder_icon, "layout/folder_icon_0");
        e.v(R.layout.open_folder_cell_layout, map, "layout/open_folder_cell_layout_0", R.layout.open_folder_color_palette, "layout/open_folder_color_palette_0", R.layout.open_folder_preview, "layout/open_folder_preview_0", R.layout.open_folder_title, "layout/open_folder_title_0");
        map.put("layout/open_full_folder_container_0", Integer.valueOf(R.layout.open_full_folder_container));
        map.put("layout/open_popup_folder_container_0", Integer.valueOf(R.layout.open_popup_folder_container));
        map.put("layout/open_popup_folder_title_0", Integer.valueOf(R.layout.open_popup_folder_title));
    }
}
