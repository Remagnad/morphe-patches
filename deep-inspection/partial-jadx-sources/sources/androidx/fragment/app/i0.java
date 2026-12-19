package androidx.fragment.app;

import android.app.Activity;
import android.content.Context;
import android.os.Handler;

/* JADX INFO: loaded from: classes.dex */
public abstract class i0 extends g0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Activity f2124e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Context f2125h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Handler f2126i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final y0 f2127j;

    public i0(d0 d0Var) {
        Handler handler = new Handler();
        this.f2127j = new y0();
        this.f2124e = d0Var;
        if (d0Var == null) {
            throw new NullPointerException("context == null");
        }
        this.f2125h = d0Var;
        this.f2126i = handler;
    }
}
