package pl;

import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.Honey;
import com.sec.android.app.launcher.overlayapps.OverlayAppsService;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f20413e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ OverlayAppsService f20414h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(OverlayAppsService overlayAppsService, Continuation continuation) {
        super(2, continuation);
        this.f20414h = overlayAppsService;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        f fVar = new f(this.f20414h, continuation);
        fVar.f20413e = ((Number) obj).intValue();
        return fVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        f fVar = (f) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        n nVar = n.f17980a;
        fVar.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0031  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        boolean z2;
        Honey honey;
        View view;
        View view2;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f20413e;
        OverlayAppsService overlayAppsService = this.f20414h;
        LogTagBuildersKt.info(overlayAppsService, "change overlayApps view visible");
        int i10 = OverlayAppsService.w;
        overlayAppsService.getClass();
        boolean z3 = i6 != 0;
        Honey honey2 = overlayAppsService.f8169o;
        if (honey2 != null && (view2 = honey2.getView()) != null) {
            z2 = z3 == (view2.getVisibility() == 0);
        }
        if (!z2 && (honey = overlayAppsService.f8169o) != null && (view = honey.getView()) != null) {
            view.setVisibility(z3 ? 0 : 8);
        }
        return n.f17980a;
    }
}
