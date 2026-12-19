package rd;

import com.honeyspace.ui.honeypots.suggestedapps.viewmodel.SuggestedAppsViewModel;
import gi.k;
import jd.i;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f21646e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SuggestedAppsViewModel f21647h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(SuggestedAppsViewModel suggestedAppsViewModel, Continuation continuation) {
        super(2, continuation);
        this.f21647h = suggestedAppsViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e(this.f21647h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((e) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f21646e;
        if (i6 == 0) {
            uh.a.l0(obj);
            SuggestedAppsViewModel suggestedAppsViewModel = this.f21647h;
            pd.a aVar = suggestedAppsViewModel.f7155h;
            boolean z2 = suggestedAppsViewModel.A;
            T value = suggestedAppsViewModel.f7170x.getValue();
            k.k(value, "null cannot be cast to non-null type kotlin.Int");
            int iIntValue = ((Integer) value).intValue();
            i iVar = (i) aVar;
            iVar.getClass();
            Flow flowFlowOn = FlowKt.flowOn(FlowKt.flow(new jd.f(iVar, z2, iIntValue, null)), iVar.f15494l);
            q4.e eVar = new q4.e(16, suggestedAppsViewModel);
            this.f21646e = 1;
            if (flowFlowOn.collect(eVar, this) == coroutine_suspended) {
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
