package of;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class f3 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f19060e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ kf.m f19061h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f3(kf.m mVar, Continuation continuation) {
        super(2, continuation);
        this.f19061h = mVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        f3 f3Var = new f3(this.f19061h, continuation);
        f3Var.f19060e = ((Boolean) obj).booleanValue();
        return f3Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f3 f3Var = (f3) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        f3Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        if (!this.f19060e) {
            this.f19061h.f16525j.createSyncOnGuide();
        }
        return mm.n.f17980a;
    }
}
