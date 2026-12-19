package rg;

import android.net.Uri;

/* JADX INFO: loaded from: classes2.dex */
public abstract class y extends w {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Uri f21759a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Uri f21760b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Uri f21761c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Uri f21762d;

    static {
        Uri uri = a0.f21678a;
        f21759a = Uri.withAppendedPath(uri, "musicartists");
        f21760b = Uri.withAppendedPath(uri, "musicartists_all_conditions");
        f21761c = Uri.withAppendedPath(uri, "musicartists_time_range");
        f21762d = Uri.withAppendedPath(uri, "musicartists_tpo_context");
    }
}
