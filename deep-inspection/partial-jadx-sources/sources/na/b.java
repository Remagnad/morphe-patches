package na;

import android.support.v4.media.e;
import com.sec.android.app.launcher.R;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final HashMap f18123a;

    static {
        HashMap map = new HashMap(13);
        f18123a = map;
        e.v(R.layout.app_search_wrapper, map, "layout/app_search_wrapper_0", R.layout.app_search_wrapper_land, "layout/app_search_wrapper_land_0", R.layout.appscreen, "layout/appscreen_0", R.layout.appscreen_grid_panel, "layout/appscreen_grid_panel_0");
        e.v(R.layout.clean_up_button, map, "layout/clean_up_button_0", R.layout.drag_guide_bottom_panel, "layout/drag_guide_bottom_panel_0", R.layout.drag_guide_top_panel, "layout/drag_guide_top_panel_0", R.layout.grid_button, "layout/grid_button_0");
        e.v(R.layout.more_icon_button, map, "layout/more_icon_button_0", R.layout.more_icon_button_land, "layout/more_icon_button_land_0", R.layout.search_bar, "layout/search_bar_0", R.layout.search_icon_button_land, "layout/search_icon_button_land_0");
        map.put("layout/sort_popup_0", Integer.valueOf(R.layout.sort_popup));
    }
}
