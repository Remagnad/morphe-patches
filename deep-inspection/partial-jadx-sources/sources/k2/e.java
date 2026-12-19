package k2;

import android.widget.ImageView;
import com.facebook.shimmer.ShimmerFrameLayout;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f16034e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ l2.b f16035h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ CoroutineDispatcher f16036i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ ImageView f16037j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ ShimmerFrameLayout f16038k;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(l2.b bVar, CoroutineDispatcher coroutineDispatcher, ImageView imageView, ShimmerFrameLayout shimmerFrameLayout, Continuation continuation) {
        super(2, continuation);
        this.f16035h = bVar;
        this.f16036i = coroutineDispatcher;
        this.f16037j = imageView;
        this.f16038k = shimmerFrameLayout;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e(this.f16035h, this.f16036i, this.f16037j, this.f16038k, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f16034e;
        if (i6 == 0) {
            uh.a.l0(obj);
            Flow flowFlowOn = FlowKt.flowOn(this.f16035h, this.f16036i);
            d dVar = new d(0, this.f16037j, this.f16038k);
            this.f16034e = 1;
            if (flowFlowOn.collect(dVar, this) == coroutine_suspended) {
                return coroutine_suspended;
            }
        } else {
            if (i6 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            uh.a.l0(obj);
        }
        return n.f17980a;
    }
}
