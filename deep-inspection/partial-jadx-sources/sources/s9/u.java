package s9;

import android.content.Context;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class u extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public u9.c f22285e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f22286h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ u9.c f22287i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ i0 f22288j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ Context f22289k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ c9.i0 f22290l;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u(u9.c cVar, i0 i0Var, Context context, c9.i0 i0Var2, Continuation continuation) {
        super(2, continuation);
        this.f22287i = cVar;
        this.f22288j = i0Var;
        this.f22289k = context;
        this.f22290l = i0Var2;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new u(this.f22287i, this.f22288j, this.f22289k, this.f22290l, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((u) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        u9.c cVar;
        StateFlow stateFlow;
        u9.c cVar2;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22286h;
        if (i6 == 0) {
            uh.a.l0(obj);
            o9.f fVar = this.f22288j.f22188o;
            cVar = this.f22287i;
            if (fVar != null) {
                String str = this.f22290l.f4213j;
                this.f22285e = cVar;
                this.f22286h = 1;
                obj = fVar.a(this.f22289k, str);
                if (obj == coroutine_suspended) {
                    return coroutine_suspended;
                }
                cVar2 = cVar;
            } else {
                stateFlow = null;
            }
            cVar.B = stateFlow;
            return mm.n.f17980a;
        }
        if (i6 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        cVar2 = this.f22285e;
        uh.a.l0(obj);
        stateFlow = (StateFlow) obj;
        cVar = cVar2;
        cVar.B = stateFlow;
        return mm.n.f17980a;
    }
}
