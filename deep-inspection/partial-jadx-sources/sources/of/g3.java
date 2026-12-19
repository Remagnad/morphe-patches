package of;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class g3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f19077e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19078h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g3(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19078h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        g3 g3Var = new g3(this.f19078h, continuation);
        g3Var.f19077e = ((Boolean) obj).booleanValue();
        return g3Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        g3 g3Var = (g3) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        g3Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        String str = "get white bg flag darkFont=" + this.f19077e;
        b5 b5Var = this.f19078h;
        LogTagBuildersKt.info(b5Var, str);
        b5.c(b5Var, 1);
        return mm.n.f17980a;
    }
}
