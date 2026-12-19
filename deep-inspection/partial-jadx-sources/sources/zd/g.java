package zd;

import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ boolean f26362e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TaskbarViewModel f26363h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public g(TaskbarViewModel taskbarViewModel, Continuation continuation) {
        super(2, continuation);
        this.f26363h = taskbarViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        g gVar = new g(this.f26363h, continuation);
        gVar.f26362e = ((Boolean) obj).booleanValue();
        return gVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        g gVar = (g) create(Boolean.valueOf(((Boolean) obj).booleanValue()), (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        gVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        boolean z2 = this.f26362e;
        TaskbarViewModel taskbarViewModel = this.f26363h;
        MutableLiveData mutableLiveData = taskbarViewModel.f7261r;
        Integer num = (Integer) taskbarViewModel.f7265v.get();
        mutableLiveData.setValue(((num != null && num.intValue() == 0) || !z2) ? 8 : 0);
        return mm.n.f17980a;
    }
}
