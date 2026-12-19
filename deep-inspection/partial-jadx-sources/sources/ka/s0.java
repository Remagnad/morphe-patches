package ka;

import androidx.recyclerview.widget.t2;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.honeypots.applist.presentation.ApplistFastRecyclerView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class s0 extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ y1 f16362e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s0(y1 y1Var, Continuation continuation) {
        super(2, continuation);
        this.f16362e = y1Var;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        return new s0(this.f16362e, continuation);
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        s0 s0Var = (s0) create((mm.n) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        s0Var.invokeSuspend(nVar);
        return nVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        y1 y1Var = this.f16362e;
        ApplistFastRecyclerView applistFastRecyclerView = y1Var.A;
        if (applistFastRecyclerView == null) {
            gi.k.Z("applistFastRecyclerView");
            throw null;
        }
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter = applistFastRecyclerView.getAdapter();
        if (adapter != null) {
            adapter.updateItemAccessibility(0);
        }
        ApplistFastRecyclerView applistFastRecyclerView2 = y1Var.A;
        if (applistFastRecyclerView2 == null) {
            gi.k.Z("applistFastRecyclerView");
            throw null;
        }
        applistFastRecyclerView2.getFrViewModel().updateIndicatorAccessibility(0);
        ApplistFastRecyclerView applistFastRecyclerView3 = y1Var.A;
        if (applistFastRecyclerView3 == null) {
            gi.k.Z("applistFastRecyclerView");
            throw null;
        }
        FastRecyclerView.FastRecyclerViewAdapter<t2> adapter2 = applistFastRecyclerView3.getAdapter();
        if (adapter2 != null) {
            adapter2.updateItemForKeyboard(16);
        }
        if (((Boolean) y1Var.h().N0.getValue()).booleanValue()) {
            ga.c cVar = y1Var.f16424v;
            if (cVar == null) {
                gi.k.Z("applistContainerBinding");
                throw null;
            }
            cVar.f12094j.f12100e.setImportantForAccessibility(0);
        }
        return mm.n.f17980a;
    }
}
