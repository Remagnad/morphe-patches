package pg;

import android.net.Uri;
import android.provider.BaseColumns;

/* JADX INFO: loaded from: classes2.dex */
public abstract class n implements BaseColumns {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Uri f20368a;

    static {
        Uri uri = o.f20369a;
        f20368a = Uri.withAppendedPath(uri, "specific_refreshing_event");
        Uri.withAppendedPath(uri, "specific_refreshing_event_by_category");
    }
}
