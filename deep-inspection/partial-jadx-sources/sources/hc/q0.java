package hc;

import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class q0 extends kotlin.jvm.internal.k implements um.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ fc.m f13439e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.z f13440h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ HotseatCellLayout f13441i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f13442j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public q0(fc.m mVar, kotlin.jvm.internal.z zVar, HotseatCellLayout hotseatCellLayout, int i6) {
        super(0);
        this.f13439e = mVar;
        this.f13440h = zVar;
        this.f13441i = hotseatCellLayout;
        this.f13442j = i6;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Object mo181invoke() {
        IconStyle iconStyle = (IconStyle) this.f13440h.f16619e;
        fc.m mVar = this.f13439e;
        mVar.getClass();
        gi.k.m(iconStyle, "<set-?>");
        mVar.f11011i = iconStyle;
        HotseatCellLayout hotseatCellLayout = this.f13441i;
        HotseatViewModel hotseatViewModel = hotseatCellLayout.f6964n;
        if (hotseatViewModel == null) {
            gi.k.Z("viewModel");
            throw null;
        }
        hotseatViewModel.e0(mVar);
        cn.g gVarZ0 = cn.m.z0(k9.a.B(hotseatCellLayout), fa.d.E);
        int i6 = this.f13442j;
        cn.f fVar = new cn.f(gVarZ0);
        while (fVar.hasNext()) {
            IconView iconView = (IconView) fVar.next();
            IconStyle iconStyle2 = iconView.getIconStyle();
            cn.f fVar2 = fVar;
            iconView.setIconStyle(iconStyle2.copy((32766 & 1) != 0 ? iconStyle2.iconSize : i6, (32766 & 2) != 0 ? iconStyle2.hideLabel : false, (32766 & 4) != 0 ? iconStyle2.orientation : 0, (32766 & 8) != 0 ? iconStyle2.maxLine : 0, (32766 & 16) != 0 ? iconStyle2.textColor : 0, (32766 & 32) != 0 ? iconStyle2.drawablePadding : 0, (32766 & 64) != 0 ? iconStyle2.textSize : 0.0f, (32766 & 128) != 0 ? iconStyle2.hideBadge : false, (32766 & 256) != 0 ? iconStyle2.shadowRadius : 0.0f, (32766 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? iconStyle2.shadowDx : 0.0f, (32766 & 1024) != 0 ? iconStyle2.shadowDy : 0.0f, (32766 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? iconStyle2.shadowColor : 0, (32766 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? iconStyle2.iconPadding : null, (32766 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? iconStyle2.adjustIconSize : false, (32766 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? iconStyle2.applyThemeLabel : false));
            HotseatViewModel hotseatViewModel2 = hotseatCellLayout.f6964n;
            if (hotseatViewModel2 == null) {
                gi.k.Z("viewModel");
                throw null;
            }
            fc.m mVar2 = (fc.m) hotseatViewModel2.K().getValue();
            IconStyle iconStyle3 = mVar2 != null ? mVar2.f11011i : null;
            if (iconStyle3 != null) {
                iconStyle3.setIconSize(iconView.iconSize());
            }
            iconView.setScaleX(1.0f);
            iconView.setScaleY(1.0f);
            fVar = fVar2;
        }
        h0 h0Var = hotseatCellLayout.f6962l;
        if (h0Var != null) {
            h0Var.q(mVar.f11011i);
            return mm.n.f17980a;
        }
        gi.k.Z("adapter");
        throw null;
    }
}
