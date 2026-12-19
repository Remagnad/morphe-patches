package rg;

import android.net.Uri;
import android.provider.BaseColumns;

/* JADX INFO: loaded from: classes2.dex */
public abstract class f0 implements BaseColumns {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Uri f21696a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Uri f21697b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Uri f21698c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Uri f21699d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Uri f21700e;

    static {
        Uri uri = g0.f21702a;
        f21696a = Uri.withAppendedPath(uri, "values");
        f21697b = Uri.withAppendedPath(uri, "values_by_values_id");
        f21698c = Uri.withAppendedPath(uri, "values_all_conditions");
        f21699d = Uri.withAppendedPath(uri, "values_time_range");
        f21700e = Uri.withAppendedPath(uri, "values_tpo_context");
    }
}
