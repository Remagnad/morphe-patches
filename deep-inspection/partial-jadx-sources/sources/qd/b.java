package qd;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f20851e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ h f20852h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(h hVar, Continuation continuation) {
        super(2, continuation);
        this.f20852h = hVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b bVar = new b(this.f20852h, continuation);
        bVar.f20851e = ((Boolean) obj).booleanValue();
        return bVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        b bVar = (b) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        n nVar = n.f17980a;
        bVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f20851e;
        h hVar = this.f20852h;
        hVar.f20869m = !z2;
        hVar.b().A = z2;
        hVar.b().a();
        return n.f17980a;
    }
}
