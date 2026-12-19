package qb;

import android.support.v4.media.e;
import com.sec.android.app.launcher.R;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final HashMap f20841a;

    static {
        HashMap map = new HashMap(5);
        f20841a = map;
        e.v(R.layout.drop_target_bar, map, "layout/drop_target_bar_0", R.layout.homescreen, "layout/homescreen_0", R.layout.page_edit_panel, "layout/page_edit_panel_0", R.layout.screen_grid_button, "layout/screen_grid_button_0");
        map.put("layout/screen_grid_panel_0", Integer.valueOf(R.layout.screen_grid_panel));
    }
}
