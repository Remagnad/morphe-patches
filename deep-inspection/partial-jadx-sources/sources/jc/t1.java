package jc;

import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.ui.common.model.PackageEventOperator;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class t1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f15406e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RunningTaskViewModel f15407h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ AppItem f15408i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public t1(RunningTaskViewModel runningTaskViewModel, AppItem appItem, Continuation continuation) {
        super(2, continuation);
        this.f15407h = runningTaskViewModel;
        this.f15408i = appItem;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new t1(this.f15407h, this.f15408i, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((t1) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(mm.n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f15406e;
        if (i6 == 0) {
            uh.a.l0(obj);
            PackageEventOperator packageEventOperator = this.f15407h.f7035s;
            this.f15406e = 1;
            if (packageEventOperator.updateIconAndLabel(this.f15408i, this) == coroutine_suspended) {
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
