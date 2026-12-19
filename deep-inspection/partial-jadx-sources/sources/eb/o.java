package eb;

import android.content.Context;
import android.content.Intent;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.ui.common.folderlock.LockOperator;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class o extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ o0 f9495e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(o0 o0Var, Continuation continuation) {
        super(2, continuation);
        this.f9495e = o0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new o(this.f9495e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        o oVar = (o) create((Intent) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        oVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        o0 o0Var = this.f9495e;
        LogTagBuildersKt.info(o0Var, "observerScreenOff: " + o0Var.n().d0());
        hb.i0 i0VarN = o0Var.n();
        if (i0VarN.f13072j0 && i0VarN.f13074k0) {
            w2 w2VarP = o0Var.p();
            Context context = o0Var.getContext();
            AccessibilityUtils accessibilityUtils = o0Var.getAccessibilityUtils();
            gi.k.m(context, "context");
            gi.k.m(accessibilityUtils, "accessibilityUtils");
            if (w2VarP.i()) {
                hb.i0 i0Var = w2VarP.f9615j;
                if (i0Var == null) {
                    gi.k.Z("folderViewModel");
                    throw null;
                }
                if (i0Var.e0()) {
                    w2VarP.e(context, accessibilityUtils, false);
                } else {
                    hb.i0 i0Var2 = w2VarP.f9615j;
                    if (i0Var2 == null) {
                        gi.k.Z("folderViewModel");
                        throw null;
                    }
                    i0Var2.x0();
                }
            }
            o0Var.m();
            j8.m0.h(o0Var.f9503n, true, new g(o0Var, 2));
        }
        o0Var.n().f13074k0 = false;
        o0Var.q().f6840x.clear();
        LockOperator lockOperator = o0Var.lockOperator;
        if (lockOperator != null) {
            lockOperator.clearTemporaryUnlocked();
            return mm.n.f17980a;
        }
        gi.k.Z("lockOperator");
        throw null;
    }
}
