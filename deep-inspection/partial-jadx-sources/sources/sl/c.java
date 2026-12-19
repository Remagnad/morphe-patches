package sl;

import androidx.activity.i;
import androidx.lifecycle.ViewModelProvider;
import dagger.hilt.android.internal.lifecycle.DefaultViewModelFactories;
import dagger.hilt.android.internal.managers.ActivityComponentManager;
import dagger.hilt.internal.GeneratedComponentManager;
import dagger.hilt.internal.GeneratedComponentManagerHolder;
import f.r;

/* JADX INFO: loaded from: classes2.dex */
public abstract class c extends i implements GeneratedComponentManagerHolder {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile ActivityComponentManager f22630e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f22631h = new Object();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f22632i = false;

    public c() {
        addOnContextAvailableListener(new r(this, 21));
    }

    @Override // dagger.hilt.internal.GeneratedComponentManagerHolder
    public final GeneratedComponentManager componentManager() {
        if (this.f22630e == null) {
            synchronized (this.f22631h) {
                if (this.f22630e == null) {
                    this.f22630e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f22630e;
    }

    @Override // dagger.hilt.internal.GeneratedComponentManager
    public final Object generatedComponent() {
        if (this.f22630e == null) {
            synchronized (this.f22631h) {
                if (this.f22630e == null) {
                    this.f22630e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f22630e.generatedComponent();
    }

    @Override // androidx.activity.i, androidx.lifecycle.HasDefaultViewModelProviderFactory
    public final ViewModelProvider.Factory getDefaultViewModelProviderFactory() {
        return DefaultViewModelFactories.getActivityFactory(this, super.getDefaultViewModelProviderFactory());
    }
}
