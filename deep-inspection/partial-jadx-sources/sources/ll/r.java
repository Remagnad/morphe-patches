package ll;

import com.honeyspace.sdk.source.entity.OverviewEvent;
import com.sec.android.app.launcher.globalgesture.TouchInteractionService;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlinx.coroutines.flow.FlowCollector;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes2.dex */
public final class r implements FlowCollector {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ TouchInteractionService f17309e;

    public r(TouchInteractionService touchInteractionService) {
        this.f17309e = touchInteractionService;
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // kotlinx.coroutines.flow.FlowCollector
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final Object emit(OverviewEvent overviewEvent, Continuation continuation) {
        q qVar;
        if (continuation instanceof q) {
            qVar = (q) continuation;
            int i6 = qVar.f17308k;
            if ((i6 & Integer.MIN_VALUE) != 0) {
                qVar.f17308k = i6 - Integer.MIN_VALUE;
            } else {
                qVar = new q(this, continuation);
            }
        } else {
            qVar = new q(this, continuation);
        }
        Object obj = qVar.f17306i;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i10 = qVar.f17308k;
        if (i10 == 0) {
            uh.a.l0(obj);
            if (overviewEvent instanceof OverviewEvent.SystemUiStateChanged) {
                zl.b.f26454h = ((OverviewEvent.SystemUiStateChanged) overviewEvent).getStateFlags();
            } else if (overviewEvent instanceof OverviewEvent.UpdateTaskbarAvailable) {
                StateFlow<Boolean> userUnlocked = this.f17309e.d().getUserUnlocked();
                p pVar = new p(null);
                qVar.f17304e = this;
                qVar.f17305h = overviewEvent;
                qVar.f17308k = 1;
                if (FlowKt.first(userUnlocked, pVar, qVar) == coroutine_suspended) {
                    return coroutine_suspended;
                }
            }
            return mm.n.f17980a;
        }
        if (i10 != 1) {
            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
        }
        overviewEvent = qVar.f17305h;
        this = qVar.f17304e;
        uh.a.l0(obj);
        TouchInteractionService touchInteractionService = this.f17309e;
        int i11 = TouchInteractionService.f8147q;
        touchInteractionService.c().updateTaskbarAvailable(((OverviewEvent.UpdateTaskbarAvailable) overviewEvent).getAvailable());
        return mm.n.f17980a;
    }
}
