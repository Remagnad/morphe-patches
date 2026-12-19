package androidx.fragment.app;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class q extends g0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ g0 f2187e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ DialogFragment f2188h;

    public q(DialogFragment dialogFragment, g0 g0Var) {
        this.f2188h = dialogFragment;
        this.f2187e = g0Var;
    }

    @Override // androidx.fragment.app.g0
    public final View b(int i6) {
        g0 g0Var = this.f2187e;
        return g0Var.c() ? g0Var.b(i6) : this.f2188h.onFindViewById(i6);
    }

    @Override // androidx.fragment.app.g0
    public final boolean c() {
        return this.f2187e.c() || this.f2188h.onHasView();
    }
}
