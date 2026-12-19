package ue;

import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class s extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f23954e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23955h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s(TaskListViewModel taskListViewModel, Continuation continuation) {
        super(2, continuation);
        this.f23955h = taskListViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        s sVar = new s(this.f23955h, continuation);
        sVar.f23954e = obj;
        return sVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        s sVar = (s) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        sVar.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0033  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean z2;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f23954e;
        TaskListViewModel taskListViewModel = this.f23955h;
        MutableLiveData mutableLiveData = taskListViewModel.f7336p0;
        if (taskListViewModel.f7320h0) {
            z2 = gi.k.d(taskListViewModel.f7324j0.getValue(), Boxing.boxBoolean(true)) && num != null && num.intValue() == 1 && taskListViewModel.j();
        }
        mutableLiveData.setValue(Boxing.boxBoolean(z2));
        return mm.n.f17980a;
    }
}
