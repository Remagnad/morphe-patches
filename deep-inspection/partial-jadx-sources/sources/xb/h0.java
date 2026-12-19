package xb;

import android.view.MotionEvent;
import com.honeyspace.ui.honeypots.homescreen.presentation.HomeView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;

/* JADX INFO: loaded from: classes2.dex */
public final class h0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f25330e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m0 f25331h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ HomeView f25332i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h0(m0 m0Var, HomeView homeView, Continuation continuation) {
        super(2, continuation);
        this.f25331h = m0Var;
        this.f25332i = homeView;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new h0(this.f25331h, this.f25332i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f25330e;
        if (i6 == 0) {
            uh.a.l0(obj);
            m0 m0Var = this.f25331h;
            Flow<MotionEvent> eventForHomeInGestureTransition = m0Var.f25362q.getEventForHomeInGestureTransition();
            k2.d dVar = new k2.d(4, this.f25332i, m0Var);
            this.f25330e = 1;
            if (eventForHomeInGestureTransition.collect(dVar, this) == coroutine_suspended) {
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
