package eb;

import android.content.Context;
import android.util.Size;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.OpenFolderMode;
import com.honeyspace.ui.common.iconview.IconView;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class d3 extends n1 {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final hb.i0 f9334o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final IconView f9335p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final View f9336q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final String f9337r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final qh.a f9338s;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d3(Context context, ViewGroup viewGroup, hb.i0 i0Var, IconView iconView, View view) {
        super(context, viewGroup, i0Var, iconView, view);
        gi.k.m(context, "context");
        gi.k.m(viewGroup, "root");
        this.f9334o = i0Var;
        this.f9335p = iconView;
        this.f9336q = view;
        this.f9337r = "OpenPhonePopupFolderAnimator";
        this.f9338s = new qh.a();
    }

    @Override // eb.i1
    public final void a(HoneyState honeyState) {
        gi.k.m(honeyState, "honeyState");
        LogTagBuildersKt.info(this, "startProgress state: " + honeyState + " " + this.f9334o.d0());
        this.f9335p.setVisibility(4);
    }

    @Override // eb.i1
    public final void f(HoneyState honeyState) {
        gi.k.m(honeyState, "honeyState");
        LogTagBuildersKt.info(this, "endStateProgress state: " + honeyState + " " + this.f9334o.d0());
        if (!(honeyState instanceof OpenFolderMode)) {
            this.f9335p.setVisibility(0);
        }
        m();
        m1 m1Var = this.f9492m;
        if (m1Var == null || !m1Var.f9457g) {
            return;
        }
        l(m1Var.f9455e, false);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f9337r;
    }

    @Override // eb.n1
    public final FrameLayout.LayoutParams k(cb.h hVar) {
        cb.i iVar = hVar.f4426t;
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(iVar.d(), iVar.c());
        ViewGroup.LayoutParams layoutParams2 = this.f9336q.getLayoutParams();
        gi.k.k(layoutParams2, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams3 = (FrameLayout.LayoutParams) layoutParams2;
        int i6 = layoutParams3.topMargin;
        boolean z2 = hVar.f4421o;
        int i10 = z2 ? layoutParams3.rightMargin : layoutParams3.leftMargin;
        int i11 = z2 ? 0 : hVar.a().getInsetsIgnoreCutout().left;
        layoutParams.topMargin = i6;
        layoutParams.setMarginStart(i10 + i11);
        return layoutParams;
    }

    @Override // eb.n1
    public final void l(long j10, boolean z2) {
        int fraction;
        int width;
        hb.i0 i0Var = this.f9334o;
        cb.h hVar = i0Var.H;
        if (hVar != null) {
            IconView iconView = this.f9335p;
            int iconSize = iconView.getIconStyle().getIconSize();
            int[] iArr = new int[2];
            iconView.getLocationOnScreen(iArr);
            boolean z3 = (i0Var.f0() && !i0Var.S0()) || i0Var.P == 7;
            Context context = this.f9486e;
            boolean z9 = hVar.f4420n;
            if (z9) {
                fraction = (int) context.getResources().getFraction(R.fraction.multi_select_panel_top_margin_ratio, hVar.a().getHeight(), 1);
            } else {
                fraction = ((int) context.getResources().getFraction(R.fraction.multi_select_panel_top_margin_ratio, hVar.a().getHeight(), 1)) + ((int) context.getResources().getFraction(R.fraction.multi_select_panel_total_layout_height_ratio, hVar.a().getHeight(), 1));
            }
            qh.a aVar = this.f9338s;
            cb.i iVar = hVar.f4426t;
            b4 b4VarT = aVar.t(z9, new c4(iArr, new Size(iVar.f4428b, iVar.f4429c), new Size(iVar.d(), iVar.c()), hVar.a().getCutout(), this.f9335p, iVar.v(), iVar.w(), iconView.getResources().getDimensionPixelSize(R.dimen.popup_position_min_gap), hVar.f4421o, hVar.a().getInsetsIgnoreCutout(), fraction), z3, true);
            View view = this.f9336q;
            ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
            gi.k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
            FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
            boolean z10 = hVar.f4421o;
            if (z10) {
                layoutParams2.rightMargin = b4VarT.f9294b;
            } else {
                layoutParams2.leftMargin = b4VarT.f9294b;
            }
            layoutParams2.topMargin = b4VarT.f9293a;
            Size size = new Size(iVar.d(), iVar.c());
            ViewGroup.LayoutParams layoutParams3 = view.getLayoutParams();
            gi.k.k(layoutParams3, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
            FrameLayout.LayoutParams layoutParams4 = (FrameLayout.LayoutParams) layoutParams3;
            int i6 = layoutParams4.topMargin;
            if (z10) {
                width = (hVar.f4423q - size.getWidth()) - layoutParams4.rightMargin;
            } else {
                width = layoutParams4.leftMargin + hVar.a().getInsetsIgnoreCutout().left;
            }
            h(hVar, size, width, i6, iconSize, iArr, j10, z2);
        }
    }
}
