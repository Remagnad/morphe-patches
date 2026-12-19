package j1;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class b extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f14708e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f14709h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ um.e f14710i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(um.e eVar, Continuation continuation) {
        super(2, continuation);
        this.f14710i = eVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b bVar = new b(this.f14710i, continuation);
        bVar.f14709h = obj;
        return bVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b) create((f) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f14708e;
        if (i6 == 0) {
            uh.a.l0(obj);
            f fVar = (f) this.f14709h;
            this.f14708e = 1;
            obj = this.f14710i.invoke(fVar, this);
            if (obj == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        f fVar2 = (f) obj;
        ((a) fVar2).f14707b.set(true);
        return fVar2;
    }
}
