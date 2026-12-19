package rg;

import android.net.Uri;
import android.provider.BaseColumns;

/* JADX INFO: loaded from: classes2.dex */
public abstract class h0 implements BaseColumns {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Uri f21704a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Uri f21705b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Uri f21706c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Uri f21707d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Uri f21708e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final Uri f21709f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final Uri f21710g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final Uri f21711h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final Uri f21712i;

    static {
        Uri uri = i0.f21714a;
        f21704a = Uri.withAppendedPath(uri, "webs");
        f21705b = Uri.withAppendedPath(uri, "webs_all_conditions");
        f21706c = Uri.withAppendedPath(uri, "webs_time_range");
        f21707d = Uri.withAppendedPath(uri, "webs_tpo_context");
        f21708e = Uri.withAppendedPath(uri, "webs_most_visit");
        f21709f = Uri.withAppendedPath(uri, "domains");
        f21710g = Uri.withAppendedPath(uri, "domains_all_conditions");
        f21711h = Uri.withAppendedPath(uri, "domains_time_range");
        f21712i = Uri.withAppendedPath(uri, "domains_tpo_context");
    }
}
