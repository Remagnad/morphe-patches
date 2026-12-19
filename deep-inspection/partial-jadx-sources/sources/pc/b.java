package pc;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.overlayapps.viewmodel.OverlayAppsViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ int f19962e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ OverlayAppsViewModel f19963h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(OverlayAppsViewModel overlayAppsViewModel, Continuation continuation) {
        super(2, continuation);
        this.f19963h = overlayAppsViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b bVar = new b(this.f19963h, continuation);
        bVar.f19962e = ((Number) obj).intValue();
        return bVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        b bVar = (b) create(Integer.valueOf(((Number) obj).intValue()), (Continuation) obj2);
        n nVar = n.f17980a;
        bVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        int i6 = this.f19962e;
        OverlayAppsViewModel overlayAppsViewModel = this.f19963h;
        LogTagBuildersKt.info(overlayAppsViewModel, "unlockPageState =" + i6);
        overlayAppsViewModel.f7057q = i6;
        return n.f17980a;
    }
}
