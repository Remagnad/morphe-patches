package rg;

import android.net.Uri;
import android.provider.BaseColumns;

/* JADX INFO: loaded from: classes2.dex */
public abstract class d0 implements BaseColumns {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Uri f21688a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Uri f21689b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Uri f21690c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Uri f21691d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Uri f21692e;

    static {
        Uri uri = e0.f21694a;
        f21688a = Uri.withAppendedPath(uri, "settings");
        f21689b = Uri.withAppendedPath(uri, "settings_by_setting_id");
        f21690c = Uri.withAppendedPath(uri, "settings_all_conditions");
        f21691d = Uri.withAppendedPath(uri, "settings_time_range");
        f21692e = Uri.withAppendedPath(uri, "settings_tpo_context");
    }
}
