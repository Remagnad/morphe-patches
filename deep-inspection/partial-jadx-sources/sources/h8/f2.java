package h8;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class f2 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f12830e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ g2 f12831h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f2(g2 g2Var, Continuation continuation) {
        super(2, continuation);
        this.f12831h = g2Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        f2 f2Var = new f2(this.f12831h, continuation);
        f2Var.f12830e = obj;
        return f2Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f2 f2Var = (f2) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        f2Var.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:8:0x0015  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean z2;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f12830e;
        if (num != null) {
            z2 = num.intValue() == 1;
        }
        Boolean boolBoxBoolean = Boxing.boxBoolean(z2);
        g2 g2Var = this.f12831h;
        g2Var.setValue(boolBoxBoolean);
        LogTagBuildersKt.info(g2Var, "[NDEX] IsNewDex is set to " + g2Var.getValue());
        return mm.n.f17980a;
    }
}
