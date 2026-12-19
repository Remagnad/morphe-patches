package jc;

import android.content.ComponentName;
import android.os.UserHandle;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.common.Outcome;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class q0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15369e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public /* synthetic */ Object f15370h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ HotseatViewModel f15371i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q0(HotseatViewModel hotseatViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15371i = hotseatViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        q0 q0Var = new q0(this.f15371i, continuation);
        q0Var.f15370h = obj;
        return q0Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((q0) create((Outcome) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15369e;
        if (i6 == 0) {
            uh.a.l0(obj);
            Outcome outcome = (Outcome) this.f15370h;
            boolean z2 = outcome instanceof Outcome.Progress;
            HotseatViewModel hotseatViewModel = this.f15371i;
            if (z2) {
                yc.g gVar = (yc.g) ((Outcome.Progress) outcome).getData();
                if (gVar != null) {
                    int iE = gVar.e();
                    ComponentName componentNameA = gVar.a();
                    UserHandle userHandleSemOf = UserHandle.semOf(gVar.f());
                    gi.k.l(userHandleSemOf, "semOf(item.userId)");
                    this.f15369e = 1;
                    if (HotseatViewModel.b(hotseatViewModel, iE, componentNameA, userHandleSemOf, this) == coroutine_suspended) {
                        return coroutine_suspended;
                    }
                }
            } else if (!(outcome instanceof Outcome.Success) && (outcome instanceof Outcome.Failure)) {
                LogTagBuildersKt.info(hotseatViewModel, "loading running task list failed");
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
