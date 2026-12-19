package hj;

import android.view.View;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class l extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13758e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ z f13759h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public l(z zVar, Continuation continuation) {
        super(2, continuation);
        this.f13759h = zVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        l lVar = new l(this.f13759h, continuation);
        lVar.f13758e = obj;
        return lVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        l lVar = (l) create((View) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        lVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        View view = (View) this.f13758e;
        z zVar = this.f13759h;
        c0 c0Var = zVar.f13832p;
        if (c0Var == null) {
            gi.k.Z("dragOperator");
            throw null;
        }
        AppsEdgeViewModel appsEdgeViewModel = zVar.f13824h;
        appsEdgeViewModel.getClass();
        c0Var.j(view, appsEdgeViewModel.f7775o.a(null, false));
        return mm.n.f17980a;
    }
}
