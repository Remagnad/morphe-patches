package ie;

import android.view.View;

/* JADX INFO: loaded from: classes2.dex */
public final class q0 implements oe.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ qe.m f14437a;

    public q0(qe.m mVar) {
        this.f14437a = mVar;
    }

    @Override // oe.a
    public final int a(View view, View view2) {
        return 0;
    }

    @Override // oe.a
    public final float b(View view, View view2) {
        return 0.0f;
    }

    @Override // oe.a
    public final boolean c() {
        return true;
    }

    @Override // oe.a
    public final boolean d(int i6, int i10) {
        return false;
    }

    @Override // oe.a
    public final void e(View view, float f10) {
        view.setAlpha(1 - Math.min(Math.abs(((qe.p) this.f14437a).f20919m.x / view.getWidth()), 1.0f));
    }

    @Override // oe.a
    public final boolean f() {
        return false;
    }
}
