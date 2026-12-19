package qc;

import com.sec.android.app.launcher.R;
import java.util.HashMap;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final HashMap f20843a;

    static {
        HashMap map = new HashMap(9);
        f20843a = map;
        map.put("layout/fgs_button_layout_0", Integer.valueOf(R.layout.fgs_button_layout));
        map.put("layout/hand_off_layout_0", Integer.valueOf(R.layout.hand_off_layout));
        Integer numValueOf = Integer.valueOf(R.layout.more_option_layout);
        map.put("layout-land/more_option_layout_0", numValueOf);
        map.put("layout/more_option_layout_0", numValueOf);
        map.put("layout/more_option_layout_tablet_0", Integer.valueOf(R.layout.more_option_layout_tablet));
        map.put("layout/recentscreen_pot_view_0", Integer.valueOf(R.layout.recentscreen_pot_view));
        Integer numValueOf2 = Integer.valueOf(R.layout.search_layout);
        map.put("layout-land/search_layout_0", numValueOf2);
        map.put("layout/search_layout_0", numValueOf2);
        map.put("layout/search_layout_tablet_0", Integer.valueOf(R.layout.search_layout_tablet));
    }
}
