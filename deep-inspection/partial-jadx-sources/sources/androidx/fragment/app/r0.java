package androidx.fragment.app;

/* JADX INFO: loaded from: classes.dex */
public final class r0 implements c1 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Fragment f2193e;

    public r0(Fragment fragment) {
        this.f2193e = fragment;
    }

    @Override // androidx.fragment.app.c1
    public final void a(Fragment fragment) {
        this.f2193e.onAttachFragment(fragment);
    }
}
