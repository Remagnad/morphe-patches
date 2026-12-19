package pb;

import com.honeyspace.ui.common.model.PackageEventOperator;
import com.honeyspace.ui.honeypots.history.viewmodel.HistoryViewModel;
import java.util.ArrayList;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.CoroutineScope;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f19957e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HistoryViewModel f19958h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(HistoryViewModel historyViewModel, Continuation continuation) {
        super(2, continuation);
        this.f19958h = historyViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new k(this.f19958h, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((k) create((CoroutineScope) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i6 = this.f19957e;
        if (i6 == 0) {
            uh.a.l0(obj);
            HistoryViewModel historyViewModel = this.f19958h;
            PackageEventOperator packageEventOperator = historyViewModel.f6856n;
            ArrayList arrayList = historyViewModel.f6864v;
            this.f19957e = 1;
            if (packageEventOperator.handleIconCacheUpdated(arrayList, this) == coroutine_suspended) {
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
