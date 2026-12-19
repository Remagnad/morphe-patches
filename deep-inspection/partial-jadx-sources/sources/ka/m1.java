package ka;

import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistFastRecyclerView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class m1 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f16304e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ y1 f16305h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m1(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16305h = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        m1 m1Var = new m1(this.f16305h, continuation);
        m1Var.f16304e = obj;
        return m1Var;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        m1 m1Var = (m1) create((String) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        m1Var.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        String str = (String) this.f16304e;
        boolean zD = gi.k.d(str, SharedDataConstants.SAVE_GRID_CHANGE);
        y1 y1Var = this.f16305h;
        if (zD) {
            y1Var.h().w0();
            ga.c cVar = y1Var.f16424v;
            if (cVar == null) {
                gi.k.Z("applistContainerBinding");
                throw null;
            }
            cVar.f12092h.updateSyncOnGuideAfterPagedAdded();
        } else if (gi.k.d(str, SharedDataConstants.CANCEL_GRID_CHANGE)) {
            y1Var.h().s();
        } else {
            y1.e(y1Var, str);
        }
        if (y1Var.isScrolling()) {
            ApplistFastRecyclerView applistFastRecyclerView = y1Var.A;
            if (applistFastRecyclerView == null) {
                gi.k.Z("applistFastRecyclerView");
                throw null;
            }
            applistFastRecyclerView.cancelScroll();
        }
        return mm.n.f17980a;
    }
}
