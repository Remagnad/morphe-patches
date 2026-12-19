package x4;

import androidx.lifecycle.ViewModelProvider;
import dagger.hilt.android.internal.lifecycle.DefaultViewModelFactories;
import dagger.hilt.android.internal.managers.ActivityComponentManager;
import dagger.hilt.internal.GeneratedComponentManager;
import dagger.hilt.internal.GeneratedComponentManagerHolder;
import f.r;

/* JADX INFO: loaded from: classes.dex */
public abstract class a extends androidx.activity.i implements GeneratedComponentManagerHolder {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile ActivityComponentManager f25145e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f25146h = new Object();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f25147i = false;

    public a() {
        addOnContextAvailableListener(new r(this, 7));
    }

    @Override // dagger.hilt.internal.GeneratedComponentManagerHolder
    public final GeneratedComponentManager componentManager() {
        if (this.f25145e == null) {
            synchronized (this.f25146h) {
                if (this.f25145e == null) {
                    this.f25145e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f25145e;
    }

    @Override // dagger.hilt.internal.GeneratedComponentManager
    public final Object generatedComponent() {
        if (this.f25145e == null) {
            synchronized (this.f25146h) {
                if (this.f25145e == null) {
                    this.f25145e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f25145e.generatedComponent();
    }

    @Override // androidx.activity.i, androidx.lifecycle.HasDefaultViewModelProviderFactory
    public final ViewModelProvider.Factory getDefaultViewModelProviderFactory() {
        return DefaultViewModelFactories.getActivityFactory(this, super.getDefaultViewModelProviderFactory());
    }
}
