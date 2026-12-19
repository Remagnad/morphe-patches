package xd;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class e0 extends SuspendLambda implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f25473e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ r0 f25474h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e0(r0 r0Var, Continuation continuation) {
        super(3, continuation);
        this.f25474h = r0Var;
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        int iIntValue = ((Number) obj).intValue();
        ((Number) obj2).intValue();
        e0 e0Var = new e0(this.f25474h, (Continuation) obj3);
        e0Var.f25473e = iIntValue;
        mm.n nVar = mm.n.f17980a;
        e0Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f25473e;
        r0 r0Var = this.f25474h;
        Integer num = (Integer) r0Var.l().f7265v.get();
        if (num == null || num.intValue() != i6) {
            LogTagBuildersKt.info(r0Var, "update hotseat : " + i6);
            r0Var.l().f7265v.set(Boxing.boxInt(i6));
        }
        r0Var.l().b();
        return mm.n.f17980a;
    }
}
