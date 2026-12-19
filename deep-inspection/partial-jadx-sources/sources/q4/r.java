package q4;

import androidx.lifecycle.ViewModelProvider;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import dagger.hilt.android.internal.lifecycle.DefaultViewModelFactories;
import dagger.hilt.android.internal.managers.ActivityComponentManager;
import dagger.hilt.internal.GeneratedComponentManager;
import dagger.hilt.internal.GeneratedComponentManagerHolder;
import dagger.hilt.internal.UnsafeCasts;

/* JADX INFO: loaded from: classes.dex */
public abstract class r extends androidx.appcompat.app.a implements GeneratedComponentManagerHolder {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile ActivityComponentManager f20577e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f20578h = new Object();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f20579i = false;

    public r() {
        addOnContextAvailableListener(new f.r(this, 1));
    }

    @Override // dagger.hilt.internal.GeneratedComponentManagerHolder
    public final GeneratedComponentManager componentManager() {
        if (this.f20577e == null) {
            synchronized (this.f20578h) {
                if (this.f20577e == null) {
                    this.f20577e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f20577e;
    }

    @Override // dagger.hilt.internal.GeneratedComponentManager
    public final Object generatedComponent() {
        if (this.f20577e == null) {
            synchronized (this.f20578h) {
                if (this.f20577e == null) {
                    this.f20577e = new ActivityComponentManager(this);
                }
            }
        }
        return this.f20577e.generatedComponent();
    }

    @Override // androidx.activity.i, androidx.lifecycle.HasDefaultViewModelProviderFactory
    public final ViewModelProvider.Factory getDefaultViewModelProviderFactory() {
        return DefaultViewModelFactories.getActivityFactory(this, super.getDefaultViewModelProviderFactory());
    }

    public void h() {
        if (this.f20579i) {
            return;
        }
        this.f20579i = true;
        j jVar = (j) generatedComponent();
        i iVar = (i) UnsafeCasts.unsafeCast(this);
        gl.t tVar = ((gl.i) jVar).f12284a;
        iVar.commonSettingsDataSource = (CommonSettingsDataSource) tVar.f12542x.get();
        iVar.globalSettingsDataSource = (GlobalSettingsDataSource) tVar.f12522r.get();
        iVar.generatedComponentManager = (HoneyGeneratedComponentManager) tVar.f12537v.get();
    }
}
