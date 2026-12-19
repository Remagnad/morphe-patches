package ll;

import com.honeyspace.core.repository.e1;
import com.honeyspace.sdk.source.entity.OverviewEvent;
import com.sec.android.app.launcher.globalgesture.TouchInteractionService;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f17312e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TouchInteractionService f17313h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t(TouchInteractionService touchInteractionService, Continuation continuation) {
        super(2, continuation);
        this.f17313h = touchInteractionService;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new t(this.f17313h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((t) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17312e;
        if (i6 == 0) {
            uh.a.l0(obj);
            e1 e1Var = this.f17313h.tracker;
            if (e1Var == null) {
                gi.k.Z("tracker");
                throw null;
            }
            OverviewEvent.FinishOverview finishOverview = OverviewEvent.FinishOverview.INSTANCE;
            this.f17312e = 1;
            if (e1Var.invokeEvent(finishOverview, this) == coroutine_suspended) {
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
