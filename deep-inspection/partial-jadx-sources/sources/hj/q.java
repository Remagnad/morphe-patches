package hj;

import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.presentation.AppsEdgeRecyclerView;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class q extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f13789e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ z f13790h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ej.a f13791i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q(z zVar, ej.a aVar, Continuation continuation) {
        super(2, continuation);
        this.f13790h = zVar;
        this.f13791i = aVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        q qVar = new q(this.f13790h, this.f13791i, continuation);
        qVar.f13789e = obj;
        return qVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        q qVar = (q) create((ni.b) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        qVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        AppsEdgeRecyclerView appsEdgeRecyclerView;
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        ni.b bVar = (ni.b) this.f13789e;
        z zVar = this.f13790h;
        LogTagBuildersKt.info(zVar, "change item height/width " + bVar);
        z.e(zVar, false);
        ej.a aVar = this.f13791i;
        int childCount = aVar.f9858q.getChildCount();
        int i6 = 0;
        while (true) {
            appsEdgeRecyclerView = aVar.f9858q;
            if (i6 >= childCount) {
                break;
            }
            View viewE = appsEdgeRecyclerView.e(i6);
            if (viewE != null) {
                viewE.getLayoutParams().height = bVar.f18218b;
            }
            i6++;
        }
        appsEdgeRecyclerView.requestLayout();
        AppsEdgeRecyclerView appsEdgeRecyclerView2 = aVar.f9854m;
        int childCount2 = appsEdgeRecyclerView2.getChildCount();
        for (int i10 = 0; i10 < childCount2; i10++) {
            View viewE2 = appsEdgeRecyclerView2.e(i10);
            if (viewE2 != null) {
                viewE2.getLayoutParams().height = bVar.f18218b;
            }
        }
        appsEdgeRecyclerView2.requestLayout();
        if (!zVar.f13826j && gi.k.d(zVar.f13824h.G.getValue(), Boxing.boxBoolean(true)) && gi.k.f12239i > 0) {
            appsEdgeRecyclerView.getLayoutParams().height = zVar.f13824h.m(gi.k.f12239i) * bVar.f18218b;
        }
        return mm.n.f17980a;
    }
}
