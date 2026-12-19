package xc;

import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.honeypots.recentscreen.viewmodel.RecentscreenViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f25404e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RecentscreenViewModel f25405h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(RecentscreenViewModel recentscreenViewModel, Continuation continuation) {
        super(2, continuation);
        this.f25405h = recentscreenViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        d dVar = new d(this.f25405h, continuation);
        dVar.f25404e = obj;
        return dVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        d dVar = (d) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        dVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f25404e;
        gi.k.k(num, "null cannot be cast to non-null type kotlin.Int");
        int iIntValue = num.intValue();
        boolean z2 = false;
        boolean z3 = (iIntValue == 3 || iIntValue == 4) ? false : true;
        RecentscreenViewModel recentscreenViewModel = this.f25405h;
        Integer num2 = (Integer) recentscreenViewModel.f7072l.get(RecentscreenViewModel.f7065e0).getValue();
        boolean z9 = num2 != null && num2.intValue() == 1;
        MutableLiveData mutableLiveData = recentscreenViewModel.L;
        if (gi.k.d(recentscreenViewModel.G.getValue(), Boxing.boxBoolean(true)) && gi.k.d(recentscreenViewModel.I.getValue(), Boxing.boxBoolean(true)) && z9 && z3) {
            z2 = true;
        }
        mutableLiveData.setValue(Boxing.boxBoolean(z2));
        return mm.n.f17980a;
    }
}
