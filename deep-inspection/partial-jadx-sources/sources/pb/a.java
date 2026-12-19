package pb;

import com.android.systemui.shared.system.TaskStackChangeListeners;
import com.honeyspace.ui.honeypots.history.viewmodel.HistoryViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlinx.coroutines.flow.MutableStateFlow;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19940e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HistoryViewModel f19941h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(HistoryViewModel historyViewModel, Continuation continuation) {
        super(2, continuation);
        this.f19941h = historyViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        a aVar = new a(this.f19941h, continuation);
        aVar.f19940e = obj;
        return aVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        a aVar = (a) create((Integer) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        aVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f19940e;
        HistoryViewModel historyViewModel = this.f19941h;
        MutableStateFlow mutableStateFlow = historyViewModel.F;
        gi.k.j(num);
        mutableStateFlow.setValue(num);
        int iIntValue = num.intValue();
        l lVar = historyViewModel.I;
        if (iIntValue == 1) {
            TaskStackChangeListeners.getInstance().unregisterTaskStackListener(lVar);
            TaskStackChangeListeners.getInstance().registerTaskStackListener(lVar);
            historyViewModel.d("TaskbarRecentEnabled", 0L);
        } else {
            TaskStackChangeListeners.getInstance().unregisterTaskStackListener(lVar);
        }
        return n.f17980a;
    }
}
