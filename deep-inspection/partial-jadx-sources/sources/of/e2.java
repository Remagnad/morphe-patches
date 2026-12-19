package of;

import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes2.dex */
public final class e2 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19024e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n2 f19025h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ e2(n2 n2Var, int i6) {
        super(0);
        this.f19024e = i6;
        this.f19025h = n2Var;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f19024e;
        n2 n2Var = this.f19025h;
        switch (i6) {
            case 0:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(n2Var.f19196p.getContext()), SingletonEntryPoint.class)).getSALoggingHelper();
            default:
                return ((gl.t) ((e5) EntryPoints.get(ContextExtensionKt.getHomeAppContext(n2Var.f19196p.getContext()), e5.class))).getDisableCandidateAppCache();
        }
    }
}
