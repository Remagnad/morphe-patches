package p000if;

import android.support.v4.media.e;
import com.sec.android.app.launcher.R;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final HashMap f14536a;

    static {
        HashMap map = new HashMap(7);
        f14536a = map;
        e.v(R.layout.delete_page_layout, map, "layout/delete_page_layout_0", R.layout.minus_one_edit_page, "layout/minus_one_edit_page_0", R.layout.minus_one_edit_page_content, "layout/minus_one_edit_page_content_0", R.layout.minus_one_switch, "layout/minus_one_switch_0");
        map.put("layout/plus_celllayout_0", Integer.valueOf(R.layout.plus_celllayout));
        map.put("layout/workspace_celllayout_0", Integer.valueOf(R.layout.workspace_celllayout));
        map.put("layout/workspace_pot_view_0", Integer.valueOf(R.layout.workspace_pot_view));
    }
}
