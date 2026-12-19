package com.honeyspace.ui.honeypots.folder.presentation;

import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.ColorFilter;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.DragEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewStub;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewStubProxy;
import bb.s;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.databinding.PageIndicatorBinding;
import com.honeyspace.ui.common.drag.DragAnimationOperator;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.pageindicator.PageIndicatorView;
import com.sec.android.app.launcher.R;
import eb.a3;
import eb.i3;
import eb.j3;
import eb.u1;
import f.e;
import gi.k;
import hb.i0;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;
import t5.f;

/* JADX INFO: loaded from: classes2.dex */
public final class OpenPopupFolderContainer extends u1 implements View.OnDragListener {

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final /* synthetic */ int f6819u = 0;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final String f6820r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public s f6821s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public Job f6822t;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public OpenPopupFolderContainer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6820r = "OpenPopupFolderContainer";
        setOnDragListener(this);
    }

    public final void A() {
        if (getViewModel().q0()) {
            ImageView addAppsButton = getAddAppsButton();
            if (addAppsButton != null) {
                addAppsButton.setColorFilter(getViewModel().D() ? -1 : TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR);
                return;
            }
            return;
        }
        ImageView addAppsButton2 = getAddAppsButton();
        if (addAppsButton2 == null) {
            return;
        }
        addAppsButton2.setColorFilter((ColorFilter) null);
    }

    public final void B(boolean z2) {
        PageIndicatorView pageIndicatorView;
        ViewStubProxy viewStubProxy;
        if (getViewModel().q0()) {
            s sVar = this.f6821s;
            ViewDataBinding binding = (sVar == null || (viewStubProxy = sVar.f3736m) == null) ? null : viewStubProxy.getBinding();
            PageIndicatorBinding pageIndicatorBinding = binding instanceof PageIndicatorBinding ? (PageIndicatorBinding) binding : null;
            if (pageIndicatorBinding == null || (pageIndicatorView = pageIndicatorBinding.pageIndicator) == null) {
                return;
            }
            if (z2) {
                pageIndicatorView.changeMarkerColor(getViewModel().D());
            } else {
                pageIndicatorView.post(new e(26, pageIndicatorView, this));
            }
        }
    }

    public final void C() {
        ViewStubProxy viewStubProxy;
        s sVar = this.f6821s;
        ViewDataBinding binding = (sVar == null || (viewStubProxy = sVar.f3738o) == null) ? null : viewStubProxy.getBinding();
        bb.k kVar = binding instanceof bb.k ? (bb.k) binding : null;
        if (kVar != null) {
            boolean zQ0 = getViewModel().q0();
            ImageView imageView = kVar.f3698h;
            if (zQ0) {
                imageView.setColorFilter(getViewModel().D() ? -1 : TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR);
            } else {
                imageView.setColorFilter((ColorFilter) null);
            }
        }
    }

    public final void D() {
        int color;
        OpenFolderTitle title;
        if (getViewModel().q0()) {
            color = getViewModel().D() ? -1 : TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR;
        } else {
            color = getContext().getResources().getColor(R.color.popup_folder_title_color, null);
        }
        OpenFolderTitle title2 = getTitle();
        boolean z2 = false;
        if (title2 != null && title2.getCurrentTextColor() == color) {
            z2 = true;
        }
        if (z2 || (title = getTitle()) == null) {
            return;
        }
        title.setTextColor(color);
    }

    @Override // eb.s1
    public final void a(BackgroundUtils backgroundUtils, int i6) {
        BlurBackground blurBackground;
        k.m(backgroundUtils, "backgroundUtil");
        s sVar = this.f6821s;
        if (sVar == null || (blurBackground = sVar.f3731h) == null) {
            return;
        }
        float f10 = 200;
        i0 viewModel = getViewModel();
        int homeUpBlurFactor = (int) ((viewModel.C().useHomeUpBlurFactor(BackgroundUtils.CustomBlurSetting.FolderSetting) ? viewModel.C().getHomeUpBlurFactor() : 1.0f) * f10);
        Object parent = blurBackground.getParent();
        k.k(parent, "null cannot be cast to non-null type android.view.View");
        ViewGroup.LayoutParams layoutParams = ((View) parent).getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.widget.FrameLayout.LayoutParams");
        FrameLayout.LayoutParams layoutParams2 = (FrameLayout.LayoutParams) layoutParams;
        blurBackground.a(backgroundUtils, i6, new Rect(layoutParams2.getMarginStart(), layoutParams2.topMargin, layoutParams2.getMarginStart() + layoutParams2.width, layoutParams2.topMargin + layoutParams2.height), homeUpBlurFactor);
    }

    @Override // eb.s1
    public final void b(Drawable drawable) {
        OpenFolderColorButton openFolderColorButton;
        s sVar = this.f6821s;
        if (sVar == null || (openFolderColorButton = sVar.f3733j) == null) {
            return;
        }
        openFolderColorButton.a(getViewModel());
    }

    @Override // eb.s1
    public final void c() {
        ViewStub viewStub;
        View viewInflate;
        PageIndicatorBinding pageIndicatorBinding;
        s sVar = this.f6821s;
        if (sVar != null) {
            ViewStubProxy viewStubProxy = sVar.f3736m;
            if (viewStubProxy.isInflated() || (viewStub = viewStubProxy.getViewStub()) == null || (viewInflate = viewStub.inflate()) == null || (pageIndicatorBinding = (PageIndicatorBinding) DataBindingUtil.getBinding(viewInflate)) == null) {
                return;
            }
            w(pageIndicatorBinding, sVar.getLifecycleOwner());
            B(false);
        }
    }

    @Override // eb.s1
    public final void destroy() {
        s sVar = this.f6821s;
        if (sVar != null) {
            OpenPopupFolderTitle openPopupFolderTitle = sVar.f3737n.f3745e;
            k.l(openPopupFolderTitle, "it.folderTitle.title");
            openPopupFolderTitle.onEditorAction(6);
            ViewStubProxy viewStubProxy = sVar.f3738o;
            if (viewStubProxy.isInflated()) {
                ViewDataBinding binding = viewStubProxy.getBinding();
                k.k(binding, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.databinding.OpenFolderColorPaletteBinding");
                OpenFolderPalette openFolderPalette = ((bb.k) binding).f3702l;
                k.l(openFolderPalette, "it.paletteStub.binding a…orPaletteBinding).palette");
                u1.k(openFolderPalette);
            }
        }
    }

    @Override // eb.s1
    public final void f(boolean z2) {
        ColorBackground colorBackground;
        s sVar = this.f6821s;
        if (sVar != null && (colorBackground = sVar.f3732i) != null) {
            colorBackground.setBackgroundColor(getViewModel().f13085q);
        }
        D();
        A();
        B(true);
        if (this.f9577i) {
            C();
        }
        if (z2) {
            u();
        }
    }

    @Override // eb.u1, eb.s1
    public ImageView getAddAppButton() {
        return getAddAppsButton();
    }

    @Override // eb.u1, eb.s1
    public ImageView getColorButtons() {
        return getColorButton();
    }

    @Override // eb.u1, eb.s1
    public View getContainer() {
        return this;
    }

    @Override // eb.u1
    public FastRecyclerView getFrView() {
        s sVar = this.f6821s;
        if (sVar != null) {
            return sVar.f3735l;
        }
        return null;
    }

    @Override // eb.u1, eb.s1
    public OpenFolderFRView getOpenFolderFRView() {
        s sVar = this.f6821s;
        if (sVar != null) {
            return sVar.f3735l;
        }
        return null;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f6820r;
    }

    @Override // eb.u1, eb.s1
    public EditText getTitleView() {
        return getTitle();
    }

    @Override // eb.u1
    public final void i(int i6) {
        ColorBackground colorBackground;
        s sVar = this.f6821s;
        if (sVar == null || (colorBackground = sVar.f3732i) == null) {
            return;
        }
        colorBackground.setBackgroundColor(i6);
    }

    @Override // eb.u1
    public final AnimatorSet n(boolean z2) {
        float f10;
        s sVar = this.f6821s;
        if (sVar == null) {
            return null;
        }
        ImageView imageView = sVar.f3730e;
        k.l(imageView, "it.addApps");
        OpenFolderColorButton openFolderColorButton = sVar.f3733j;
        k.l(openFolderColorButton, "it.folderColor");
        if (z2) {
            f10 = getViewModel().E() ? 1.0f : 0.4f;
        } else {
            f10 = 0.0f;
        }
        return f.p(imageView, openFolderColorButton, z2, f10);
    }

    @Override // android.view.View.OnDragListener
    public final boolean onDrag(View view, DragEvent dragEvent) {
        DragInfo dragInfo;
        i0 i0Var;
        View view2;
        DragAnimationOperator dragAnimationOperator;
        PointF downTouchRawPos;
        String strD0 = null;
        Integer numValueOf = dragEvent != null ? Integer.valueOf(dragEvent.getAction()) : null;
        if (numValueOf != null && numValueOf.intValue() == 1) {
            LogTagBuildersKt.info(this, "drag started: " + getViewModel().d0());
            if (m(dragEvent)) {
                DragInfo dragInfo2 = getViewModel().X;
                if (dragInfo2 != null && (view2 = dragInfo2.getDragItems().get(0).getView()) != null && (dragAnimationOperator = DragAnimationOperator.Companion.getDragAnimationOperator(view2)) != null && (downTouchRawPos = dragAnimationOperator.getDownTouchRawPos()) != null) {
                    getViewModel().getClass();
                    if (i0.M0(this, downTouchRawPos)) {
                        LogTagBuildersKt.info(this, "finishExitedDragAnim " + getViewModel().d0());
                        dragAnimationOperator.finish();
                    }
                }
                y(true);
            }
        } else if (numValueOf != null && numValueOf.intValue() == 3) {
            if (m(dragEvent)) {
                DragInfo dragInfo3 = getViewModel().X;
                s sVar = this.f6821s;
                if (sVar != null && (i0Var = sVar.f3739p) != null) {
                    strD0 = i0Var.d0();
                }
                LogTagBuildersKt.info(this, "drag drop: " + dragInfo3 + " " + strD0);
                if (getViewModel().X == null) {
                    getViewModel().i(dragEvent);
                } else {
                    getViewModel().W0(dragEvent, this, true);
                }
            }
        } else if (numValueOf != null && numValueOf.intValue() == 6) {
            LogTagBuildersKt.info(this, "drag exited: " + getViewModel().d0());
            if (m(dragEvent) && (dragInfo = getViewModel().X) != null && this.f6822t == null) {
                this.f6822t = BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new j3(this, dragInfo, null), 3, null);
            }
        } else if (numValueOf != null && numValueOf.intValue() == 4) {
            LogTagBuildersKt.info(this, "drag ended: " + getViewModel().d0());
            if (m(dragEvent)) {
                v(0);
                y(false);
            }
        }
        return true;
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        super.onTouchEvent(motionEvent);
        return true;
    }

    @Override // eb.u1
    public final void q(AnimatorSet animatorSet, boolean z2) {
        s sVar = this.f6821s;
        if (sVar != null) {
            animatorSet.play(sVar.f3737n.f3745e.c(!z2));
            ViewDataBinding binding = sVar.f3738o.getBinding();
            bb.k kVar = binding instanceof bb.k ? (bb.k) binding : null;
            if (kVar != null) {
                animatorSet.play(kVar.f3702l.a(kVar, z2));
            }
        }
    }

    @Override // eb.u1
    public final void r(ViewStubProxy viewStubProxy, View view) {
        bb.k kVar;
        s sVar = this.f6821s;
        if (sVar == null || !k.d(viewStubProxy, sVar.f3738o) || (kVar = (bb.k) DataBindingUtil.getBinding(view)) == null) {
            return;
        }
        kVar.setLifecycleOwner(sVar.getLifecycleOwner());
    }

    public final void y(boolean z2) {
        s sVar = this.f6821s;
        if (sVar != null) {
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
            valueAnimatorOfFloat.setDuration(150L);
            valueAnimatorOfFloat.addUpdateListener(new a3(this, sVar, z2, valueAnimatorOfFloat, 1));
            valueAnimatorOfFloat.start();
        }
    }

    public final void z(s sVar, boolean z2) {
        AnimatorSet paletteAnim = getPaletteAnim();
        int i6 = 1;
        if (paletteAnim != null && paletteAnim.isRunning()) {
            return;
        }
        ViewStubProxy viewStubProxy = sVar.f3738o;
        k.l(viewStubProxy, "binding.paletteStub");
        if (o(viewStubProxy) != null) {
            ViewDataBinding binding = viewStubProxy.getBinding();
            bb.k kVar = binding instanceof bb.k ? (bb.k) binding : null;
            if (kVar != null) {
                kVar.f3698h.setOnClickListener(new i3(this, sVar, i6));
                kVar.f3702l.b(getViewModel());
            }
            if (getViewModel().q0()) {
                C();
                B(true);
            }
        }
        p(z2);
    }
}
