package xc;

import com.honeyspace.ui.honeypots.recentscreen.viewmodel.RecentscreenViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class k extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f25419e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RecentscreenViewModel f25420h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public k(RecentscreenViewModel recentscreenViewModel, Continuation continuation) {
        super(2, continuation);
        this.f25420h = recentscreenViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        k kVar = new k(this.f25420h, continuation);
        kVar.f25419e = obj;
        return kVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        k kVar = (k) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        kVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f25419e;
        RecentscreenViewModel recentscreenViewModel = this.f25420h;
        boolean z2 = false;
        recentscreenViewModel.H.setValue(Boxing.boxBoolean(num != null && num.intValue() == 1));
        if (gi.k.d(recentscreenViewModel.G.getValue(), Boxing.boxBoolean(true)) && gi.k.d(recentscreenViewModel.H.getValue(), Boxing.boxBoolean(true))) {
            z2 = true;
        }
        RecentscreenViewModel.a(recentscreenViewModel, z2);
        return mm.n.f17980a;
    }
}
