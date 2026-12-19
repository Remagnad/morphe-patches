package ue;

import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class p extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f23942e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskListViewModel f23943h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public p(TaskListViewModel taskListViewModel, Continuation continuation) {
        super(2, continuation);
        this.f23943h = taskListViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        p pVar = new p(this.f23943h, continuation);
        pVar.f23942e = obj;
        return pVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        p pVar = (p) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        pVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f23942e;
        MutableLiveData mutableLiveData = this.f23943h.f7340r0;
        gi.k.k(num, "null cannot be cast to non-null type kotlin.Int");
        mutableLiveData.setValue(Boxing.boxBoolean(num.intValue() == 1));
        return mm.n.f17980a;
    }
}
