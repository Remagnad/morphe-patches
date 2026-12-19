package gf;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f12145e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ f f12146h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f12147i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(int i6, f fVar, Continuation continuation) {
        super(2, continuation);
        this.f12146h = fVar;
        this.f12147i = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e(this.f12147i, this.f12146h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f12145e;
        if (i6 == 0) {
            uh.a.l0(obj);
            f fVar = this.f12146h;
            fVar.f12151d.clear();
            fVar.f12152e = 0;
            fVar.getClass();
            Flow flow = FlowKt.flow(new d(this.f12147i, fVar, null));
            q4.e eVar = new q4.e(27, fVar);
            this.f12145e = 1;
            if (flow.collect(eVar, this) == coroutine_suspended) {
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
