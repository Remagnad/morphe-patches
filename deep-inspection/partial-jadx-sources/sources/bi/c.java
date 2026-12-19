package bi;

import android.content.Context;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.samsung.app.honeyspace.edge.appsedge.app.AppsEdgeDataProvider;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.ItemFactory;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.internal.modules.ApplicationContextModule_ProvideContextFactory;
import ti.e0;
import ti.f0;
import ti.w;
import ti.x;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f3819e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeDataProvider f3820h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ c(AppsEdgeDataProvider appsEdgeDataProvider, int i6) {
        super(0);
        this.f3819e = i6;
        this.f3820h = appsEdgeDataProvider;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f3819e;
        AppsEdgeDataProvider appsEdgeDataProvider = this.f3820h;
        switch (i6) {
            case 0:
                Context context = appsEdgeDataProvider.getContext();
                if (context != null) {
                    return (w) ((gl.t) ((x) EntryPoints.get(context, x.class))).U0.get();
                }
                return null;
            case 1:
                Context context2 = appsEdgeDataProvider.getContext();
                if (context2 != null) {
                    return ((SingletonEntryPoint) EntryPoints.get(context2, SingletonEntryPoint.class)).getGlobalSettingsDataSource();
                }
                return null;
            default:
                Context context3 = appsEdgeDataProvider.getContext();
                if (context3 == null) {
                    return null;
                }
                gl.t tVar = (gl.t) ((f0) EntryPoints.get(context3, f0.class));
                return new e0(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), new ItemFactory(), (pi.k) tVar.X0.get());
        }
    }
}
