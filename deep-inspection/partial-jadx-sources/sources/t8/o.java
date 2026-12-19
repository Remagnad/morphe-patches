package t8;

import com.honeyspace.core.repository.e1;
import com.honeyspace.sdk.source.entity.OverviewEvent;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class o extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22847e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ u f22848h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o(u uVar, Continuation continuation) {
        super(2, continuation);
        this.f22848h = uVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new o(this.f22848h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((o) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22847e;
        if (i6 == 0) {
            uh.a.l0(obj);
            e1 e1VarA0 = this.f22848h.a0();
            OverviewEvent.TouchpadSwipeWithThreeFinger touchpadSwipeWithThreeFinger = new OverviewEvent.TouchpadSwipeWithThreeFinger(true);
            this.f22847e = 1;
            if (e1VarA0.invokeEvent(touchpadSwipeWithThreeFinger, this) == coroutine_suspended) {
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
