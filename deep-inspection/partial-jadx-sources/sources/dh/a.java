package dh;

import android.content.Context;
import android.content.SharedPreferences;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: classes2.dex */
public final class a {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static a f8867c;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final SharedPreferences f8868a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ConcurrentHashMap f8869b = new ConcurrentHashMap();

    public a(Context context) {
        this.f8868a = null;
        this.f8868a = context.getSharedPreferences("BackupMeta", 0);
    }

    public static synchronized a a(Context context) {
        if (f8867c == null) {
            f8867c = new a(context);
        }
        return f8867c;
    }

    public final void b(String str, boolean z2) {
        this.f8869b.put(str, Boolean.valueOf(z2));
    }
}
