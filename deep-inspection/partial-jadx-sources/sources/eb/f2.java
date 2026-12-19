package eb;

import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.sdk.source.PreferenceDataSource;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes2.dex */
public final class f2 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f9367e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m2 f9368h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ f2(m2 m2Var, int i6) {
        super(0);
        this.f9367e = i6;
        this.f9368h = m2Var;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f9367e;
        m2 m2Var = this.f9368h;
        switch (i6) {
            case 0:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(m2Var.f9463l), SingletonEntryPoint.class)).getCommonSettingsDataSource();
            case 1:
                m2Var.f9458e.x0();
                return mm.n.f17980a;
            case 2:
                return m2Var.f9474x.getPreferenceDataSource();
            case 3:
                return ((PreferenceDataSource) m2Var.f9475y.getValue()).getApplistSortType().getValue();
            default:
                return ((gl.t) ((n2) EntryPoints.get(ContextExtensionKt.getHomeAppContext(m2Var.f9463l), n2.class))).getDisableCandidateAppCache();
        }
    }
}
