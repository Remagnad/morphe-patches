package android.support.v4.media;

import android.content.ComponentName;
import android.content.Context;
import android.util.Log;
import f9.b2;

/* JADX INFO: loaded from: classes.dex */
public final class r {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final boolean f593b = Log.isLoggable("MediaBrowserCompat", 3);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final h f594a;

    public r(Context context, ComponentName componentName, b2 b2Var) {
        this.f594a = new h(context, componentName, b2Var);
    }

    public final boolean a() {
        return this.f594a.f568b.isConnected();
    }
}
