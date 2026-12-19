package cf;

import android.support.v4.media.e;
import com.sec.android.app.launcher.R;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final HashMap f4601a;

    static {
        HashMap map = new HashMap(18);
        f4601a = map;
        e.v(R.layout.add_btn_container, map, "layout/add_btn_container_0", R.layout.add_widget_header, "layout/add_widget_header_0", R.layout.add_widget_scroll_expand, "layout/add_widget_scroll_expand_0", R.layout.add_widget_view, "layout/add_widget_view_0");
        e.v(R.layout.list_expand, map, "layout/list_expand_0", R.layout.list_expand_cell, "layout/list_expand_cell_0", R.layout.list_expand_cell_container, "layout/list_expand_cell_container_0", R.layout.list_expand_container, "layout/list_expand_container_0");
        e.v(R.layout.list_header_container, map, "layout/list_header_container_0", R.layout.list_header_count, "layout/list_header_count_0", R.layout.list_header_icon, "layout/list_header_icon_0", R.layout.list_header_label, "layout/list_header_label_0");
        e.v(R.layout.list_header_toggle, map, "layout/list_header_toggle_0", R.layout.selected_header_view, "layout/selected_header_view_0", R.layout.side_bar_scroll_expand, "layout/side_bar_scroll_expand_0", R.layout.widget_list_view, "layout/widget_list_view_0");
        map.put("layout/widget_list_view_tablet_0", Integer.valueOf(R.layout.widget_list_view_tablet));
        map.put("layout/widget_search_bar_0", Integer.valueOf(R.layout.widget_search_bar));
    }
}
