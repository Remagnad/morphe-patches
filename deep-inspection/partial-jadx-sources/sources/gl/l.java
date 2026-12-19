package gl;

import dagger.hilt.android.internal.builders.ViewWithFragmentComponentBuilder;
import dagger.hilt.android.internal.lifecycle.DefaultViewModelFactories;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends l0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final t f12294a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final k f12295b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final i f12296c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final l f12297d = this;

    public l(t tVar, k kVar, i iVar) {
        this.f12294a = tVar;
        this.f12295b = kVar;
        this.f12296c = iVar;
    }

    @Override // dagger.hilt.android.internal.lifecycle.DefaultViewModelFactories.FragmentEntryPoint
    public final DefaultViewModelFactories.InternalFactoryFactory getHiltInternalFactoryFactory() {
        return this.f12296c.getHiltInternalFactoryFactory();
    }

    @Override // dagger.hilt.android.internal.managers.ViewComponentManager.ViewWithFragmentComponentBuilderEntryPoint
    public final ViewWithFragmentComponentBuilder viewWithFragmentComponentBuilder() {
        return new w8.h(this.f12294a, this.f12295b, this.f12296c, this.f12297d, 0);
    }
}
