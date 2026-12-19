package bi;

import androidx.lifecycle.ViewModelProvider;
import dagger.hilt.android.internal.lifecycle.DefaultViewModelFactories;
import dagger.hilt.android.internal.managers.ActivityComponentManager;
import dagger.hilt.internal.GeneratedComponentManager;
import dagger.hilt.internal.GeneratedComponentManagerHolder;

/* JADX INFO: loaded from: classes2.dex */
public abstract class t extends androidx.activity.i implements GeneratedComponentManagerHolder {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile ActivityComponentManager f3849e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f3850h = new Object();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f3851i = false;

    public t() {
        addOnContextAvailableListener(new f.r(this, 15));
    }

    @Override // dagger.hilt.internal.GeneratedComponentManagerHolder
    public final GeneratedComponentManager componentManager() {
        if (this.f3849e == null) {
            synchronized (this.f3850h) {
                if (this.f3849e == null) {
                    this.f3849e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f3849e;
    }

    @Override // dagger.hilt.internal.GeneratedComponentManager
    public final Object generatedComponent() {
        if (this.f3849e == null) {
            synchronized (this.f3850h) {
                if (this.f3849e == null) {
                    this.f3849e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f3849e.generatedComponent();
    }

    @Override // androidx.activity.i, androidx.lifecycle.HasDefaultViewModelProviderFactory
    public final ViewModelProvider.Factory getDefaultViewModelProviderFactory() {
        return DefaultViewModelFactories.getActivityFactory(this, super.getDefaultViewModelProviderFactory());
    }
}
