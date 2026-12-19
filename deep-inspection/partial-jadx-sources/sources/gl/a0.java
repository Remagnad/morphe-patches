package gl;

import androidx.lifecycle.ViewModelProvider;
import dagger.hilt.android.internal.lifecycle.DefaultViewModelFactories;
import dagger.hilt.android.internal.managers.ActivityComponentManager;
import dagger.hilt.internal.GeneratedComponentManager;
import dagger.hilt.internal.GeneratedComponentManagerHolder;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a0 extends androidx.appcompat.app.a implements GeneratedComponentManagerHolder {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile ActivityComponentManager f12256e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f12257h = new Object();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f12258i = false;

    public a0() {
        addOnContextAvailableListener(new f.r(this, 18));
    }

    @Override // dagger.hilt.internal.GeneratedComponentManagerHolder
    public final GeneratedComponentManager componentManager() {
        if (this.f12256e == null) {
            synchronized (this.f12257h) {
                if (this.f12256e == null) {
                    this.f12256e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f12256e;
    }

    @Override // dagger.hilt.internal.GeneratedComponentManager
    public final Object generatedComponent() {
        if (this.f12256e == null) {
            synchronized (this.f12257h) {
                if (this.f12256e == null) {
                    this.f12256e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f12256e.generatedComponent();
    }

    @Override // androidx.activity.i, androidx.lifecycle.HasDefaultViewModelProviderFactory
    public final ViewModelProvider.Factory getDefaultViewModelProviderFactory() {
        return DefaultViewModelFactories.getActivityFactory(this, super.getDefaultViewModelProviderFactory());
    }
}
