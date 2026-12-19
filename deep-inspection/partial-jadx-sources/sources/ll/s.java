package ll;

import com.honeyspace.sdk.source.OverviewEventSource;
import com.honeyspace.sdk.source.entity.OverviewEvent;
import com.sec.android.app.launcher.globalgesture.TouchInteractionService;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;

/* JADX INFO: loaded from: classes2.dex */
public final class s extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17310e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TouchInteractionService f17311h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(TouchInteractionService touchInteractionService, Continuation continuation) {
        super(2, continuation);
        this.f17311h = touchInteractionService;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new s(this.f17311h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((s) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17310e;
        if (i6 == 0) {
            uh.a.l0(obj);
            TouchInteractionService touchInteractionService = this.f17311h;
            OverviewEventSource overviewEventSource = touchInteractionService.overviewEventSource;
            if (overviewEventSource == null) {
                gi.k.Z("overviewEventSource");
                throw null;
            }
            Flow<OverviewEvent> overviewEvent = overviewEventSource.getOverviewEvent();
            r rVar = new r(touchInteractionService);
            this.f17310e = 1;
            if (overviewEvent.collect(rVar, this) == coroutine_suspended) {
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
