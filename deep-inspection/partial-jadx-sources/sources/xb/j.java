package xb;

import android.view.View;
import com.honeyspace.common.utils.SemBlurInfoWrapper;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.databinding.MultiSelectPanelBinding;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ MultiSelectPanelBinding f25335e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ m0 f25336h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(MultiSelectPanelBinding multiSelectPanelBinding, m0 m0Var) {
        super(1);
        this.f25335e = multiSelectPanelBinding;
        this.f25336h = m0Var;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        Float f10 = (Float) obj;
        SemBlurInfoWrapper semBlurInfoWrapper = SemBlurInfoWrapper.INSTANCE;
        View root = this.f25335e.getRoot();
        gi.k.l(root, "root");
        m0 m0Var = this.f25336h;
        float integer = m0Var.getContext().getResources().getInteger(R.integer.homescreen_multi_select_panel_blur_radius);
        gi.k.l(f10, "it");
        semBlurInfoWrapper.setSemBlurInfo(root, 0, (88 & 4) != 0 ? null : Integer.valueOf((int) (f10.floatValue() * integer)), (88 & 8) != 0 ? null : null, (88 & 16) != 0 ? null : null, (88 & 32) != 0 ? null : null, (88 & 64) != 0 ? null : Float.valueOf(m0Var.getContext().getResources().getDimensionPixelSize(ModelFeature.Companion.isTabletModel() ? R.dimen.multi_select_panel_drawable_radius_tablet : R.dimen.multi_select_panel_drawable_radius)));
        return mm.n.f17980a;
    }
}
