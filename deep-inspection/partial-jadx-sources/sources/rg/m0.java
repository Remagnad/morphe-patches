package rg;

import android.net.Uri;
import android.provider.BaseColumns;

/* JADX INFO: loaded from: classes2.dex */
public abstract class m0 implements BaseColumns {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Uri f21722a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Uri f21723b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Uri f21724c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Uri f21725d;

    static {
        Uri uriWithAppendedPath = Uri.withAppendedPath(n0.f21727a, "user_profile");
        f21722a = uriWithAppendedPath;
        f21723b = Uri.withAppendedPath(uriWithAppendedPath, "period");
        f21724c = Uri.withAppendedPath(uriWithAppendedPath, "category_glob");
        f21725d = Uri.withAppendedPath(uriWithAppendedPath, "period_category_glob");
    }
}
