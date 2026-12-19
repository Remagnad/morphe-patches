package gl;

import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public final class w extends o0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public n f12555a;

    public w(t tVar, k kVar) {
        this.f12555a = new n(tVar, kVar, this, 0, 1);
    }

    @Override // dagger.hilt.android.internal.lifecycle.HiltViewModelFactory.ViewModelFactoriesEntryPoint
    public final Map getHiltViewModelMap() {
        n nVar = this.f12555a;
        k9.c.h("com.samsung.app.honeyspace.edge.appsedge.app.viewmodel.AppsEdgeSettingViewModel", nVar);
        return q7.i0.b(1, new Object[]{"com.samsung.app.honeyspace.edge.appsedge.app.viewmodel.AppsEdgeSettingViewModel", nVar});
    }
}
