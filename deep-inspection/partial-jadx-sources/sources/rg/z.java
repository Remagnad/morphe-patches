package rg;

import android.net.Uri;

/* JADX INFO: loaded from: classes2.dex */
public abstract class z extends w {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Uri f21763a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Uri f21764b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Uri f21765c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Uri f21766d;

    static {
        Uri uri = a0.f21678a;
        f21763a = Uri.withAppendedPath(uri, "musicgenres");
        f21764b = Uri.withAppendedPath(uri, "musicgenres_all_conditions");
        f21765c = Uri.withAppendedPath(uri, "musicgenres_time_range");
        f21766d = Uri.withAppendedPath(uri, "musicgenres_tpo_context");
    }
}
