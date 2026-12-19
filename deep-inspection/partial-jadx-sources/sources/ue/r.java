package ue;

import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class r extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f23950e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23951h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r(TaskListViewModel taskListViewModel, Continuation continuation) {
        super(2, continuation);
        this.f23951h = taskListViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        r rVar = new r(this.f23951h, continuation);
        rVar.f23950e = obj;
        return rVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        r rVar = (r) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        rVar.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x002d  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean z2;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f23950e;
        TaskListViewModel taskListViewModel = this.f23951h;
        MutableLiveData mutableLiveData = taskListViewModel.f7332n0;
        if (taskListViewModel.f7320h0) {
            z2 = gi.k.d(taskListViewModel.f7324j0.getValue(), Boxing.boxBoolean(true)) && num != null && num.intValue() == 1;
        }
        mutableLiveData.setValue(Boxing.boxBoolean(z2));
        return mm.n.f17980a;
    }
}
