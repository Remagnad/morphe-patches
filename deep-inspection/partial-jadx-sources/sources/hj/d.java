package hj;

import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import dagger.hilt.EntryPoints;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13716e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ z f13717h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ d(z zVar, int i6) {
        super(0);
        this.f13716e = i6;
        this.f13717h = zVar;
    }

    /* JADX WARN: Type inference failed for: r1v3, types: [kotlin.jvm.internal.k, um.a] */
    /* JADX WARN: Type inference failed for: r1v6, types: [kotlin.jvm.internal.k, um.a] */
    public final void invoke() {
        int i6 = this.f13716e;
        z zVar = this.f13717h;
        switch (i6) {
            case 1:
                if (zVar.f13826j) {
                    zVar.f13824h.v();
                }
                break;
            case 2:
            default:
                zVar.F.f13735b.mo181invoke();
                break;
            case 3:
                zVar.F.f13735b.mo181invoke();
                break;
        }
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f13716e;
        z zVar = this.f13717h;
        switch (i6) {
            case 0:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(zVar.f13823e), SingletonEntryPoint.class)).getAccessibilityUtils();
            case 1:
                invoke();
                return nVar;
            case 2:
                return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(zVar.f13823e), SingletonEntryPoint.class)).getGlobalSettingsDataSource();
            case 3:
                invoke();
                return nVar;
            default:
                invoke();
                return nVar;
        }
    }
}
