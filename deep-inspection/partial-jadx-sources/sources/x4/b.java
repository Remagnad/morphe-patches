package x4;

import androidx.lifecycle.ViewModelProvider;
import dagger.hilt.android.internal.lifecycle.DefaultViewModelFactories;
import dagger.hilt.android.internal.managers.ActivityComponentManager;
import dagger.hilt.internal.GeneratedComponentManager;
import dagger.hilt.internal.GeneratedComponentManagerHolder;
import f.r;

/* JADX INFO: loaded from: classes.dex */
public abstract class b extends androidx.appcompat.app.a implements GeneratedComponentManagerHolder {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile ActivityComponentManager f25148e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f25149h = new Object();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f25150i = false;

    public b() {
        addOnContextAvailableListener(new r(this, 8));
    }

    @Override // dagger.hilt.internal.GeneratedComponentManagerHolder
    public final GeneratedComponentManager componentManager() {
        if (this.f25148e == null) {
            synchronized (this.f25149h) {
                if (this.f25148e == null) {
                    this.f25148e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f25148e;
    }

    @Override // dagger.hilt.internal.GeneratedComponentManager
    public final Object generatedComponent() {
        if (this.f25148e == null) {
            synchronized (this.f25149h) {
                if (this.f25148e == null) {
                    this.f25148e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f25148e.generatedComponent();
    }

    @Override // androidx.activity.i, androidx.lifecycle.HasDefaultViewModelProviderFactory
    public final ViewModelProvider.Factory getDefaultViewModelProviderFactory() {
        return DefaultViewModelFactories.getActivityFactory(this, super.getDefaultViewModelProviderFactory());
    }
}
