package of;

import com.honeyspace.ui.common.FastRecyclerViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class c4 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f18999e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ b5 f19000h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c4(b5 b5Var, Continuation continuation) {
        super(2, continuation);
        this.f19000h = b5Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new c4(this.f19000h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c4) create((mm.n) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f18999e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f18999e = 1;
            if (DelayKt.delay(500L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        FastRecyclerViewModel.moveToPage$default(this.f19000h.h(), 0, 0, 2, null);
        return mm.n.f17980a;
    }
}
