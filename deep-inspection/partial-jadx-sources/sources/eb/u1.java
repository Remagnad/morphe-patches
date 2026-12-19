package eb;

import android.animation.AnimatorSet;
import android.content.Context;
import android.util.AttributeSet;
import android.view.DragEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewStub;
import android.view.Window;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import androidx.databinding.ViewStubProxy;
import androidx.lifecycle.LifecycleOwner;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.DisplayHelper;
import com.honeyspace.sdk.HoneyState;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.HoneyWindowController;
import com.honeyspace.sdk.source.entity.FolderItem;
import com.honeyspace.sdk.source.entity.IconStyle;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.FastRecyclerViewModel;
import com.honeyspace.ui.common.databinding.PageIndicatorBinding;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.model.WorkProfileStringCache;
import com.honeyspace.ui.common.tips.TipPopup;
import com.honeyspace.ui.common.util.SystemUIControlUtils;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderCellLayout;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderFRView;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderPalette;
import com.honeyspace.ui.honeypots.folder.presentation.OpenFolderTitle;

/* JADX INFO: loaded from: classes2.dex */
public abstract class u1 extends FrameLayout implements LogTag, s1 {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final /* synthetic */ int f9574q = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public hb.i0 f9575e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public AnimatorSet f9576h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f9577i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public OpenFolderTitle f9578j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public ImageView f9579k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ImageView f9580l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public HoneyWindowController f9581m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public fb.f f9582n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public um.a f9583o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public TipPopup f9584p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public u1(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        gi.k.m(context, "context");
    }

