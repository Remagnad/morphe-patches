package ba;

import androidx.lifecycle.ViewModelProvider;
import dagger.hilt.android.internal.lifecycle.DefaultViewModelFactories;
import dagger.hilt.android.internal.managers.ActivityComponentManager;
import dagger.hilt.internal.GeneratedComponentManager;
import dagger.hilt.internal.GeneratedComponentManagerHolder;
import f.r;

/* JADX INFO: loaded from: classes.dex */
public abstract class a extends androidx.appcompat.app.a implements GeneratedComponentManagerHolder {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile ActivityComponentManager f3646e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f3647h = new Object();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f3648i = false;

    public a() {
        addOnContextAvailableListener(new r(this, 12));
    }

    @Override // dagger.hilt.internal.GeneratedComponentManagerHolder
    public final GeneratedComponentManager componentManager() {
        if (this.f3646e == null) {
            synchronized (this.f3647h) {
                if (this.f3646e == null) {
                    this.f3646e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f3646e;
    }

    @Override // dagger.hilt.internal.GeneratedComponentManager
    public final Object generatedComponent() {
        if (this.f3646e == null) {
            synchronized (this.f3647h) {
                if (this.f3646e == null) {
                    this.f3646e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f3646e.generatedComponent();
    }

    @Override // androidx.activity.i, androidx.lifecycle.HasDefaultViewModelProviderFactory
    public final ViewModelProvider.Factory getDefaultViewModelProviderFactory() {
        return DefaultViewModelFactories.getActivityFactory(this, super.getDefaultViewModelProviderFactory());
    }
}
