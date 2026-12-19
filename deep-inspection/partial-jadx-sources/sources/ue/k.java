package ue;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f23891e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f23892h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ o f23893i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(o oVar, Continuation continuation) {
        super(2, continuation);
        this.f23893i = oVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        k kVar = new k(this.f23893i, continuation);
        kVar.f23892h = obj;
        return kVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f23891e;
        if (i6 == 0) {
            uh.a.l0(obj);
            CoroutineScope coroutineScope = (CoroutineScope) this.f23892h;
            o oVar = this.f23893i;
            fe.g gVarR = ((ce.b) oVar.f23931i).f4552a.r();
            gVarR.getClass();
            Flow flowS = gi.k.s((f3.d0) gVarR.f11185h, new String[]{"tasklock"}, new w8.g(2, gVarR, f3.l0.Y(0, "SELECT * FROM tasklock")));
            k2.d dVar = new k2.d(8, oVar, coroutineScope);
            this.f23891e = 1;
            if (flowS.collect(dVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return mm.n.f17980a;
    }
}
