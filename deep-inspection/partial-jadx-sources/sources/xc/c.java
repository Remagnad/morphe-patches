package xc;

import androidx.lifecycle.MutableLiveData;
import com.honeyspace.ui.honeypots.recentscreen.viewmodel.RecentscreenViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f25402e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RecentscreenViewModel f25403h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(RecentscreenViewModel recentscreenViewModel, Continuation continuation) {
        super(2, continuation);
        this.f25403h = recentscreenViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        c cVar = new c(this.f25403h, continuation);
        cVar.f25402e = obj;
        return cVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        c cVar = (c) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        cVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f25402e;
        RecentscreenViewModel recentscreenViewModel = this.f25403h;
        Object value = recentscreenViewModel.f7072l.get(RecentscreenViewModel.f0).getValue();
        gi.k.k(value, "null cannot be cast to non-null type kotlin.Int");
        int iIntValue = ((Integer) value).intValue();
        boolean z2 = false;
        boolean z3 = (iIntValue == 3 || iIntValue == 4) ? false : true;
        MutableLiveData mutableLiveData = recentscreenViewModel.L;
        if (gi.k.d(recentscreenViewModel.G.getValue(), Boxing.boxBoolean(true)) && gi.k.d(recentscreenViewModel.I.getValue(), Boxing.boxBoolean(true)) && num != null && num.intValue() == 1 && z3) {
            z2 = true;
        }
        mutableLiveData.setValue(Boxing.boxBoolean(z2));
        return mm.n.f17980a;
    }
}
