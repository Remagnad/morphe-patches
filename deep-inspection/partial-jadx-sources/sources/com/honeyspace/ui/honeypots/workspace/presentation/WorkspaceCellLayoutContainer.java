package com.honeyspace.ui.honeypots.workspace.presentation;

import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.SemBlurInfo;
import android.view.View;
import android.widget.LinearLayout;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.ExtensionFloat;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.transition.utils.GraphicsUtils;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;
import gi.k;
import ie.a1;
import lf.b;
import lf.r;
import mm.f;
import mm.j;
import of.a;

/* JADX INFO: loaded from: classes2.dex */
public final class WorkspaceCellLayoutContainer extends LinearLayout implements View.OnClickListener, LogTag {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f7504e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final j f7505h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public WorkspaceViewModel f7506i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public WorkspaceFastRecyclerViewModel f7507j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final j f7508k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public a f7509l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public View.OnClickListener f7510m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public r f7511n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public b f7512o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public f f7513p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final int f7514q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f7515r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f7516s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f7517t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public f f7518u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f7519v;
    public int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final j f7520x;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public WorkspaceCellLayoutContainer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f7504e = "WorkspaceCellLayoutContainer";
        this.f7505h = k.G(new a1(context, 15));
        this.f7508k = k.G(new a1(context, 14));
        this.f7509l = a.CELL_LAYOUT;
        this.f7513p = new f(Boolean.FALSE, Float.valueOf(0.0f));
        this.f7514q = context.getColor(R.color.rounded_page_bg_color);
        this.f7518u = new f(0, 0);
        this.f7520x = k.G(new gf.a(6, this));
        setOnClickListener(this);
    }

    private final AccessibilityUtils getAccessibilityUtils() {
        return (AccessibilityUtils) this.f7508k.getValue();
    }

    private final BackgroundUtils getBackgroundUtils() {
        return (BackgroundUtils) this.f7505h.getValue();
    }

    private final int getCellLayoutContainerHeight() {
        return getInHomeGrid() ? ((Number) this.f7518u.f17967h).intValue() + ((int) (ExtensionFloat.INSTANCE.comp(((Number) this.f7513p.f17967h).floatValue()) * (((Number) this.f7518u.f17966e).intValue() - ((Number) this.f7518u.f17967h).intValue()))) : ((Number) this.f7518u.f17966e).intValue();
    }

    private final int getCellLayoutHorizontalPadding() {
        return (int) (((Number) getOtherModeProgress().f17967h).floatValue() * (getInHomeGrid() ? this.w : this.f7519v));
    }

    private final WorkspaceFastRecyclerView getFrv() {
        return (WorkspaceFastRecyclerView) this.f7520x.getValue();
    }

    private final boolean getInHomeGrid() {
        return k.d(getViewModel().N1, HomeScreen.Grid.INSTANCE);
    }

    private final f getOtherModeProgress() {
        return this.f7513p;
    }

    private final int getPageIndex() {
        return getFrv().indexOfChild(this);
    }

    private final int getPageTopPadding() {
        return this.f7515r + this.f7516s;
    }

    private final int getScrollablePageIndex() {
        return getFrv().getScrollablePage(getPageIndex());
    }

    public final b getCellLayoutInfo() {
        return this.f7512o;
    }

    public final a getCellType() {
        return this.f7509l;
    }

    public final WorkspaceFastRecyclerViewModel getFrvModel() {
        WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel = this.f7507j;
        if (workspaceFastRecyclerViewModel != null) {
            return workspaceFastRecyclerViewModel;
        }
        k.Z("frvModel");
        throw null;
    }

    public final r getLayoutInfo() {
        return this.f7511n;
    }

    public final f getLayoutUpdateProgress() {
        return this.f7513p;
    }

    public final View.OnClickListener getOnCellLayoutClickListener() {
        return this.f7510m;
    }

    public final int getRank() {
        return getFrv().n(getPageIndex());
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f7504e;
    }

    public final WorkspaceViewModel getViewModel() {
        WorkspaceViewModel workspaceViewModel = this.f7506i;
        if (workspaceViewModel != null) {
            return workspaceViewModel;
        }
        k.Z("viewModel");
        throw null;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        if (((Boolean) getViewModel().O1.mo181invoke()).booleanValue()) {
            if (getAccessibilityUtils().isScreenReaderEnabled()) {
                getViewModel().R1.mo181invoke();
            }
            if (getFrvModel().isPageCenterOnScreen(getPageIndex())) {
                LogTagBuildersKt.info(this, "onClick, onCellLayoutClickListener");
                View.OnClickListener onClickListener = this.f7510m;
                if (onClickListener != null) {
                    onClickListener.onClick(view);
                    return;
                }
                return;
            }
            LogTagBuildersKt.info(this, "onClick, snap to side page: " + getPageIndex() + " -> " + getScrollablePageIndex());
            if (getFrv().isPageScrolling()) {
                return;
            }
            getFrv().snapToPage(getScrollablePageIndex());
        }
    }

    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        if (!((Boolean) getViewModel().O1.mo181invoke()).booleanValue() || getViewModel().L1 || getFrvModel().isPageCenterOnScreen(getPageIndex())) {
            return super.onInterceptTouchEvent(motionEvent);
        }
        LogTagBuildersKt.info(this, "intercept when clicking on side page");
        return true;
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        setTop(getPageTopPadding() - this.f7517t);
        setBottom(getTop() + getCellLayoutContainerHeight());
        setLeft(i6 - (getContext().getResources().getConfiguration().getLayoutDirection() == 1 ? 0 : getCellLayoutHorizontalPadding()));
        setRight(i11 + (getContext().getResources().getConfiguration().getLayoutDirection() == 1 ? getCellLayoutHorizontalPadding() : 0));
        super.onLayout(z2, getLeft(), getTop(), getRight(), getBottom());
    }

    @Override // android.widget.LinearLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        super.onMeasure(i6, i10 + this.f7517t);
    }

    public final void setCellLayoutInfo(b bVar) {
        if (bVar == null) {
            return;
        }
        this.f7512o = bVar;
        this.f7516s = bVar.f();
    }

    public final void setCellType(a aVar) {
        k.m(aVar, "<set-?>");
        this.f7509l = aVar;
    }

    public final void setFrvModel(WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel) {
        k.m(workspaceFastRecyclerViewModel, "<set-?>");
        this.f7507j = workspaceFastRecyclerViewModel;
    }

    public final void setLayoutInfo(r rVar) {
        if (rVar == null) {
            return;
        }
        this.f7511n = rVar;
        LogTagBuildersKt.info(this, "changeLayoutInfo, cellType = " + this.f7509l + ", newInfo = " + rVar);
        this.f7515r = rVar.i();
        this.f7519v = rVar.s();
        this.w = ((Number) rVar.L.getValue()).intValue();
        this.f7517t = rVar.u();
        this.f7518u = new f(Integer.valueOf((int) (rVar.q() / rVar.t())), Integer.valueOf((int) (rVar.H() / rVar.k())));
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void setLayoutUpdateProgress(f fVar) {
        Number numberValueOf;
        k.m(fVar, "value");
        if (getBackgroundUtils().isDimOnly() || BackgroundUtils.DefaultImpls.useDimForBlur$default(getBackgroundUtils(), null, 1, null) || !((Boolean) fVar.c()).booleanValue()) {
            numberValueOf = 0;
        } else {
            numberValueOf = Float.valueOf(((Number) fVar.d()).floatValue() * 100);
        }
        boolean support_realtime_blur = Rune.Companion.getSUPPORT_REALTIME_BLUR();
        a aVar = a.MINUS_ONE_EDIT_PAGE;
        int color = this.f7514q;
        if (support_realtime_blur) {
            SemBlurInfo.Builder radius = new SemBlurInfo.Builder(0).setBackgroundCornerRadius(getContext().getResources().getDimensionPixelSize(R.dimen.basic_radius) / ((Number) getViewModel().M().getValue()).floatValue()).setBackgroundColor(Color.argb((int) (((Number) fVar.d()).floatValue() * ((color >> 24) & ScoverState.TYPE_NFC_SMART_COVER)), (color >> 16) & ScoverState.TYPE_NFC_SMART_COVER, (color >> 8) & ScoverState.TYPE_NFC_SMART_COVER, color & ScoverState.TYPE_NFC_SMART_COVER)).setRadius(numberValueOf.intValue());
            k.l(radius, "Builder(SemBlurInfo.BLUR…setRadius(radius.toInt())");
            semSetBlurInfo(((Number) fVar.d()).floatValue() > 0.0f ? radius.build() : null);
            if ((this.f7509l == aVar ? null : this) != null) {
                setAlpha(((Number) fVar.d()).floatValue() > 0.0f ? 0.99f : 1.0f);
            }
        } else {
            if (getBackgroundUtils().isDimOnly()) {
                color = getContext().getColor(R.color.rounded_page_bg_color_dim_only);
            }
            float f10 = getBackgroundUtils().isDimOnly() ? 0.3f : 0.2f;
            GradientDrawable gradientDrawable = new GradientDrawable();
            gradientDrawable.setCornerRadius(getContext().getResources().getDimensionPixelSize(R.dimen.basic_radius) / ((Number) getViewModel().M().getValue()).floatValue());
            gradientDrawable.setColor(GraphicsUtils.INSTANCE.getColorAlphaBound(color, (int) (((Number) fVar.d()).floatValue() * f10 * ScoverState.TYPE_NFC_SMART_COVER)));
            setBackground(gradientDrawable);
            if ((this.f7509l == aVar ? null : this) != null) {
                setAlpha(1.0f);
            }
        }
        this.f7513p = fVar;
    }

    public final void setOnCellLayoutClickListener(View.OnClickListener onClickListener) {
        this.f7510m = onClickListener;
    }

    public final void setViewModel(WorkspaceViewModel workspaceViewModel) {
        k.m(workspaceViewModel, "<set-?>");
        this.f7506i = workspaceViewModel;
    }

    @Override // android.view.View
    public final String toString() {
        return super.toString() + " - visibility:" + getVisibility() + ", alpha:" + getAlpha();
    }
}
