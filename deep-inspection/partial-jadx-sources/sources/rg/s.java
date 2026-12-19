package rg;

import android.net.Uri;
import android.provider.BaseColumns;

/* JADX INFO: loaded from: classes2.dex */
public abstract class s implements BaseColumns {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Uri f21742a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Uri f21743b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Uri f21744c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Uri f21745d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Uri f21746e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final Uri f21747f;

    static {
        Uri uri = t.f21748a;
        f21742a = Uri.withAppendedPath(uri, "contacts");
        f21743b = Uri.withAppendedPath(uri, "contacts_by_contacts_id");
        f21744c = Uri.withAppendedPath(uri, "contacts_all_conditions");
        f21745d = Uri.withAppendedPath(uri, "contacts_time_range");
        f21746e = Uri.withAppendedPath(uri, "contacts_tpo_context");
        f21747f = Uri.withAppendedPath(uri, "contacts_by_recommendation");
    }
}
