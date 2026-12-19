package r9;

import androidx.lifecycle.ViewModelProvider;
import dagger.hilt.android.internal.lifecycle.DefaultViewModelFactories;
import dagger.hilt.android.internal.managers.ActivityComponentManager;
import dagger.hilt.internal.GeneratedComponentManager;
import dagger.hilt.internal.GeneratedComponentManagerHolder;
import f.r;

/* JADX INFO: loaded from: classes.dex */
public abstract class d extends androidx.appcompat.app.a implements GeneratedComponentManagerHolder {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile ActivityComponentManager f21392e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f21393h = new Object();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f21394i = false;

    public d() {
        addOnContextAvailableListener(new r(this, 10));
    }

    @Override // dagger.hilt.internal.GeneratedComponentManagerHolder
    public final GeneratedComponentManager componentManager() {
        if (this.f21392e == null) {
            synchronized (this.f21393h) {
                if (this.f21392e == null) {
                    this.f21392e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f21392e;
    }

    @Override // dagger.hilt.internal.GeneratedComponentManager
    public final Object generatedComponent() {
        if (this.f21392e == null) {
            synchronized (this.f21393h) {
                if (this.f21392e == null) {
                    this.f21392e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f21392e.generatedComponent();
    }

    @Override // androidx.activity.i, androidx.lifecycle.HasDefaultViewModelProviderFactory
    public final ViewModelProvider.Factory getDefaultViewModelProviderFactory() {
        return DefaultViewModelFactories.getActivityFactory(this, super.getDefaultViewModelProviderFactory());
    }
}
