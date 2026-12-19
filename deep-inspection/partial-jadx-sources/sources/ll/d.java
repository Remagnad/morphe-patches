package ll;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SuspendLambda implements um.f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f17281e;

    public d(Continuation continuation) {
        super(3, continuation);
    }

    @Override // um.f
    public final Object invoke(Object obj, Object obj2, Object obj3) {
        boolean zBooleanValue = ((Boolean) obj2).booleanValue();
        d dVar = new d((Continuation) obj3);
        dVar.f17281e = zBooleanValue;
        return dVar.invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        return Boxing.boxBoolean(this.f17281e);
    }
}
