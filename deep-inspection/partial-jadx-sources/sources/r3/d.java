package r3;

import android.view.ViewGroup;

/* JADX INFO: loaded from: classes.dex */
public final class d extends s {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f21108e = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ViewGroup f21109h;

    public d(ViewGroup viewGroup) {
        this.f21109h = viewGroup;
    }

    @Override // r3.s, r3.q
    public final void a() {
        this.f21109h.suppressLayout(false);
    }

    @Override // r3.s, r3.q
    public final void b() {
        this.f21109h.suppressLayout(false);
        this.f21108e = true;
    }

    @Override // r3.q
    public final void c(r rVar) {
        if (!this.f21108e) {
            this.f21109h.suppressLayout(false);
        }
        rVar.w(this);
    }

    @Override // r3.s, r3.q
    public final void d() {
        this.f21109h.suppressLayout(true);
    }
}
