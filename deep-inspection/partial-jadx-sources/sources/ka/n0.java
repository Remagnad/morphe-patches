package ka;

import android.view.View;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.sec.android.app.launcher.plugins.monetize.Monetize;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class n0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f16309e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16310h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public n0(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16310h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        n0 n0Var = new n0(this.f16310h, continuation);
        n0Var.f16309e = ((Boolean) obj).booleanValue();
        return n0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        n0 n0Var = (n0) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        n0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        View root;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f16309e;
        y1 y1Var = this.f16310h;
        if (z2) {
            y1Var.f16418p.b(true);
            y1Var.h().z0();
            y1.a(y1Var);
            ga.g gVar = y1Var.w;
            if (gVar != null) {
                View root2 = gVar.getRoot();
                gi.k.l(root2, "it.root");
                Monetize monetize = y1Var.f16418p.f15162j;
                if (monetize != null) {
                    monetize.onInitialize(root2);
                }
            }
        } else if (y1Var.f16418p.a()) {
            if (!y1Var.g().f6629i) {
                y1Var.h().U0 = false;
            }
            y1Var.h().z0();
            y1Var.f16418p.b(true);
            y1Var.n("Personal");
        } else {
            y1Var.h().R();
            y1.d(y1Var);
            ga.g gVar2 = y1Var.w;
            if (gVar2 != null && (root = gVar2.getRoot()) != null) {
                ViewExtensionKt.removeFromParent(root);
            }
            y1Var.w = null;
        }
        return mm.n.f17980a;
    }
}
