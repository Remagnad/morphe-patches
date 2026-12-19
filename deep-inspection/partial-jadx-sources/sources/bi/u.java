package bi;

import androidx.lifecycle.ViewModelProvider;
import dagger.hilt.android.internal.lifecycle.DefaultViewModelFactories;
import dagger.hilt.android.internal.managers.ActivityComponentManager;
import dagger.hilt.internal.GeneratedComponentManager;
import dagger.hilt.internal.GeneratedComponentManagerHolder;

/* JADX INFO: loaded from: classes2.dex */
public abstract class u extends androidx.activity.i implements GeneratedComponentManagerHolder {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile ActivityComponentManager f3852e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f3853h = new Object();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f3854i = false;

    public u() {
        addOnContextAvailableListener(new f.r(this, 16));
    }

    @Override // dagger.hilt.internal.GeneratedComponentManagerHolder
    public final GeneratedComponentManager componentManager() {
        if (this.f3852e == null) {
            synchronized (this.f3853h) {
                if (this.f3852e == null) {
                    this.f3852e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f3852e;
    }

    @Override // dagger.hilt.internal.GeneratedComponentManager
    public final Object generatedComponent() {
        if (this.f3852e == null) {
            synchronized (this.f3853h) {
                if (this.f3852e == null) {
                    this.f3852e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f3852e.generatedComponent();
    }

    @Override // androidx.activity.i, androidx.lifecycle.HasDefaultViewModelProviderFactory
    public final ViewModelProvider.Factory getDefaultViewModelProviderFactory() {
        return DefaultViewModelFactories.getActivityFactory(this, super.getDefaultViewModelProviderFactory());
    }
}
