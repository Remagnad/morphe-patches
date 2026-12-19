package ka;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.AppScreen;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class w1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f16392e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16393h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w1(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16393h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        w1 w1Var = new w1(this.f16393h, continuation);
        w1Var.f16392e = ((Boolean) obj).booleanValue();
        return w1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        w1 w1Var = (w1) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        w1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f16392e;
        y1 y1Var = this.f16393h;
        LogTagBuildersKt.info(y1Var, "loading ? " + z2);
        if (!z2) {
            LogTagBuildersKt.info(y1Var, "current state " + y1Var.h().f6695v0);
            if (gi.k.d(y1Var.h().f6695v0, AppScreen.Select.INSTANCE)) {
                y1Var.C = y1Var.q();
            }
        }
        return mm.n.f17980a;
    }
}
