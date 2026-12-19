package androidx.dynamicanimation.animation;

import android.view.Choreographer;

/* JADX INFO: loaded from: classes.dex */
public final class c extends w0.h {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Choreographer f1906i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final b f1907j;

    public c(j4.c cVar) {
        super(1, cVar);
        this.f1906i = Choreographer.getInstance();
        this.f1907j = new b(0, this);
    }

    public final void n() {
        this.f1906i.postFrameCallback(this.f1907j);
    }
}
