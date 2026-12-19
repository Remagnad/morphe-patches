package s9;

import android.content.Context;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.search.ui.honeypot.presentation.content.ContentsViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.StateFlow;

/* JADX INFO: loaded from: classes.dex */
public final class r0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22267e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ ContentsViewModel f22268h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Context f22269i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r0(ContentsViewModel contentsViewModel, Context context, Continuation continuation) {
        super(2, continuation);
        this.f22268h = contentsViewModel;
        this.f22269i = context;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new r0(this.f22268h, this.f22269i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((r0) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f22267e;
        if (i6 == 0) {
            uh.a.l0(obj);
            ContentsViewModel contentsViewModel = this.f22268h;
            LogTagBuildersKt.info(contentsViewModel, "observe results");
            StateFlow stateFlowAsStateFlow = FlowKt.asStateFlow(contentsViewModel.f6322e.f18718g);
            q0 q0Var = new q0(contentsViewModel, this.f22269i, null);
            this.f22267e = 1;
            if (FlowKt.collectLatest(stateFlowAsStateFlow, q0Var, this) == coroutine_suspended) {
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
