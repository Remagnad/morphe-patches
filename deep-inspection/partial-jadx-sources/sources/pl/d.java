package pl;

import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.samsung.android.app.SemUiSupportService;
import com.sec.android.app.launcher.overlayapps.OverlayAppsService;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ OverlayAppsService f20411e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(OverlayAppsService overlayAppsService, Continuation continuation) {
        super(2, continuation);
        this.f20411e = overlayAppsService;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new d(this.f20411e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        d dVar = (d) create((n) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        dVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        SemUiSupportService semUiSupportService = this.f20411e;
        LogTagBuildersKt.info((LogTag) semUiSupportService, "close OverlayApps due to TaskBar Long click");
        semUiSupportService.stopSelf();
        return n.f17980a;
    }
}
