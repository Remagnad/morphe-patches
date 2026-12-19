package pl;

import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.sec.android.app.launcher.overlayapps.OverlayAppsService;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class e extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ OverlayAppsService f20412e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e(OverlayAppsService overlayAppsService, Continuation continuation) {
        super(2, continuation);
        this.f20412e = overlayAppsService;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new e(this.f20412e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        e eVar = (e) create((n) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        eVar.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Type inference failed for: r1v1, types: [android.app.Service, com.honeyspace.common.log.LogTag, com.sec.android.app.launcher.overlayapps.OverlayAppsService] */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        ?? r10 = this.f20412e;
        if (r10.f8172r == 1) {
            LogTagBuildersKt.info((LogTag) r10, "close OverlayApps due to TaskBar open folder");
            r10.stopSelf();
        }
        return n.f17980a;
    }
}
