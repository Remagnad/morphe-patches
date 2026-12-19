package rg;

import android.net.Uri;
import android.provider.BaseColumns;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b0 implements BaseColumns {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Uri f21681a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Uri f21682b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Uri f21683c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Uri f21684d;

    static {
        Uri uri = c0.f21686a;
        f21681a = Uri.withAppendedPath(uri, "places");
        f21682b = Uri.withAppendedPath(uri, "places_all_conditions");
        f21683c = Uri.withAppendedPath(uri, "places_time_range");
        f21684d = Uri.withAppendedPath(uri, "places_time_range_with_weektype");
    }
}
