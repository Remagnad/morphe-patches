package bc;

import android.support.v4.media.e;
import com.sec.android.app.launcher.R;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final HashMap f3749a;

    static {
        HashMap map = new HashMap(7);
        f3749a = map;
        e.v(R.layout.hotseat_pot_view, map, "layout/hotseat_pot_view_0", R.layout.more_task_item, "layout/more_task_item_0", R.layout.more_task_pot_main, "layout/more_task_pot_main_0", R.layout.preview_window_item, "layout/preview_window_item_0");
        map.put("layout/preview_window_pot_main_0", Integer.valueOf(R.layout.preview_window_pot_main));
        map.put("layout/running_task_item_0", Integer.valueOf(R.layout.running_task_item));
        map.put("layout/running_task_pot_main_0", Integer.valueOf(R.layout.running_task_pot_main));
    }
}
