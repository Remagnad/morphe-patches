package ol;

import android.view.View;
import androidx.lifecycle.Lifecycle;
import com.honeyspace.common.data.PanelStateInfo;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.ui.common.entity.HoneyPot;
import gi.k;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f19499e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ c f19500h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(c cVar, Continuation continuation) {
        super(2, continuation);
        this.f19500h = cVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b bVar = new b(this.f19500h, continuation);
        bVar.f19499e = obj;
        return bVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        b bVar = (b) create((PanelStateInfo) obj, (Continuation) obj2);
        n nVar = n.f17980a;
        bVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        Lifecycle lifecycle;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        PanelStateInfo panelStateInfo = (PanelStateInfo) this.f19499e;
        if (panelStateInfo.getHoneyType() == HoneyType.MORETASKS) {
            int i6 = a.f19498a[panelStateInfo.getState().ordinal()];
            c cVar = this.f19500h;
            if (i6 == 1) {
                View anchorView = panelStateInfo.getAnchorView();
                if (anchorView == null) {
                    throw new IllegalStateException("anchorView required".toString());
                }
                Object extra = panelStateInfo.getExtra();
                k.k(extra, "null cannot be cast to non-null type com.honeyspace.ui.common.entity.HoneyPot");
                cVar.a(anchorView, (HoneyPot) extra);
            } else if (i6 == 2) {
                cVar.b();
            } else if (i6 == 3) {
                View anchorView2 = panelStateInfo.getAnchorView();
                HoneyPot honeyPot = (HoneyPot) panelStateInfo.getExtra();
                LogTagBuildersKt.info(cVar, "[NDEX] togglePanel - isNewDex(" + cVar.c() + ")");
                d dVar = cVar.f19505k;
                if (((dVar == null || (lifecycle = dVar.getLifecycle()) == null) ? null : lifecycle.getCurrentState()) == Lifecycle.State.RESUMED) {
                    cVar.b();
                } else if (anchorView2 != null) {
                    if (honeyPot == null) {
                        throw new IllegalStateException("Required value was null.".toString());
                    }
                    cVar.a(anchorView2, honeyPot);
                }
            } else if (i6 == 4) {
                View anchorView3 = panelStateInfo.getAnchorView();
                if (anchorView3 != null) {
                    d dVar2 = cVar.f19505k;
                    if (dVar2 != null) {
                        dVar2.f19509j = anchorView3;
                    }
                    if (dVar2 != null) {
                        dVar2.recreate();
                    }
                } else {
                    cVar.getClass();
                }
            }
        }
        return n.f17980a;
    }
}
