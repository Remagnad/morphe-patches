package ll;

import androidx.lifecycle.LifecycleCoroutineScope;
import androidx.lifecycle.LifecycleOwnerKt;
import com.honeyspace.sdk.NavigationModeSource;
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
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public w f17285e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f17286h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ TouchInteractionService f17287i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(TouchInteractionService touchInteractionService, Continuation continuation) {
        super(2, continuation);
        this.f17287i = touchInteractionService;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new f(this.f17287i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((f) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        w wVar;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f17286h;
        TouchInteractionService touchInteractionService = this.f17287i;
        if (i6 != 0) {
            if (i6 == 1) {
                wVar = this.f17285e;
                uh.a.l0(obj);
            } else {
                if (i6 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                uh.a.l0(obj);
            }
            return mm.n.f17980a;
        }
        uh.a.l0(obj);
        OverviewEventSource overviewEventSource = touchInteractionService.overviewEventSource;
        if (overviewEventSource == null) {
            gi.k.Z("overviewEventSource");
            throw null;
        }
        wVar = new w(overviewEventSource.getOverviewEvent(), 8);
        NavigationModeSource navigationModeSource = touchInteractionService.naviModeSource;
        if (navigationModeSource == null) {
            gi.k.Z("naviModeSource");
            throw null;
        }
        Flow flowTransformLatest = FlowKt.transformLatest(navigationModeSource.getMode(), new md.j(null));
        LifecycleCoroutineScope lifecycleScope = LifecycleOwnerKt.getLifecycleScope(touchInteractionService);
        this.f17285e = wVar;
        this.f17286h = 1;
        obj = FlowKt.stateIn(flowTransformLatest, lifecycleScope, this);
        if (obj == coroutine_suspended) {
            return coroutine_suspended;
        }
        Flow flowCombine = FlowKt.combine(wVar, (Flow) obj, new d(null));
        q4.e eVar = new q4.e(28, touchInteractionService);
        this.f17285e = null;
        this.f17286h = 2;
        if (flowCombine.collect(eVar, this) == coroutine_suspended) {
            return coroutine_suspended;
        }
        return mm.n.f17980a;
    }
}
