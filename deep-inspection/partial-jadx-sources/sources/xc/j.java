package xc;

import com.honeyspace.sdk.source.HomeUpDataSource;
import com.honeyspace.ui.honeypots.recentscreen.viewmodel.RecentscreenViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f25417e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ RecentscreenViewModel f25418h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(RecentscreenViewModel recentscreenViewModel, Continuation continuation) {
        super(2, continuation);
        this.f25418h = recentscreenViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        j jVar = new j(this.f25418h, continuation);
        jVar.f25417e = obj;
        return jVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        j jVar = (j) create((HomeUpDataSource.HomeUpFeature) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        jVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        HomeUpDataSource.HomeUpFeature homeUpFeature = (HomeUpDataSource.HomeUpFeature) this.f25417e;
        RecentscreenViewModel recentscreenViewModel = this.f25418h;
        recentscreenViewModel.F.setValue(Boxing.boxBoolean(homeUpFeature.getEnabled()));
        RecentscreenViewModel.a(recentscreenViewModel, gi.k.d(recentscreenViewModel.G.getValue(), Boxing.boxBoolean(true)) && gi.k.d(recentscreenViewModel.H.getValue(), Boxing.boxBoolean(true)));
        return mm.n.f17980a;
    }
}
