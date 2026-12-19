package androidx.fragment.app;

import android.graphics.Rect;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class h implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ q1 f2108e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ View f2109h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Rect f2110i;

    public h(q1 q1Var, View view, Rect rect) {
        this.f2108e = q1Var;
        this.f2109h = view;
        this.f2110i = rect;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.f2108e.getClass();
        q1.g(this.f2110i, this.f2109h);
    }
}
