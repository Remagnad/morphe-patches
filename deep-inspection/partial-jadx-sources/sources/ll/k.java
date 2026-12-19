package ll;

import com.honeyspace.sdk.source.OverviewEventSource;
import com.sec.android.app.launcher.globalgesture.TouchInteractionService;
import g1.w;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17295e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TouchInteractionService f17296h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(TouchInteractionService touchInteractionService, Continuation continuation) {
        super(2, continuation);
        this.f17296h = touchInteractionService;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new k(this.f17296h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17295e;
        if (i6 == 0) {
            uh.a.l0(obj);
            TouchInteractionService touchInteractionService = this.f17296h;
            OverviewEventSource overviewEventSource = touchInteractionService.overviewEventSource;
            if (overviewEventSource == null) {
                gi.k.Z("overviewEventSource");
                throw null;
            }
            Flow flowCombine = FlowKt.combine(new w(overviewEventSource.getOverviewEvent(), 9), new w(touchInteractionService.d().getUserUnlocked(), 10), new g(null));
            h hVar = new h(touchInteractionService);
            this.f17295e = 1;
            if (flowCombine.collect(hVar, this) == coroutine_suspended) {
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
