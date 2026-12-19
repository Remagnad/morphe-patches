package v8;

import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.MutableSharedFlow;

/* JADX INFO: loaded from: classes.dex */
public final class l extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f24324e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f24325h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ i0 f24326i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(i0 i0Var, Continuation continuation) {
        super(2, continuation);
        this.f24326i = i0Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        l lVar = new l(this.f24326i, continuation);
        lVar.f24325h = obj;
        return lVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((l) create((Integer) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0048 A[RETURN] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        MutableSharedFlow mutableSharedFlow;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f24324e;
        mm.n nVar = mm.n.f17980a;
        i0 i0Var = this.f24326i;
        if (i6 == 0) {
            uh.a.l0(obj);
            Integer num = (Integer) this.f24325h;
            if (!gi.k.d(i0Var.B, num)) {
                i0Var.B = num;
                this.f24324e = 1;
                if (i0Var.p("changing COLOR_THEME_APP_ICON", this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
                mutableSharedFlow = i0Var.f24311r;
                this.f24324e = 2;
                if (mutableSharedFlow.emit(nVar, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
        } else if (i6 == 1) {
            uh.a.l0(obj);
            mutableSharedFlow = i0Var.f24311r;
            this.f24324e = 2;
            if (mutableSharedFlow.emit(nVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 2) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return nVar;
    }
}
