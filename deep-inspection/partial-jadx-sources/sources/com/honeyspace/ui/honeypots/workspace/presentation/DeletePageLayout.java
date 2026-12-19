package com.honeyspace.ui.honeypots.workspace.presentation;

import android.animation.ObjectAnimator;
import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewParent;
import android.widget.FrameLayout;
import cn.e;
import cn.i;
import cn.m;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.BooleanExtensionKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import gi.k;
import jc.c0;
import jf.q;
import kotlinx.coroutines.flow.FlowKt;
import mm.j;
import of.c;
import of.d;
import of.f;
import of.g;
import um.a;
import y0.e1;

/* JADX INFO: loaded from: classes2.dex */
public final class DeletePageLayout extends FrameLayout implements LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f7446e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final j f7447h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final j f7448i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final j f7449j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final j f7450k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final j f7451l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final j f7452m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f7453n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public float f7454o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public ObjectAnimator f7455p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public DeletePageLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f7446e = "DeletePageLayout";
        this.f7447h = k.G(new d(this, 1));
        this.f7448i = k.G(new d(this, 3));
        this.f7449j = k.G(new d(this, 2));
        this.f7450k = k.G(new d(this, 6));
        this.f7451l = k.G(new d(this, 5));
        this.f7452m = k.G(new d(this, 4));
        this.f7453n = -1;
        this.f7455p = new ObjectAnimator();
        setOnClickListener(new v1.d(22, this, context));
    }

    /* JADX WARN: Code duplicated, block: B:34:0x0089  */
    /* JADX WARN: Multi-variable type inference failed */
    public static void a(DeletePageLayout deletePageLayout, Context context, View view) {
        boolean z2;
        a aVar;
        k.m(deletePageLayout, "this$0");
        k.m(context, "$context");
        int pageId = deletePageLayout.getPageId();
        WorkspaceViewModel viewModel = deletePageLayout.getViewModel();
        LogTagBuildersKt.info(deletePageLayout, "click delete page button, pageId = " + pageId + ", space = " + (viewModel != null ? viewModel.B1 : null));
        WorkspaceFastRecyclerViewModel frvModel = deletePageLayout.getFrvModel();
        int i6 = 0;
        if (((frvModel == null || frvModel.w) ? false : true) != true) {
            LogTagBuildersKt.info(deletePageLayout, "deletePage, skip due to running AddDeleteAnimation");
            return;
        }
        if ((deletePageLayout.getAlpha() == 0.0f) == true) {
            LogTagBuildersKt.info(deletePageLayout, "deletePage, skip due to invisible");
            WorkspaceViewModel viewModel2 = deletePageLayout.getViewModel();
            if (viewModel2 == null || (aVar = viewModel2.R1) == null) {
                return;
            }
            aVar.mo181invoke();
            return;
        }
        WorkspaceViewModel viewModel3 = deletePageLayout.getViewModel();
        if (viewModel3 != null) {
            z2 = (viewModel3.f7603o.isHomeOnlySpace() && viewModel3.K(deletePageLayout.getPageId())) == true ? false : true;
        }
        if (!z2) {
            LogTagBuildersKt.info(deletePageLayout, "deletePage, skip due to existing item on HomeOnly");
            return;
        }
        VibratorUtil vibratorUtil = deletePageLayout.getVibratorUtil();
        if (vibratorUtil != null) {
            k.l(view, "view");
            vibratorUtil.performHapticFeedback(view, VibratorUtil.Companion.getVIBRATION_DELETE_PAGE());
        }
        WorkspaceViewModel viewModel4 = deletePageLayout.getViewModel();
        if (viewModel4 != null) {
            pf.k.e(viewModel4.e0(), SALogging.Constants.Screen.HOME_PAGE_EDIT, SALogging.Constants.Event.EDIT_REMOVE_PAGE, BooleanExtensionKt.m62else(BooleanExtensionKt.then(viewModel4.K(deletePageLayout.getPageId()), new c(context, deletePageLayout, viewModel4)), new d(deletePageLayout, i6)) ? 1L : 0L, null, null, 24);
        }
    }

    public static final void g(DeletePageLayout deletePageLayout) {
        int iS;
        WorkspaceFastRecyclerViewModel frvModel = deletePageLayout.getFrvModel();
        if (frvModel != null) {
            iS = ((q) frvModel.f7539h).s(((Number) frvModel.f7551t.getValue()).intValue(), false);
        } else {
            iS = -1;
        }
        deletePageLayout.f7453n = iS;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final kf.a getBinding() {
        return (kf.a) this.f7447h.getValue();
    }

    private final WorkspaceFastRecyclerViewModel getFrvModel() {
        return (WorkspaceFastRecyclerViewModel) this.f7449j.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final HoneySharedData getHoneySharedData() {
        return (HoneySharedData) this.f7448i.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int getPageId() {
        return ((Number) this.f7452m.getValue()).intValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final int getRank() {
        ViewParent parent = getParent();
        return ((WorkspaceCellLayoutContainer) m.C0(m.z0(parent == null ? e.f4700a : new i(e1.f25851e, new gf.a(21, parent)), c0.D))).getRank();
    }

    private final VibratorUtil getVibratorUtil() {
        return (VibratorUtil) this.f7451l.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final WorkspaceViewModel getViewModel() {
        return (WorkspaceViewModel) this.f7450k.getValue();
    }

    /* JADX WARN: Code duplicated, block: B:18:0x006e  */
    /* JADX WARN: Code duplicated, block: B:34:0x00b4  */
    /* JADX WARN: Code duplicated, block: B:36:0x00b7  */
    public static final void h(DeletePageLayout deletePageLayout, int i6) {
        boolean z2;
        boolean z3;
        float f10 = 0.0f;
        if (deletePageLayout.f7454o == 0.0f) {
            LogTagBuildersKt.info(deletePageLayout, "updateDeletePageAlpha return by not visible");
            return;
        }
        LogTagBuildersKt.info(deletePageLayout, "type? " + i4.e.B(i6) + ", this? " + deletePageLayout.getPageId() + ", target = {" + deletePageLayout.f7453n + ", " + deletePageLayout.f7454o + "}");
        WorkspaceViewModel viewModel = deletePageLayout.getViewModel();
        if (viewModel != null) {
            if (viewModel.f7603o.isHomeOnlySpace() && viewModel.K(deletePageLayout.getPageId())) {
                z2 = true;
            } else {
                z2 = false;
            }
        } else {
            z2 = false;
        }
        if (!z2) {
            if (deletePageLayout.f7453n == deletePageLayout.getPageId()) {
                f10 = deletePageLayout.f7454o;
            } else {
                WorkspaceFastRecyclerViewModel frvModel = deletePageLayout.getFrvModel();
                if (frvModel == null) {
                    z3 = false;
                } else {
                    int iT = ((q) frvModel.f7539h).t(deletePageLayout.getPageId(), frvModel.isPreview().getValue().booleanValue());
                    if (iT == ((Number) frvModel.f7551t.getValue()).intValue() || iT == frvModel.f7553v) {
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                }
                if (z3) {
                    f10 = deletePageLayout.f7454o;
                }
            }
        }
        if (i6 == 0) {
            throw null;
        }
        int i10 = i6 - 1;
        if (i10 == 0) {
            if (deletePageLayout.f7455p.isRunning()) {
                deletePageLayout.f7455p.cancel();
            }
            deletePageLayout.setAlpha(f10);
        } else if (i10 == 1 || i10 == 2) {
            ObjectAnimator objectAnimatorAnimateAlpha = ViewExtensionKt.animateAlpha(deletePageLayout, f10);
            objectAnimatorAnimateAlpha.start();
            deletePageLayout.f7455p = objectAnimatorAnimateAlpha;
        }
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f7446e;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        WorkspaceViewModel viewModel = getViewModel();
        if (viewModel != null) {
            FlowKt.launchIn(FlowKt.onEach(new of.i(viewModel.I0, this, 0), new of.e(this, null)), ViewExtensionKt.getViewScope(this));
            FlowKt.launchIn(FlowKt.onEach(viewModel.T0, new f(this, viewModel, null)), ViewExtensionKt.getViewScope(this));
        }
        WorkspaceFastRecyclerViewModel frvModel = getFrvModel();
        if (frvModel != null) {
            FlowKt.launchIn(FlowKt.onEach(frvModel.f7551t, new g(this, frvModel, null)), ViewExtensionKt.getViewScope(this));
        }
    }
}
