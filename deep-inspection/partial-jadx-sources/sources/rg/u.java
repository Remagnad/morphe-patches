package rg;

import android.net.Uri;
import android.provider.BaseColumns;

/* JADX INFO: loaded from: classes2.dex */
public abstract class u implements BaseColumns {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Uri f21749a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Uri f21750b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Uri f21751c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Uri f21752d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Uri f21753e;

    static {
        Uri uri = v.f21754a;
        f21749a = Uri.withAppendedPath(uri, "device");
        f21750b = Uri.withAppendedPath(uri, "device_by_type");
        f21751c = Uri.withAppendedPath(uri, "device_all_conditions");
        f21752d = Uri.withAppendedPath(uri, "device_time_range");
        f21753e = Uri.withAppendedPath(uri, "device_tpo_context");
    }
}
