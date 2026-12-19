package of;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HomeScreen;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class y4 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f19394e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19395h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y4(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19395h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        y4 y4Var = new y4(this.f19395h, continuation);
        y4Var.f19394e = ((Boolean) obj).booleanValue();
        return y4Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        y4 y4Var = (y4) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        y4Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f19394e;
        b5 b5Var = this.f19395h;
        LogTagBuildersKt.info(b5Var, "loading ? " + z2);
        if (!z2) {
            LogTagBuildersKt.info(b5Var, "current state " + b5Var.I);
            if (gi.k.d(b5Var.I, HomeScreen.Select.INSTANCE)) {
                b5Var.n();
            }
        }
        return mm.n.f17980a;
    }
}
