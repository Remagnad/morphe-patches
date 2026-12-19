package eb;

import android.content.Context;
import android.util.Size;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderFRView;

/* JADX INFO: loaded from: classes2.dex */
public class x2 extends n1 {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final hb.i0 f9635o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final IconView f9636p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final String f9637q;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x2(Context context, ViewGroup viewGroup, hb.i0 i0Var, IconView iconView, OpenFolderFRView openFolderFRView) {
        super(context, viewGroup, i0Var, iconView, openFolderFRView);
        gi.k.m(context, "context");
        gi.k.m(viewGroup, "root");
        gi.k.m(i0Var, "viewModel");
        this.f9635o = i0Var;
        this.f9636p = iconView;
        this.f9637q = "OpenFullFolderAnimator";
    }

    @Override // eb.i1
    public void a(HoneyState honeyState) {
        gi.k.m(honeyState, "honeyState");
        hb.i0 i0Var = this.f9635o;
        LogTagBuildersKt.info(this, "startProgress state: " + honeyState + " " + i0Var.d0());
        if (i0Var.f0() || gi.k.d(honeyState, HomeScreen.Transition.INSTANCE)) {
            return;
        }
        this.f9636p.setVisibility(4);
    }

    @Override // eb.i1
    public void f(HoneyState honeyState) {
        gi.k.m(honeyState, "honeyState");
        hb.i0 i0Var = this.f9635o;
        LogTagBuildersKt.info(this, "endStateProgress state: " + honeyState + " " + i0Var.d0());
        if (!i0Var.f0() && !gi.k.d(honeyState, HomeScreen.Transition.INSTANCE)) {
            this.f9636p.setVisibility(0);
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
        return this.f9637q;
    }

    @Override // eb.n1
    public final FrameLayout.LayoutParams k(cb.h hVar) {
        cb.i iVar = hVar.f4426t;
        int iK = iVar.k();
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(iK, iVar.f());
        layoutParams.topMargin = iVar.h();
        layoutParams.setMarginStart(((iVar.f4428b - iK) / 2) + (hVar.f4421o ? hVar.a().getInsetsIgnoreCutout().right : hVar.a().getInsetsIgnoreCutout().left));
        return layoutParams;
    }

    @Override // eb.n1
    public final void l(long j10, boolean z2) {
        cb.h hVar = this.f9635o.H;
        if (hVar != null) {
            int[] iArr = new int[2];
            IconView iconView = this.f9636p;
            iconView.getLocationOnScreen(iArr);
            int iconSize = iconView.getIconStyle().getIconSize();
            cb.i iVar = hVar.f4426t;
            Size size = new Size(iVar.k(), iVar.f());
            h(hVar, size, ((iVar.f4428b - size.getWidth()) / 2) + hVar.a().getInsetsIgnoreCutout().left, iVar.h(), iconSize, iArr, j10, z2);
        }
    }
}
