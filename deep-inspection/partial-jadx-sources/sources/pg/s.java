package pg;

import android.net.Uri;
import android.provider.BaseColumns;

/* JADX INFO: loaded from: classes2.dex */
public abstract class s implements BaseColumns {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Uri f20373a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Uri f20374b;

    static {
        Uri uri = t.f20375a;
        f20373a = Uri.withAppendedPath(uri, "tpo_context_event");
        f20374b = Uri.withAppendedPath(uri, "tpo_context_event/snapshot");
    }
}
