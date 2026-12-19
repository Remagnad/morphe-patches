package of;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class h3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f19090e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19091h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h3(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19091h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        h3 h3Var = new h3(this.f19091h, continuation);
        h3Var.f19090e = ((Number) obj).intValue();
        return h3Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        h3 h3Var = (h3) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        h3Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        String str = "get white bg flag darkStatusBar=" + this.f19090e;
        b5 b5Var = this.f19091h;
        LogTagBuildersKt.info(b5Var, str);
        b5.c(b5Var, 2);
        return mm.n.f17980a;
    }
}
