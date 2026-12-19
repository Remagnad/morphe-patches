package gl;

import dagger.hilt.android.internal.builders.FragmentComponentBuilder;
import dagger.hilt.android.internal.builders.ViewComponentBuilder;
import dagger.hilt.android.internal.builders.ViewModelComponentBuilder;
import dagger.hilt.android.internal.lifecycle.DefaultViewModelFactories;
import dagger.hilt.android.internal.lifecycle.DefaultViewModelFactories_InternalFactoryFactory_Factory;
import dagger.internal.Preconditions;
import java.util.Set;

/* JADX INFO: loaded from: classes2.dex */
public final class i extends j0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final t f12284a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final k f12285b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final i f12286c = this;

    public i(t tVar, k kVar) {
        this.f12284a = tVar;
        this.f12285b = kVar;
    }

    @Override // dagger.hilt.android.internal.managers.FragmentComponentManager.FragmentComponentBuilderEntryPoint
    public final FragmentComponentBuilder fragmentComponentBuilder() {
        return new w8.h0(this.f12284a, this.f12285b, this.f12286c);
    }

    @Override // dagger.hilt.android.internal.lifecycle.DefaultViewModelFactories.ActivityEntryPoint
    public final DefaultViewModelFactories.InternalFactoryFactory getHiltInternalFactoryFactory() {
        return DefaultViewModelFactories_InternalFactoryFactory_Factory.newInstance(getViewModelKeys(), new v(this.f12284a, this.f12285b));
    }

    @Override // dagger.hilt.android.internal.lifecycle.HiltViewModelFactory.ActivityCreatorEntryPoint
    public final ViewModelComponentBuilder getViewModelComponentBuilder() {
        return new v(this.f12284a, this.f12285b);
    }

    @Override // dagger.hilt.android.internal.lifecycle.HiltViewModelFactory.ActivityCreatorEntryPoint
    public final Set getViewModelKeys() {
        String str = (String) Preconditions.checkNotNullFromProvides("com.samsung.app.honeyspace.edge.appsedge.app.viewmodel.AppsEdgeSettingViewModel");
        int i6 = q7.q.f20766i;
        return new q7.n0(str);
    }

    @Override // dagger.hilt.android.internal.managers.ViewComponentManager.ViewComponentBuilderEntryPoint
    public final ViewComponentBuilder viewComponentBuilder() {
        return new w8.h0(this.f12284a, this.f12285b, this.f12286c);
    }
}
