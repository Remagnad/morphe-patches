package pc;

import android.content.Intent;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.overlayapps.viewmodel.OverlayAppsViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends SuspendLambda implements e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19960e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ OverlayAppsViewModel f19961h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public a(OverlayAppsViewModel overlayAppsViewModel, Continuation continuation) {
        super(2, continuation);
        this.f19961h = overlayAppsViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        a aVar = new a(this.f19961h, continuation);
        aVar.f19960e = obj;
        return aVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        a aVar = (a) create((Intent) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        aVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        String str = "broadcastDispatcher " + ((Intent) this.f19960e).getAction();
        OverlayAppsViewModel overlayAppsViewModel = this.f19961h;
        LogTagBuildersKt.info(overlayAppsViewModel, str);
        if (overlayAppsViewModel.f7057q == 1) {
            overlayAppsViewModel.f7051k.setValue(Boolean.TRUE);
        }
        return n.f17980a;
    }
}
