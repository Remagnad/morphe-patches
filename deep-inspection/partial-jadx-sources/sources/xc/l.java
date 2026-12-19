package xc;

import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.common.taskScene.TaskSceneExtensionKt;
import com.honeyspace.ui.honeypots.recentscreen.viewmodel.RecentscreenViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ RecentscreenViewModel f25421e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(RecentscreenViewModel recentscreenViewModel, Continuation continuation) {
        super(2, continuation);
        this.f25421e = recentscreenViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new l(this.f25421e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        l lVar = (l) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        lVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        RecentscreenViewModel recentscreenViewModel = this.f25421e;
        MutableLiveData mutableLiveData = recentscreenViewModel.J;
        boolean z2 = false;
        boolean z3 = gi.k.d(recentscreenViewModel.G.getValue(), Boxing.boxBoolean(true)) && gi.k.d(recentscreenViewModel.I.getValue(), Boxing.boxBoolean(true));
        Integer num = (Integer) recentscreenViewModel.f7072l.get(RecentscreenViewModel.f7064d0).getValue();
        if (num != null && num.intValue() == 1) {
            z2 = true;
        }
        mutableLiveData.setValue(TaskSceneExtensionKt.getFirst(z3, Boxing.boxBoolean(z2), Boxing.boxBoolean(true)));
        return mm.n.f17980a;
    }
}
