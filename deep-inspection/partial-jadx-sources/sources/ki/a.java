package ki;

import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.ui.common.util.TaskbarUtil;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final SettingsKey f16540a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final SettingsKey f16541b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final SettingsKey f16542c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final SettingsKey f16543d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final SettingsKey f16544e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final SettingsKey f16545f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final SettingsKey f16546g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final SettingsKey f16547h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final SettingsKey f16548i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final SettingsKey f16549j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final SettingsKey f16550k;

    static {
        SettingsKey.Type type = SettingsKey.Type.SYSTEM;
        SettingsKey.Data data = SettingsKey.Data.INT;
        f16540a = new SettingsKey(type, "active_edge_area", data, 1);
        SettingsKey.Type type2 = SettingsKey.Type.GLOBAL;
        f16541b = new SettingsKey(type2, "edge_panel_scaled_height", data, -1);
        f16542c = new SettingsKey(type2, "edge_panel_height", data, -1);
        f16543d = new SettingsKey(type2, "edge_panel_scaled_width", data, -1);
        f16544e = new SettingsKey(type2, "edge_panel_width", data, -1);
        f16545f = new SettingsKey(type, "show_label", data, 0);
        f16546g = new SettingsKey(type, "split_view_by_tapping", data, 0);
        f16547h = new SettingsKey(type, "show_recent_apps", data, 1);
        f16548i = new SettingsKey(type, "all_apps_mode", data, 0);
        f16549j = new SettingsKey(type2, "force_resizable_activities", data, 0);
        f16550k = new SettingsKey(SettingsKey.Type.SECURE, TaskbarUtil.SHOP_DEMO, data, 0);
    }
}
