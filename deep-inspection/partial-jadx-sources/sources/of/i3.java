package of;

import com.honeyspace.common.log.LogTagBuildersKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class i3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f19109e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19110h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public i3(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19110h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        i3 i3Var = new i3(this.f19110h, continuation);
        i3Var.f19109e = ((Boolean) obj).booleanValue();
        return i3Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        i3 i3Var = (i3) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        i3Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        String str = "get white bg flag darkNavigationBar=" + this.f19109e;
        b5 b5Var = this.f19110h;
        LogTagBuildersKt.info(b5Var, str);
        b5.c(b5Var, 3);
        return mm.n.f17980a;
    }
}
