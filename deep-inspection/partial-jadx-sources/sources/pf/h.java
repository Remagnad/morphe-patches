package pf;

import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowCollector;

/* JADX INFO: loaded from: classes2.dex */
public final class h extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20089e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f20090h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Flow f20091i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ WorkspaceFastRecyclerViewModel f20092j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public h(Flow flow, Continuation continuation, WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel) {
        super(2, continuation);
        this.f20091i = flow;
        this.f20092j = workspaceFastRecyclerViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        h hVar = new h(this.f20091i, continuation, this.f20092j);
        hVar.f20090h = obj;
        return hVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((h) create((FlowCollector) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f20089e;
        if (i6 == 0) {
            uh.a.l0(obj);
            k2.d dVar = new k2.d(10, (FlowCollector) this.f20090h, this.f20092j);
            this.f20089e = 1;
            if (this.f20091i.collect(dVar, this) == coroutine_suspended) {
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
