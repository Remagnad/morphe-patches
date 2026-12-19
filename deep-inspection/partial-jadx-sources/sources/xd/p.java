package xd;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneySharedDataKt;
import kotlinx.coroutines.flow.MutableStateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25553e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ r0 f25554h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ p(r0 r0Var, int i6) {
        super(1);
        this.f25553e = i6;
        this.f25554h = r0Var;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        vd.d dVar;
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f25553e;
        r0 r0Var = this.f25554h;
        switch (i6) {
            case 0:
                r0Var.f25567m.updateFloatingGestureProgress(((Number) obj).floatValue());
                break;
            case 1:
                r0Var.f25567m.updateTaskbarState(r0.a(r0Var), ((Boolean) obj).booleanValue());
                break;
            default:
                LogTagBuildersKt.info(r0Var, "totalCount : " + ((Integer) obj));
                MutableStateFlow state = HoneySharedDataKt.getState(r0Var.f25562h, "TaskbarState");
                if ((state != null && ((Number) state.getValue()).intValue() == 0) && (dVar = r0Var.l().f7260q) != null) {
                    Object obj2 = r0Var.l().f7265v.get();
                    gi.k.j(obj2);
                    int iIntValue = ((Number) obj2).intValue();
                    Object obj3 = r0Var.l().w.get();
                    gi.k.j(obj3);
                    dVar.X(((Number) obj3).intValue() + iIntValue);
                }
                r0.s(r0Var, 0, false, 63);
                r0Var.r();
                break;
        }
        return nVar;
    }
}
