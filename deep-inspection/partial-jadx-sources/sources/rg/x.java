package rg;

import android.net.Uri;

/* JADX INFO: loaded from: classes2.dex */
public abstract class x extends w {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Uri f21755a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Uri f21756b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Uri f21757c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Uri f21758d;

    static {
        Uri uri = a0.f21678a;
        f21755a = Uri.withAppendedPath(uri, "musics");
        f21756b = Uri.withAppendedPath(uri, "musics_all_conditions");
        f21757c = Uri.withAppendedPath(uri, "musics_time_range");
        f21758d = Uri.withAppendedPath(uri, "musics_tpo_context");
    }
}
