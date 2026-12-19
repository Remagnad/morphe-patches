package zc;

import android.support.v4.media.e;
import com.sec.android.app.launcher.R;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final HashMap f26349a;

    static {
        HashMap map = new HashMap(6);
        f26349a = map;
        e.v(R.layout.stacked_widget_auto_rotation_container, map, "layout/stacked_widget_auto_rotation_container_0", R.layout.stacked_widget_container, "layout/stacked_widget_container_0", R.layout.stacked_widget_edit_container, "layout/stacked_widget_edit_container_0", R.layout.stacked_widget_edit_plus_page, "layout/stacked_widget_edit_plus_page_0");
        map.put("layout/stacked_widget_item_0", Integer.valueOf(R.layout.stacked_widget_item));
        map.put("layout/stacked_widget_switch_0", Integer.valueOf(R.layout.stacked_widget_switch));
    }
}
