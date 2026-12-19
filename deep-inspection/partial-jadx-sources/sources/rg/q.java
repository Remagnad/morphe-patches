package rg;

import android.net.Uri;
import android.provider.BaseColumns;

/* JADX INFO: loaded from: classes2.dex */
public abstract class q implements BaseColumns {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Uri f21730a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Uri f21731b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Uri f21732c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Uri f21733d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Uri f21734e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final Uri f21735f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final Uri f21736g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final Uri f21737h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Uri f21738i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final Uri f21739j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final Uri f21740k;

    static {
        Uri uri = r.f21741a;
        f21730a = Uri.withAppendedPath(uri, "apps");
        f21731b = Uri.withAppendedPath(uri, "app_by_package_name");
        f21732c = Uri.withAppendedPath(uri, "apps_all_conditions");
        f21733d = Uri.withAppendedPath(uri, "apps_time_range");
        f21734e = Uri.withAppendedPath(uri, "apps_tpo_context");
        f21735f = Uri.withAppendedPath(uri, "app_by_recommendation");
        f21736g = Uri.withAppendedPath(uri, "app_group");
        f21737h = Uri.withAppendedPath(uri, "app_group_by_package_name");
        f21738i = Uri.withAppendedPath(uri, "app_by_rank_gap");
        f21739j = Uri.withAppendedPath(uri, "app_by_recommendation_for_music");
        f21740k = Uri.withAppendedPath(uri, "app_by_country");
    }
}
