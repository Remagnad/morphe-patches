package og;

import android.net.Uri;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Uri f19407a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Uri f19408b;

    static {
        Uri uri = Uri.parse("content://com.samsung.android.rubin.state");
        f19407a = uri;
        f19408b = Uri.withAppendedPath(uri, "enabled");
    }
}
