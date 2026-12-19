package hj;

import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes2.dex */
public final class a0 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13684e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ c0 f13685h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ a0(c0 c0Var, int i6) {
        super(0);
        this.f13684e = i6;
        this.f13685h = c0Var;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        int i6 = this.f13684e;
        c0 c0Var = this.f13685h;
        switch (i6) {
            case 0:
                c0Var.f();
                return mm.n.f17980a;
            default:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(c0Var.f13697e), SingletonEntryPoint.class)).getOpenThemeDataSource();
        }
    }
}
