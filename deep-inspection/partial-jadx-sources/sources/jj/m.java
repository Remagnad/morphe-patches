package jj;

import android.content.Context;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import com.sec.android.app.launcher.R;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.Boxing;
import kotlin.coroutines.jvm.internal.SuspendLambda;

/* JADX INFO: loaded from: classes2.dex */
public final class m extends SuspendLambda implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public /* synthetic */ Object f15680e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AppsEdgeViewModel f15681h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(AppsEdgeViewModel appsEdgeViewModel, Continuation continuation) {
        super(2, continuation);
        this.f15681h = appsEdgeViewModel;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation create(Object obj, Continuation continuation) {
        m mVar = new m(this.f15681h, continuation);
        mVar.f15680e = obj;
        return mVar;
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        m mVar = (m) create((Integer) obj, (Continuation) obj2);
        mm.n nVar = mm.n.f17980a;
        mVar.invokeSuspend(nVar);
        return nVar;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Object invokeSuspend(Object obj) {
        IntrinsicsKt.getCOROUTINE_SUSPENDED();
        uh.a.l0(obj);
        Integer num = (Integer) this.f15680e;
        AppsEdgeViewModel appsEdgeViewModel = this.f15681h;
        LogTagBuildersKt.info(appsEdgeViewModel, "change show label : " + num);
        boolean z2 = false;
        appsEdgeViewModel.w.setValue(AppsEdgeViewModel.f(appsEdgeViewModel, 0, num == null || num.intValue() != 1, 0, 0.0f, 29));
        appsEdgeViewModel.H.setValue(Boxing.boxBoolean(num != null && num.intValue() == 1));
        if (num != null && num.intValue() == 1) {
            z2 = true;
        }
        Context context = appsEdgeViewModel.f7767e;
        appsEdgeViewModel.B.setValue(Integer.valueOf(z2 ? context.getResources().getDimensionPixelSize(R.dimen.edge_panel_margin_top_show_label) : context.getResources().getDimensionPixelSize(R.dimen.edge_panel_margin_top)));
        appsEdgeViewModel.z();
        return mm.n.f17980a;
    }
}
