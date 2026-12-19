package jc;

import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class k1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15308e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RunningTaskViewModel f15309h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f15310i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k1(RunningTaskViewModel runningTaskViewModel, int i6, Continuation continuation) {
        super(2, continuation);
        this.f15309h = runningTaskViewModel;
        this.f15310i = i6;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new k1(this.f15309h, this.f15310i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15308e;
        if (i6 == 0) {
            uh.a.l0(obj);
            RunningTaskViewModel runningTaskViewModel = this.f15309h;
            yc.g gVarB = ((dc.r) runningTaskViewModel.f7024h).b(this.f15310i);
            if (gVarB != null) {
                this.f15308e = 1;
                if (RunningTaskViewModel.a(runningTaskViewModel, gVarB, this) == coroutine_suspended) {
                    return coroutine_suspended;
                }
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
