package ti;

import android.net.Uri;
import android.provider.BaseColumns;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c0 implements BaseColumns {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Uri f23092a;

    static {
        Uri uri = Uri.parse("content://com.samsung.android.app.appsedge.data.AppsEdgeDataProvider/position");
        gi.k.l(uri, "parse(\"content://$DATABASE_AUTHORITY/$TABLE\")");
        f23092a = uri;
    }
}
