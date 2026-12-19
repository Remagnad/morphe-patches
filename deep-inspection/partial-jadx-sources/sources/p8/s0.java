package p8;

import com.sec.android.app.launcher.plugins.Plugin;
import com.sec.android.app.launcher.plugins.home.ExpandableHomeGrid;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class s0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f19865e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ u0 f19866h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s0(u0 u0Var, Continuation continuation) {
        super(2, continuation);
        this.f19866h = u0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        s0 s0Var = new s0(this.f19866h, continuation);
        s0Var.f19865e = ((Boolean) obj).booleanValue();
        return s0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        s0 s0Var = (s0) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        s0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        ExpandableHomeGrid expandableHomeGrid;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f19865e;
        u0 u0Var = this.f19866h;
        x xVar = (x) u0Var.f19902i.get(Boxing.boxInt(0));
        if (xVar != null) {
            Plugin plugin = xVar.f19899b;
            if (z2) {
                expandableHomeGrid = plugin instanceof ExpandableHomeGrid ? (ExpandableHomeGrid) plugin : null;
                if (expandableHomeGrid != null) {
                    expandableHomeGrid.disablePreference();
                }
            } else {
                expandableHomeGrid = plugin instanceof ExpandableHomeGrid ? (ExpandableHomeGrid) plugin : null;
                if (expandableHomeGrid != null) {
                    expandableHomeGrid.setup(u0Var.f19883q);
                }
            }
        }
        return mm.n.f17980a;
    }
}
