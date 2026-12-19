package q4;

import androidx.lifecycle.ViewModelProvider;
import dagger.hilt.android.internal.lifecycle.DefaultViewModelFactories;
import dagger.hilt.android.internal.managers.ActivityComponentManager;
import dagger.hilt.internal.GeneratedComponentManager;
import dagger.hilt.internal.GeneratedComponentManagerHolder;

/* JADX INFO: loaded from: classes.dex */
public abstract class s extends dm.b implements GeneratedComponentManagerHolder {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public volatile ActivityComponentManager f20581j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final Object f20582k = new Object();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f20583l = false;

    public s() {
        addOnContextAvailableListener(new f.r(this, 2));
    }

    @Override // dagger.hilt.internal.GeneratedComponentManagerHolder
    public final GeneratedComponentManager componentManager() {
        if (this.f20581j == null) {
            synchronized (this.f20582k) {
                if (this.f20581j == null) {
                    this.f20581j = new ActivityComponentManager(this);
                }
            }
        }
        return this.f20581j;
    }

    @Override // dagger.hilt.internal.GeneratedComponentManager
    public final Object generatedComponent() {
        if (this.f20581j == null) {
            synchronized (this.f20582k) {
                if (this.f20581j == null) {
                    this.f20581j = new ActivityComponentManager(this);
                }
            }
        }
        return this.f20581j.generatedComponent();
    }

    @Override // androidx.activity.i, androidx.lifecycle.HasDefaultViewModelProviderFactory
    public final ViewModelProvider.Factory getDefaultViewModelProviderFactory() {
        return DefaultViewModelFactories.getActivityFactory(this, super.getDefaultViewModelProviderFactory());
    }
}
