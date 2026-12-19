package of;

import android.content.Context;
import android.view.View;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.widget.SpannableView;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Dispatchers;

/* JADX INFO: loaded from: classes2.dex */
public final class r0 extends kotlin.jvm.internal.k implements um.g {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WorkspaceCellLayout f19242e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SpannableView f19243h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ g0 f19244i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public r0(WorkspaceCellLayout workspaceCellLayout, SpannableView spannableView, g0 g0Var) {
        super(4);
        this.f19242e = workspaceCellLayout;
        this.f19243h = spannableView;
        this.f19244i = g0Var;
    }

    @Override // um.g
    public final Object invoke(Object obj, Object obj2, Object obj3, Object obj4) {
        int iIntValue = ((Number) obj).intValue();
        Context context = (Context) obj2;
        int iIntValue2 = ((Number) obj3).intValue();
        int iIntValue3 = ((Number) obj4).intValue();
        gi.k.m(context, "context");
        Object obj5 = this.f19243h;
        gi.k.k(obj5, "null cannot be cast to non-null type android.view.View");
        View view = (View) obj5;
        WorkspaceCellLayout workspaceCellLayout = this.f19242e;
        g0 g0Var = this.f19244i;
        CellLayout.LayoutParams layoutParamsCreateLayoutParams = workspaceCellLayout.createLayoutParams(view, g0Var.f19067a, g0Var.f19068b, iIntValue2, iIntValue3);
        WorkspaceCellLayout workspaceCellLayout2 = this.f19242e;
        workspaceCellLayout2.updateViewLayout(view, layoutParamsCreateLayoutParams);
        BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(workspaceCellLayout2), Dispatchers.getDefault(), null, new q0(this.f19242e, iIntValue, context, iIntValue2, iIntValue3, null), 2, null);
        return mm.n.f17980a;
    }
}
