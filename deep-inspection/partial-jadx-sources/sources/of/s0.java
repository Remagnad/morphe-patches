package of;

import android.content.Context;
import android.view.View;
import android.view.ViewGroup;
import com.honeyspace.ui.common.CellLayout;
import com.honeyspace.ui.common.widget.SpannableView;
import com.honeyspace.ui.common.widget.WidgetSizeUtil;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;

/* JADX INFO: loaded from: classes2.dex */
public final class s0 extends kotlin.jvm.internal.k implements um.g {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ WorkspaceCellLayout f19254e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SpannableView f19255h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ g0 f19256i;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public s0(WorkspaceCellLayout workspaceCellLayout, SpannableView spannableView, g0 g0Var) {
        super(4);
        this.f19254e = workspaceCellLayout;
        this.f19255h = spannableView;
        this.f19256i = g0Var;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // um.g
    public final Object invoke(Object obj, Object obj2, Object obj3, Object obj4) {
        int iIntValue = ((Number) obj).intValue();
        Context context = (Context) obj2;
        int iIntValue2 = ((Number) obj3).intValue();
        int iIntValue3 = ((Number) obj4).intValue();
        gi.k.m(context, "context");
        WorkspaceCellLayout workspaceCellLayout = this.f19254e;
        SpannableView spannableView = this.f19255h;
        gi.k.k(spannableView, "null cannot be cast to non-null type android.view.View");
        View view = (View) spannableView;
        g0 g0Var = this.f19256i;
        CellLayout.LayoutParams layoutParamsCreateLayoutParams = workspaceCellLayout.createLayoutParams(view, g0Var.f19067a, g0Var.f19068b, iIntValue2, iIntValue3);
        if (spannableView.getView().getLayoutParams().width != ((ViewGroup.MarginLayoutParams) layoutParamsCreateLayoutParams).width || spannableView.getView().getLayoutParams().height != ((ViewGroup.MarginLayoutParams) layoutParamsCreateLayoutParams).height) {
            WorkspaceCellLayout workspaceCellLayout2 = this.f19254e;
            workspaceCellLayout2.updateViewLayout(view, layoutParamsCreateLayoutParams);
            workspaceCellLayout2.getWidgetSizeUtil().updateWidgetSizeRanges(iIntValue, context, iIntValue2, iIntValue3, (496 & 16) != 0 ? WidgetSizeUtil.Companion.getEMPTY_SIZE() : null, (496 & 32) != 0 ? Boolean.FALSE : null, (496 & 64) != 0 ? Boolean.FALSE : null, (496 & 128) != 0 ? Boolean.FALSE : null, (496 & 256) != 0 ? null : null);
        }
        return mm.n.f17980a;
    }
}
