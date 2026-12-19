package pb;

import android.content.SharedPreferences;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.honeypots.history.viewmodel.HistoryViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19944e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ HistoryViewModel f19945h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(HistoryViewModel historyViewModel, Continuation continuation) {
        super(2, continuation);
        this.f19945h = historyViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        c cVar = new c(this.f19945h, continuation);
        cVar.f19944e = obj;
        return cVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        return ((c) create((Integer) obj, (Continuation) obj2)).invokeSuspend(n.f17980a);
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f19944e;
        HistoryViewModel historyViewModel = this.f19945h;
        int i6 = historyViewModel.f6865x;
        gi.k.j(num);
        historyViewModel.f6865x = num.intValue();
        SharedPreferences sharedPreferences = historyViewModel.f6867z;
        if (sharedPreferences.getInt(TaskbarUtil.PREFS_TASK_BAR_RECENT_MAX_COUNT, 2) != historyViewModel.f6865x) {
            sharedPreferences.edit().putInt(TaskbarUtil.PREFS_TASK_BAR_RECENT_MAX_COUNT, historyViewModel.f6865x);
            if (!historyViewModel.C) {
                historyViewModel.C = true;
                sharedPreferences.edit().putBoolean(TaskbarUtil.PREFS_IS_TASK_BAR_RECENT_TIPS_SHOWN, true).apply();
            }
        }
        boolean z2 = historyViewModel.E;
        n nVar = n.f17980a;
        if (z2) {
            HistoryViewModel.e(historyViewModel, 0L, i6 > historyViewModel.f6865x ? "RecentCountDecreased" : "Update", 1);
            return nVar;
        }
        historyViewModel.E = true;
        return nVar;
    }
}
