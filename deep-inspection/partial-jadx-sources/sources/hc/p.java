package hc;

import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13424e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ h0 f13425h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ p(h0 h0Var, int i6) {
        super(0);
        this.f13424e = i6;
        this.f13425h = h0Var;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f13424e;
        h0 h0Var = this.f13425h;
        switch (i6) {
            case 0:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(h0Var.f13300e.getContext()), SingletonEntryPoint.class)).getCommonSettingsDataSource();
            case 1:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(h0Var.f13300e.getContext()), SingletonEntryPoint.class)).getSALoggingHelper();
            default:
                return ((gl.t) ((i0) EntryPoints.get(ContextExtensionKt.getHomeAppContext(h0Var.f13300e.getContext()), i0.class))).getDisableCandidateAppCache();
        }
    }
}
