package ql;

import android.view.View;
import androidx.lifecycle.Lifecycle;
import com.honeyspace.common.data.PanelStateInfo;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyType;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import mm.n;
import um.e;

/* JADX INFO: loaded from: classes2.dex */
public final class b extends SuspendLambda implements e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f21025e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ c f21026h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(c cVar, Continuation continuation) {
        super(2, continuation);
        this.f21026h = cVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        b bVar = new b(this.f21026h, continuation);
        bVar.f21025e = obj;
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
        PanelStateInfo panelStateInfo = (PanelStateInfo) this.f21025e;
        if (panelStateInfo.getHoneyType() == HoneyType.PREVIEW_WINDOW) {
            int i6 = a.f21024a[panelStateInfo.getState().ordinal()];
            c cVar = this.f21026h;
            if (i6 == 1) {
                View anchorView = panelStateInfo.getAnchorView();
                if (anchorView == null) {
                    throw new IllegalStateException("anchorView required".toString());
                }
                cVar.a(anchorView);
            } else if (i6 != 2) {
                Lifecycle.State currentState = null;
                View view = null;
                currentState = null;
                if (i6 == 3) {
                    View anchorView2 = panelStateInfo.getAnchorView();
                    if (anchorView2 == null) {
                        throw new IllegalStateException("anchorView required".toString());
                    }
                    LogTagBuildersKt.info(cVar, "[NDEX] togglePanel - isNewDex(" + cVar.e() + ")");
                    d dVar = cVar.f21031k;
                    if (dVar != null && (lifecycle = dVar.getLifecycle()) != null) {
                        currentState = lifecycle.getCurrentState();
                    }
                    if (currentState == Lifecycle.State.RESUMED) {
                        cVar.c(anchorView2);
                    } else {
                        cVar.a(anchorView2);
                    }
                } else if (i6 == 4) {
                    View anchorView3 = panelStateInfo.getAnchorView();
                    if (anchorView3 == null) {
                        d dVar2 = cVar.f21031k;
                        if (dVar2 != null) {
                            view = dVar2.f21034i;
                        }
                    } else {
                        view = anchorView3;
                    }
                    if (view != null) {
                        d dVar3 = cVar.f21031k;
                        if (dVar3 != null) {
                            dVar3.f21034i = view;
                        }
                        if (dVar3 != null) {
                            dVar3.recreate();
                        }
                    } else {
                        cVar.getClass();
                    }
                }
            } else {
                cVar.c(panelStateInfo.getAnchorView());
            }
        }
        return n.f17980a;
    }
}
