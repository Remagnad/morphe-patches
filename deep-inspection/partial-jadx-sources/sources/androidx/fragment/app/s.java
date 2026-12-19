package androidx.fragment.app;

import androidx.lifecycle.SavedStateHandleSupport;

/* JADX INFO: loaded from: classes.dex */
public final class s extends z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ Fragment f2199a;

    public s(Fragment fragment) {
        this.f2199a = fragment;
    }

    @Override // androidx.fragment.app.z
    public final void a() {
        Fragment fragment = this.f2199a;
        fragment.mSavedStateRegistryController.a();
        SavedStateHandleSupport.enableSavedStateHandles(fragment);
    }
}
