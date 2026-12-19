package ag;

import android.net.Uri;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Uri f437a;

    static {
        Uri uri = Uri.parse("content://com.samsung.android.app.deepsky.feedback/feedback");
        k.l(uri, "parse(\"content://$AUTHORITY/feedback\")");
        f437a = uri;
    }
}
