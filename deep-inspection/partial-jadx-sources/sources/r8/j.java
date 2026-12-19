package r8;

import android.animation.Animator;
import android.content.SharedPreferences;
import android.graphics.PointF;
import android.view.View;
import androidx.lifecycle.MutableLiveData;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.AddWidgetMode;
import com.honeyspace.sdk.AppScreen;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.RecentScreen;
import com.honeyspace.sdk.SelectMode;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.databinding.MultiSelectPanelBinding;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.AppscreenViewModel;
import com.honeyspace.ui.honeypots.hotseat.presentation.HotseatCellLayout;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView;
import eb.m2;
import hc.h0;
import java.util.Stack;
import kotlin.jvm.internal.v;
import kotlin.jvm.internal.z;
import ra.g0;

/* JADX INFO: loaded from: classes.dex */
public final class j implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21357e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f21358h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f21359i;

    public /* synthetic */ j(int i6, Object obj, Object obj2) {
        this.f21357e = i6;
        this.f21358h = obj;
        this.f21359i = obj2;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        switch (this.f21357e) {
            case 0:
                gi.k.m(animator, "animator");
                return;
            case 1:
                gi.k.m(animator, "animator");
                return;
            case 2:
                gi.k.m(animator, "animator");
                return;
            case 3:
                gi.k.m(animator, "animator");
                return;
            case 4:
                gi.k.m(animator, "animator");
                return;
            case 5:
                gi.k.m(animator, "animator");
                ((v) this.f21358h).f16615e = true;
                HotseatCellLayout hotseatCellLayout = (HotseatCellLayout) this.f21359i;
                cn.f fVar = new cn.f(cn.m.z0(k9.a.B(hotseatCellLayout), fa.d.H));
                int i6 = 0;
                while (fVar.hasNext()) {
                    IconView iconView = (IconView) fVar.next();
                    int scaleX = (int) (iconView.getScaleX() * iconView.iconSize());
                    IconStyle iconStyle = iconView.getIconStyle();
                    iconView.setIconStyle(iconStyle.copy((32766 & 1) != 0 ? iconStyle.iconSize : scaleX, (32766 & 2) != 0 ? iconStyle.hideLabel : false, (32766 & 4) != 0 ? iconStyle.orientation : 0, (32766 & 8) != 0 ? iconStyle.maxLine : 0, (32766 & 16) != 0 ? iconStyle.textColor : 0, (32766 & 32) != 0 ? iconStyle.drawablePadding : 0, (32766 & 64) != 0 ? iconStyle.textSize : 0.0f, (32766 & 128) != 0 ? iconStyle.hideBadge : false, (32766 & 256) != 0 ? iconStyle.shadowRadius : 0.0f, (32766 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? iconStyle.shadowDx : 0.0f, (32766 & 1024) != 0 ? iconStyle.shadowDy : 0.0f, (32766 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? iconStyle.shadowColor : 0, (32766 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? iconStyle.iconPadding : null, (32766 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? iconStyle.adjustIconSize : false, (32766 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? iconStyle.applyThemeLabel : false));
                    iconView.setScaleX(1.0f);
                    iconView.setScaleY(1.0f);
                    i6 = scaleX;
                }
                HotseatViewModel hotseatViewModel = hotseatCellLayout.f6964n;
                if (hotseatViewModel == null) {
                    gi.k.Z("viewModel");
                    throw null;
                }
                fc.m mVar = (fc.m) hotseatViewModel.K().getValue();
                IconStyle iconStyle2 = mVar != null ? mVar.f11011i : null;
                if (iconStyle2 != null) {
                    iconStyle2.setIconSize(i6);
                }
                h0 h0Var = hotseatCellLayout.f6962l;
                if (h0Var == null) {
                    gi.k.Z("adapter");
                    throw null;
                }
                HotseatViewModel hotseatViewModel2 = hotseatCellLayout.f6964n;
                if (hotseatViewModel2 == null) {
                    gi.k.Z("viewModel");
                    throw null;
                }
                fc.m mVar2 = (fc.m) hotseatViewModel2.K().getValue();
                IconStyle iconStyle3 = mVar2 != null ? mVar2.f11011i : null;
                gi.k.j(iconStyle3);
                h0Var.q(iconStyle3);
                return;
            case 6:
                gi.k.m(animator, "animator");
                return;
            case 7:
                gi.k.m(animator, "animator");
                return;
            case 8:
                gi.k.m(animator, "animator");
                return;
            default:
                gi.k.m(animator, "animator");
                return;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        HoneyState honeyState;
        Honey child;
        int i6 = this.f21357e;
        Object obj = this.f21359i;
        Object obj2 = this.f21358h;
        switch (i6) {
            case 0:
                gi.k.m(animator, "animator");
                n nVar = (n) obj2;
                HoneyScreen.Name name = (HoneyScreen.Name) obj;
                LogTagBuildersKt.info(nVar, "gotoScreenWithAnimation not shouldOpen doOnEnd: " + name);
                nVar.a(name, true);
                nVar.f21383t = false;
                o oVar = nVar.f21374k;
                oVar.f21388c = null;
                oVar.f21389d = null;
                Stack stack = nVar.f21372i;
                if (!stack.isEmpty()) {
                    ((HoneyScreen) stack.peek()).onCancelScreenAnimation();
                }
                break;
            case 1:
                gi.k.m(animator, "animator");
                break;
            case 2:
                gi.k.m(animator, "animator");
                g0 g0Var = (g0) obj2;
                ra.h hVar = g0Var.f21498v;
                if (!(hVar != null && hVar.f21505d) || hVar == null || (honeyState = hVar.f21503b) == null) {
                    honeyState = (HoneyState) ((z) obj).f16619e;
                }
                LogTagBuildersKt.info(g0Var, "doOnEnd " + honeyState);
                g0Var.doOnStateChangeEnd(honeyState);
                HoneyState honeyState2 = g0Var.f21494r;
                if ((honeyState2 instanceof AddWidgetMode) && !gi.k.d(honeyState2, honeyState) && (child = g0Var.getChild(HoneyType.WIDGETLIST.getType())) != null) {
                    HoneyPot.removeHoney$default(g0Var, child, false, 2, null);
                }
                g0Var.setCurrentHoneyState(honeyState);
                AppscreenViewModel appscreenViewModelG = g0Var.g();
                appscreenViewModelG.getClass();
                if (gi.k.d(honeyState, AppScreen.Normal.INSTANCE)) {
                    appscreenViewModelG.f6738u.setValue(Float.valueOf(1.0f));
                } else {
                    boolean zD = gi.k.d(honeyState, AppScreen.OpenFolder.INSTANCE);
                    MutableLiveData mutableLiveData = appscreenViewModelG.f6730m;
                    if (zD) {
                        mutableLiveData.setValue(Boolean.FALSE);
                    } else if (gi.k.d(honeyState, AppScreen.Drag.INSTANCE)) {
                        mutableLiveData.setValue(Boolean.FALSE);
                        SharedPreferences sharedPreferences = appscreenViewModelG.f6724e.getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0);
                        int i10 = sharedPreferences.getInt("appscreen_drag_guide_tip_count", 0);
                        if (i10 < 3) {
                            sharedPreferences.edit().putInt("appscreen_drag_guide_tip_count", i10 + 1).apply();
                        }
                    } else if (gi.k.d(honeyState, AppScreen.Grid.INSTANCE) || gi.k.d(honeyState, AppScreen.Select.INSTANCE) || gi.k.d(honeyState, AppScreen.PopupFolderSelect.INSTANCE)) {
                        mutableLiveData.setValue(Boolean.FALSE);
                    }
                }
                if (!(g0Var.getCurrentChangeState() instanceof SelectMode)) {
                    MultiSelectPanelBinding multiSelectPanelBinding = g0Var.A;
                    if (multiSelectPanelBinding != null) {
                        g0Var.e().destroy();
                        View view = g0Var.getView();
                        View root = multiSelectPanelBinding.getRoot();
                        gi.k.l(root, "it.root");
                        ViewExtensionKt.removeView(view, root);
                    }
                    g0Var.A = null;
                }
                if (!gi.k.d(g0Var.f21494r, AppScreen.CleanUp.INSTANCE)) {
                    oa.i iVar = g0Var.B;
                    if (iVar != null) {
                        View view2 = g0Var.getView();
                        View root2 = iVar.getRoot();
                        gi.k.l(root2, "it.root");
                        ViewExtensionKt.removeView(view2, root2);
                    }
                    g0Var.B = null;
                }
                if (!gi.k.d(g0Var.f21494r, AppScreen.Drag.INSTANCE)) {
                    oa.m mVar = g0Var.C;
                    if (mVar != null) {
                        View view3 = g0Var.getView();
                        View root3 = mVar.getRoot();
                        gi.k.l(root3, "it.root");
                        ViewExtensionKt.removeView(view3, root3);
                    }
                    oa.k kVar = g0Var.D;
                    if (kVar != null) {
                        View view4 = g0Var.getView();
                        View root4 = kVar.getRoot();
                        gi.k.l(root4, "it.root");
                        ViewExtensionKt.removeView(view4, root4);
                    }
                    g0Var.C = null;
                    g0Var.D = null;
                }
                g0Var.f21498v = null;
                if (g0Var.getBackgroundManager().useHomeUpDimOrBlurFactor() && (g0Var.getCurrentChangeState() instanceof AppScreen.Normal) && g0Var.getHoneyScreenManager().getCurrentHoneyScreen() == HoneyScreen.Name.APPS) {
                    g0Var.getBackgroundManager().checkAndUpdateBackgroundEffect(ContextExtensionKt.getHomeContext(g0Var.getContext()).getResources(), ContextExtensionKt.getHomeContext(g0Var.getContext()).hashCode(), g0Var.getCurrentChangeState(), false);
                }
                break;
            case 3:
                gi.k.m(animator, "animator");
                m2 m2Var = (m2) obj2;
                LogTagBuildersKt.info(m2Var, "icon remove anim ended " + m2Var.f9458e.d0());
                ((um.a) obj).mo181invoke();
                m2Var.f9471t = null;
                break;
            case 4:
                gi.k.m(animator, "animator");
                int i11 = HotseatCellLayout.w;
                ((HotseatCellLayout) obj2).z();
                um.a aVar = (um.a) obj;
                if (aVar != null) {
                    aVar.mo181invoke();
                }
                break;
            case 5:
                gi.k.m(animator, "animator");
                break;
            case 6:
                gi.k.m(animator, "animator");
                vc.i iVar2 = (vc.i) obj2;
                HoneyState honeyState3 = (HoneyState) obj;
                if (gi.k.d(honeyState3, RecentScreen.NormalLand.INSTANCE)) {
                    honeyState3 = RecentScreen.Normal.INSTANCE;
                }
                iVar2.setCurrentHoneyState(honeyState3);
                break;
            case 7:
                gi.k.m(animator, "animator");
                ((fd.k) obj2).f11082e.y((HoneyState) obj, 1.0f);
                break;
            case 8:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                yi.i iVar3 = (yi.i) obj2;
                HoneyState honeyState4 = (HoneyState) obj;
                iVar3.doOnStateChangeEnd(honeyState4);
                if (!gi.k.d(honeyState4, yi.i.E)) {
                    iVar3.G().dismiss();
                }
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        switch (this.f21357e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            case 1:
                gi.k.m(animator, "animator");
                break;
            case 2:
                gi.k.m(animator, "animator");
                break;
            case 3:
                gi.k.m(animator, "animator");
                break;
            case 4:
                gi.k.m(animator, "animator");
                break;
            case 5:
                gi.k.m(animator, "animator");
                break;
            case 6:
                gi.k.m(animator, "animator");
                break;
            case 7:
                gi.k.m(animator, "animator");
                break;
            case 8:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        int i6 = this.f21357e;
        Object obj = this.f21358h;
        Object obj2 = this.f21359i;
        switch (i6) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            case 1:
                gi.k.m(animator, "animator");
                int[] iArr = new int[2];
                ((View) obj2).getLocationOnScreen(iArr);
                ((PointF) obj).set(iArr[0], iArr[1]);
                break;
            case 2:
                gi.k.m(animator, "animator");
                break;
            case 3:
                gi.k.m(animator, "animator");
                break;
            case 4:
                gi.k.m(animator, "animator");
                break;
            case 5:
                gi.k.m(animator, "animator");
                break;
            case 6:
                gi.k.m(animator, "animator");
                break;
            case 7:
                gi.k.m(animator, "animator");
                break;
            case 8:
                gi.k.m(animator, "animator");
                WorkspaceFastRecyclerView workspaceFastRecyclerView = (WorkspaceFastRecyclerView) obj;
                LogTagBuildersKt.info(workspaceFastRecyclerView, "startDeletePageAnimation");
                ((View) obj2).setVisibility(4);
                workspaceFastRecyclerView.getWorkspaceFRVModel().w = true;
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }
}
