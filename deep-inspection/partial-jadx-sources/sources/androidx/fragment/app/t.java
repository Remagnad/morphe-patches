package androidx.fragment.app;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class t extends g0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ Fragment f2201e;

    public t(Fragment fragment) {
        this.f2201e = fragment;
    }

    @Override // androidx.fragment.app.g0
    public final View b(int i6) {
        Fragment fragment = this.f2201e;
        View view = fragment.mView;
        if (view != null) {
            return view.findViewById(i6);
        }
        throw new IllegalStateException(android.support.v4.media.e.o("Fragment ", fragment, " does not have a view"));
    }

    @Override // androidx.fragment.app.g0
    public final boolean c() {
        return this.f2201e.mView != null;
    }
}