    private final IconView getLastIconView() {
        bb.i iVar;
        FastRecyclerView frView = getFrView();
        androidx.recyclerview.widget.t2 viewHolder = frView != null ? frView.getViewHolder(0) : null;
        e2 e2Var = viewHolder instanceof e2 ? (e2) viewHolder : null;
        OpenFolderCellLayout openFolderCellLayout = (e2Var == null || (iVar = e2Var.f9355e) == null) ? null : iVar.f3692e;
        if (openFolderCellLayout == null) {
            return null;
        }
        View childAt = openFolderCellLayout.getChildAt(openFolderCellLayout.getChildCount() - 1);
        gi.k.k(childAt, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
        return (IconView) childAt;
    }

    public static void k(OpenFolderPalette openFolderPalette) {
        r2.b bVar;
        try {
            r1 r1Var = openFolderPalette.f6810i;
            if (r1Var != null && (bVar = r1Var.f9544k) != null) {
                bVar.dismiss();
                r1Var.f9544k = null;
            }
        } catch (IllegalArgumentException e3) {
            LogTagBuildersKt.warn(openFolderPalette, "dismiss picker " + e3.getMessage());
        }
        openFolderPalette.f6810i = null;
    }

    private final void setKeyListener(View view) {
        if (view != null) {
            view.setOnKeyListener(new t1(0, this));
        }
    }

    private final void setPosition(TipPopup tipPopup) {
        IconView lastIconView = getLastIconView();
        if (lastIconView != null) {
            int[] iArr = new int[2];
            lastIconView.getLocationInWindow(iArr);
            tipPopup.setTargetPosition((lastIconView.getWidth() / 2) + iArr[0], iArr[1]);
        }
    }

    public void d(boolean z2) {
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter;
        View viewFindViewById;
        boolean z2 = false;
        if (motionEvent != null && motionEvent.getAction() == 0) {
            z2 = true;
        }
        if (z2 && getViewModel().f13062c0 != -1) {
            int i6 = getViewModel().f13062c0;
            FastRecyclerView frView = getFrView();
            if (frView != null && (adapter = frView.getAdapter()) != null && (viewFindViewById = adapter.findViewById(i6, frView.getCurrentPage())) != null) {
                IconView iconView = viewFindViewById instanceof IconView ? (IconView) viewFindViewById : null;
                if (iconView != null) {
                    iconView.stopBounceAnimation();
                }
            }
            getViewModel().f13062c0 = -1;
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    public void e() {
    }

    public Boolean g() {
        return null;
    }

    public ImageView getAddAppButton() {
        return null;
    }

    public ImageView getAddAppsButton() {
        return this.f9579k;
    }

    public final um.a getClose() {
        return this.f9583o;
    }

    public ImageView getColorButton() {
        return this.f9580l;
    }

    public ImageView getColorButtons() {
        return null;
    }

    public abstract /* synthetic */ View getContainer();

    @Override // eb.s1
    public IconView getFirstIconView() {
        bb.i iVar;
        OpenFolderCellLayout openFolderCellLayout;
        FastRecyclerView frView = getFrView();
        View childAt = null;
        androidx.recyclerview.widget.t2 viewHolder = frView != null ? frView.getViewHolder(0) : null;
        e2 e2Var = viewHolder instanceof e2 ? (e2) viewHolder : null;
        if (e2Var != null && (iVar = e2Var.f9355e) != null && (openFolderCellLayout = iVar.f3692e) != null) {
            childAt = openFolderCellLayout.getChildAt(0);
        }
        gi.k.k(childAt, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.IconView");
        return (IconView) childAt;
    }

    public abstract FastRecyclerView getFrView();

    public HoneyWindowController getHoneyWindowController() {
        return this.f9581m;
    }

    public final fb.f getKeyAction() {
        fb.f fVar = this.f9582n;
        if (fVar != null) {
            return fVar;
        }
        gi.k.Z("keyAction");
        throw null;
    }

    public abstract /* synthetic */ OpenFolderFRView getOpenFolderFRView();

    public final AnimatorSet getPaletteAnim() {
        return this.f9576h;
    }

    public OpenFolderTitle getTitle() {
        return this.f9578j;
    }

    public EditText getTitleView() {
        return null;
    }

    public final hb.i0 getViewModel() {
        hb.i0 i0Var = this.f9575e;
        if (i0Var != null) {
            return i0Var;
        }
        gi.k.Z("viewModel");
        throw null;
    }

    public void h() {
        this.f9577i = true;
        ImageView colorButton = getColorButton();
        if (colorButton != null) {
            colorButton.setAlpha(0.0f);
        }
        ImageView colorButton2 = getColorButton();
        if (colorButton2 != null) {
            colorButton2.setFocusable(0);
        }
        ImageView addAppsButton = getAddAppsButton();
        if (addAppsButton != null) {
            addAppsButton.setAlpha(0.0f);
        }
        ImageView addAppsButton2 = getAddAppsButton();
        if (addAppsButton2 != null) {
            addAppsButton2.setFocusable(0);
        }
        OpenFolderTitle title = getTitle();
        if (title == null) {
            return;
        }
        title.setAlpha(0.0f);
    }

    public abstract void i(int i6);

    public final void j(int i6) {
        OpenFolderTitle title = getTitle();
        if (title != null) {
            title.setVisibility(i6);
        }
        ImageView addAppsButton = getAddAppsButton();
        if (addAppsButton != null) {
            addAppsButton.setVisibility(i6);
        }
        ImageView colorButton = getColorButton();
        if (colorButton == null) {
            return;
        }
        colorButton.setVisibility(i6);
    }

    public final void l(HoneyState honeyState) {
        gi.k.m(honeyState, "honeyState");
        c();
        TipPopup tipPopup = this.f9584p;
        if (tipPopup != null) {
            setPosition(tipPopup);
            tipPopup.show(0);
        }
    }

    public final boolean m(DragEvent dragEvent) {
        gi.k.m(dragEvent, "<this>");
        return getViewModel().X != null || getViewModel().J().isInterestingData(dragEvent, HoneyType.FOLDER);
    }

    public abstract AnimatorSet n(boolean z2);

    public final View o(ViewStubProxy viewStubProxy) {
        ViewStub viewStub;
        View viewInflate;
        if (viewStubProxy.isInflated() || (viewStub = viewStubProxy.getViewStub()) == null || (viewInflate = viewStub.inflate()) == null) {
            return null;
        }
        r(viewStubProxy, viewInflate);
        return viewInflate;
    }

    public final void p(boolean z2) {
        AnimatorSet animatorSet = new AnimatorSet();
        this.f9577i = z2;
        animatorSet.play(n(!z2));
        q(animatorSet, z2);
        this.f9576h = animatorSet;
        animatorSet.addListener(new androidx.recyclerview.widget.a0(1, this, z2));
        animatorSet.start();
    }

    public abstract void q(AnimatorSet animatorSet, boolean z2);

    public abstract void r(ViewStubProxy viewStubProxy, View view);

    public final void s(DisplayHelper displayHelper, boolean z2, HoneyWindowController honeyWindowController, FolderItem folderItem) {
        OpenFolderTitle title;
        setHoneyWindowController(honeyWindowController);
        setKeyListener(getTitle());
        hb.i0 viewModel = getViewModel();
        if (viewModel.m0()) {
            ImageView addAppsButton = getAddAppsButton();
            if (addAppsButton != null) {
                addAppsButton.setAlpha(getViewModel().E() ? 1.0f : 0.4f);
                addAppsButton.setOnClickListener(new com.honeyspace.ui.common.quickoption.a(this, folderItem, displayHelper, z2, addAppsButton, 1));
            }
            setKeyListener(getAddAppsButton());
        }
        if (viewModel.o0()) {
            setKeyListener(getColorButton());
        }
        String strT0 = viewModel.t0();
        if (strT0 != null && (title = getTitle()) != null) {
            title.setPrivateImeOptions(strT0);
        }
        if (viewModel.q0()) {
            i(getViewModel().f13085q);
        }
    }

    public void setAddAppsButton(ImageView imageView) {
        this.f9579k = imageView;
    }

    public final void setClose(um.a aVar) {
        this.f9583o = aVar;
    }

    @Override // eb.s1
    public void setCloseAction(um.a aVar) {
        gi.k.m(aVar, "close");
        this.f9583o = aVar;
    }

    public void setColorButton(ImageView imageView) {
        this.f9580l = imageView;
    }

    @Override // eb.s1
    public void setEducationWork(WorkProfileStringCache workProfileStringCache) {
        gi.k.m(workProfileStringCache, "workProfileStringCache");
        TipPopup tipPopup = new TipPopup(getContainer());
        tipPopup.setMessage(workProfileStringCache.getWorkProfileEdu());
        tipPopup.setExpanded(true);
        tipPopup.setAction(workProfileStringCache.getWorkProfileEduAccept(), new ka.e0(tipPopup, 1));
        this.f9584p = tipPopup;
    }

    public void setHoneyWindowController(HoneyWindowController honeyWindowController) {
        this.f9581m = honeyWindowController;
    }

    public final void setKeyAction(fb.f fVar) {
        gi.k.m(fVar, "<set-?>");
        this.f9582n = fVar;
    }

    public final void setPaletteAnim(AnimatorSet animatorSet) {
        this.f9576h = animatorSet;
    }

    public final void setPaletteOpen(boolean z2) {
        this.f9577i = z2;
    }

    public void setTitle(OpenFolderTitle openFolderTitle) {
        this.f9578j = openFolderTitle;
    }

    public void setTitleEditMode(int i6) {
    }

    public final void setViewModel(hb.i0 i0Var) {
        gi.k.m(i0Var, "<set-?>");
        this.f9575e = i0Var;
    }

    public final void t(boolean z2) {
        FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter;
        FastRecyclerViewModel frViewModel;
        FastRecyclerView.FastRecyclerViewAdapter<androidx.recyclerview.widget.t2> adapter2;
        int i6 = z2 ? 4 : 0;
        int i10 = z2 ? 0 : 16;
        OpenFolderFRView openFolderFRView = getOpenFolderFRView();
        if (openFolderFRView != null && (adapter2 = openFolderFRView.getAdapter()) != null) {
            adapter2.updateItemAccessibility(i6);
        }
        OpenFolderFRView openFolderFRView2 = getOpenFolderFRView();
        if (openFolderFRView2 != null && (frViewModel = openFolderFRView2.getFrViewModel()) != null) {
            frViewModel.updateIndicatorAccessibility(i6);
        }
        OpenFolderFRView openFolderFRView3 = getOpenFolderFRView();
        if (openFolderFRView3 != null && (adapter = openFolderFRView3.getAdapter()) != null) {
            adapter.updateItemForKeyboard(i10);
        }
        EditText titleView = getTitleView();
        if (titleView != null) {
            titleView.setImportantForAccessibility(i6);
            titleView.setFocusable(i10);
            titleView.setFocusableInTouchMode(!z2);
        }
        ImageView addAppButton = getAddAppButton();
        if (addAppButton != null) {
            addAppButton.setImportantForAccessibility(i6);
            addAppButton.setFocusable(i10);
        }
        ImageView colorButtons = getColorButtons();
        if (colorButtons != null) {
            colorButtons.setImportantForAccessibility(i6);
            colorButtons.setFocusable(i10);
        }
    }

    @Override // android.view.View
    public final String toString() {
        return super.toString() + " - visibility:" + getVisibility() + ", alpha:" + getAlpha();
    }

    public final void u() {
        IconStyle iconStyle;
        FastRecyclerView frView = getFrView();
        if (frView == null || (iconStyle = getViewModel().I) == null) {
            return;
        }
        int pageCount = frView.getPageCount();
        for (int i6 = 0; i6 < pageCount; i6++) {
            View childAt = frView.getChildAt(i6);
            OpenFolderCellLayout openFolderCellLayout = childAt instanceof OpenFolderCellLayout ? (OpenFolderCellLayout) childAt : null;
            if (openFolderCellLayout != null) {
                for (View view : k9.a.B(openFolderCellLayout)) {
                    IconView iconView = view instanceof IconView ? (IconView) view : null;
                    if (iconView != null) {
                        iconView.setIconStyle(iconStyle);
                    }
                }
            }
        }
    }

    public final void v(int i6) {
        LogTagBuildersKt.info(this, "updateOptionVisibility " + i6);
        ImageView addAppsButton = getAddAppsButton();
        if (addAppsButton != null) {
            addAppsButton.setVisibility(i6);
        }
        ImageView colorButton = getColorButton();
        if (colorButton == null) {
            return;
        }
        colorButton.setVisibility(i6);
    }

    public final void w(PageIndicatorBinding pageIndicatorBinding, LifecycleOwner lifecycleOwner) {
        cb.i iVar;
        pageIndicatorBinding.setLifecycleOwner(lifecycleOwner);
        cb.h hVar = getViewModel().H;
        if (hVar == null || (iVar = hVar.f4426t) == null) {
            return;
        }
        ViewGroup.LayoutParams layoutParams = pageIndicatorBinding.pageIndicator.getLayoutParams();
        FrameLayout.LayoutParams layoutParams2 = layoutParams instanceof FrameLayout.LayoutParams ? (FrameLayout.LayoutParams) layoutParams : null;
        if (layoutParams2 != null) {
            layoutParams2.height = iVar.n();
        }
        if (layoutParams2 != null) {
            layoutParams2.topMargin = iVar.p();
        }
        if (layoutParams2 == null) {
            return;
        }
        layoutParams2.bottomMargin = iVar.o();
    }

    public final void x(boolean z2) {
        HoneyWindowController honeyWindowController = getHoneyWindowController();
        if (honeyWindowController != null) {
            Context context = getContext();
            gi.k.l(context, "context");
            Window windowInfo = honeyWindowController.getWindowInfo(context);
            if (windowInfo != null) {
                LogTagBuildersKt.info(this, "updateSystemUI " + z2);
                if (z2) {
                    SystemUIControlUtils systemUIControlUtils = SystemUIControlUtils.INSTANCE;
                    systemUIControlUtils.showStatusBar(windowInfo);
                    systemUIControlUtils.showNavigationBar(windowInfo);
                } else {
                    SystemUIControlUtils systemUIControlUtils2 = SystemUIControlUtils.INSTANCE;
                    systemUIControlUtils2.hideStatusBar(windowInfo);
                    systemUIControlUtils2.hideNavigationBar(windowInfo);
                }
            }
        }
    }
}
