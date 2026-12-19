package kk;

import androidx.activity.i;
import androidx.lifecycle.ViewModelProvider;
import dagger.hilt.android.internal.lifecycle.DefaultViewModelFactories;
import dagger.hilt.android.internal.managers.ActivityComponentManager;
import dagger.hilt.internal.GeneratedComponentManager;
import dagger.hilt.internal.GeneratedComponentManagerHolder;
import f.r;

/* JADX INFO: loaded from: classes2.dex */
public abstract class e extends i implements GeneratedComponentManagerHolder {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile ActivityComponentManager f16565e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f16566h = new Object();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f16567i = false;

    public e() {
        addOnContextAvailableListener(new r(this, 17));
    }

    @Override // dagger.hilt.internal.GeneratedComponentManagerHolder
    public final GeneratedComponentManager componentManager() {
        if (this.f16565e == null) {
            synchronized (this.f16566h) {
                if (this.f16565e == null) {
                    this.f16565e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f16565e;
    }

    @Override // dagger.hilt.internal.GeneratedComponentManager
    public final Object generatedComponent() {
        if (this.f16565e == null) {
            synchronized (this.f16566h) {
                if (this.f16565e == null) {
                    this.f16565e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f16565e.generatedComponent();
    }

    @Override // androidx.activity.i, androidx.lifecycle.HasDefaultViewModelProviderFactory
    public final ViewModelProvider.Factory getDefaultViewModelProviderFactory() {
        return DefaultViewModelFactories.getActivityFactory(this, super.getDefaultViewModelProviderFactory());
    }
}
