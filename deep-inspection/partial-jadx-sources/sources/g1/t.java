package g1;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes.dex */
public final class t extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f11535e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ l0 f11536h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(l0 l0Var, Continuation continuation) {
        super(2, continuation);
        this.f11536h = l0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        t tVar = new t(this.f11536h, continuation);
        tVar.f11535e = obj;
        return tVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((t) create((l0) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        l0 l0Var = (l0) this.f11535e;
        l0 l0Var2 = this.f11536h;
        boolean z2 = false;
        if (!(l0Var2 instanceof c) && !(l0Var2 instanceof i) && l0Var == l0Var2) {
            z2 = true;
        }
        return Boxing.boxBoolean(z2);
    }
}
