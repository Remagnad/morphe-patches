package eb;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f9511e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ o0 f9512h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(o0 o0Var, Continuation continuation) {
        super(2, continuation);
        this.f9512h = o0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        p pVar = new p(this.f9512h, continuation);
        pVar.f9511e = obj;
        return pVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        p pVar = (p) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        pVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f9511e;
        if (num != null) {
            int iIntValue = num.intValue();
            o0 o0Var = this.f9512h;
            j8.m0 m0VarM = o0Var.m();
            h hVar = new h(o0Var, 1);
            bb.g gVar = o0Var.f9503n;
            g gVar2 = new g(o0Var, 3);
            hb.i0 i0Var = (hb.i0) m0VarM.f15040k;
            LogTagBuildersKt.info(i0Var, "doOnLockSettingChanged: " + iIntValue + " " + i0Var.c0() + " " + i0Var.d0());
            if ((iIntValue != 1 ? 0 : 1) != 0) {
                hVar.mo181invoke();
            } else {
                i0Var.f13072j0 = false;
                i0Var.f13074k0 = false;
            }
            if (i0Var.f13072j0) {
                m0VarM.a();
            }
            j8.m0.h(gVar, i0Var.f13072j0, gVar2);
        }
        return mm.n.f17980a;
    }
}
