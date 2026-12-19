package ka;

import com.honeyspace.ui.honeypots.applist.presentation.ApplistFastRecyclerView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.DelayKt;

/* JADX INFO: loaded from: classes2.dex */
public final class b0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f16233e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ApplistFastRecyclerView f16234h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b0(ApplistFastRecyclerView applistFastRecyclerView, Continuation continuation) {
        super(2, continuation);
        this.f16234h = applistFastRecyclerView;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new b0(this.f16234h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((b0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f16233e;
        if (i6 == 0) {
            uh.a.l0(obj);
            this.f16233e = 1;
            if (DelayKt.delay(50L, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        int i10 = ApplistFastRecyclerView.f6612q;
        ApplistFastRecyclerView applistFastRecyclerView = this.f16234h;
        applistFastRecyclerView.setOverScrollEndJob(null);
        applistFastRecyclerView.resetTransitionEffect();
        applistFastRecyclerView.resetScroll();
        return mm.n.f17980a;
    }
}
