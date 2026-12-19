package ae;

import android.support.v4.media.e;
import com.sec.android.app.launcher.R;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final HashMap f407a;

    static {
        HashMap map = new HashMap(10);
        f407a = map;
        e.v(R.layout.clear_all_layout, map, "layout/clear_all_layout_0", R.layout.digital_well_being_layout, "layout/digital_well_being_layout_0", R.layout.empty_message_layout, "layout/empty_message_layout_0", R.layout.slim_list_task_layout, "layout/slim_list_task_layout_0");
        e.v(R.layout.task_layout, map, "layout/task_layout_0", R.layout.task_list_pot_view, "layout/task_list_pot_view_0", R.layout.task_lock_layout, "layout/task_lock_layout_0", R.layout.task_menu_item_layout, "layout/task_menu_item_layout_0");
        map.put("layout/task_menu_layout_0", Integer.valueOf(R.layout.task_menu_layout));
        map.put("layout/vertical_list_task_layout_0", Integer.valueOf(R.layout.vertical_list_task_layout));
    }
}
