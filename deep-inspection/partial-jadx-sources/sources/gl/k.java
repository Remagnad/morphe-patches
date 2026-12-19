package gl;

import dagger.hilt.android.ActivityRetainedLifecycle;
import dagger.hilt.android.internal.builders.ActivityComponentBuilder;
import dagger.internal.DoubleCheck;
import javax.inject.Provider;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends k0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final t f12291a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final k f12292b = this;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Provider f12293c;

    public k(t tVar) {
        this.f12291a = tVar;
        int i6 = 0;
        this.f12293c = DoubleCheck.provider(new j(tVar, this, i6, i6));
    }

    @Override // dagger.hilt.android.internal.managers.ActivityComponentManager.ActivityComponentBuilderEntryPoint
    public final ActivityComponentBuilder activityComponentBuilder() {
        return new fe.g(this.f12291a, this.f12292b, 0);
    }

    @Override // dagger.hilt.android.internal.managers.ActivityRetainedComponentManager.ActivityRetainedLifecycleEntryPoint
    public final ActivityRetainedLifecycle getActivityRetainedLifecycle() {
        return (ActivityRetainedLifecycle) this.f12293c.get();
    }
}
