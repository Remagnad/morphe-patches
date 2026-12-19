package pc;

import com.honeyspace.common.utils.OverlayAppsHelper;
import com.honeyspace.ui.honeypots.overlayapps.viewmodel.OverlayAppsViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends SuspendLambda implements e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19964e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ OverlayAppsViewModel f19965h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c(OverlayAppsViewModel overlayAppsViewModel, Continuation continuation) {
        super(2, continuation);
        this.f19965h = overlayAppsViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        c cVar = new c(this.f19965h, continuation);
        cVar.f19964e = obj;
        return cVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        c cVar = (c) create((OverlayAppsHelper.SaLoggingInfo) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        cVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        OverlayAppsHelper.SaLoggingInfo saLoggingInfo = (OverlayAppsHelper.SaLoggingInfo) this.f19964e;
        OverlayAppsViewModel overlayAppsViewModel = this.f19965h;
        overlayAppsViewModel.f7049i.insertEventLog(overlayAppsViewModel.f7047e, saLoggingInfo.getScreenId(), saLoggingInfo.getEventId(), saLoggingInfo.getLongValue(), saLoggingInfo.getStringValue(), saLoggingInfo.getDimension());
        return n.f17980a;
    }
}
