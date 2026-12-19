package com.honeyspace.ui.honeypots.folder.presentation;

import an.b;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.LayerDrawable;
import android.util.AttributeSet;
import android.util.Property;
import android.view.DragEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewStub;
import android.widget.EditText;
import android.widget.ImageView;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.databinding.ViewStubProxy;
import androidx.lifecycle.ViewModelKt;
import bb.e;
import bb.i;
import bb.m;
import bb.q;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneyGeneratedComponentManagerEntryPoint;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.ui.common.FastRecyclerView;
import com.honeyspace.ui.common.ScreenManagerUtil;
import com.honeyspace.ui.common.databinding.PageIndicatorBinding;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.tips.TipPopup;
import com.sec.android.app.launcher.R;
import dagger.hilt.EntryPoints;
import eb.a3;
import eb.b3;
import eb.e2;
import eb.r1;
import eb.u1;
import eb.y2;
import eb.z2;
import gi.k;
import hb.g0;
import hb.i0;
import i1.a;
import java.util.concurrent.CancellationException;
import k9.c;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.Job;
import mm.j;
import q0.n;
import t5.f;

/* JADX INFO: loaded from: classes2.dex */
public final class OpenFullFolderContainer extends u1 implements View.OnDragListener {
    public static final /* synthetic */ int w = 0;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final String f6814r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public q f6815s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final HoneyGeneratedComponentManager f6816t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final j f6817u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public Job f6818v;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public OpenFullFolderContainer(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        k.m(context, "context");
        this.f6814r = "OpenFullFolderContainer";
        this.f6816t = ((HoneyGeneratedComponentManagerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), HoneyGeneratedComponentManagerEntryPoint.class)).getHoneySpaceComponent();
        this.f6817u = k.G(new a(this, context, 13));
        setOnDragListener(this);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final HoneySharedData getHoneySharedData() {
        return (HoneySharedData) this.f6817u.getValue();
    }

    public static void y(OpenFullFolderContainer openFullFolderContainer) {
        k.m(openFullFolderContainer, "this$0");
        q qVar = openFullFolderContainer.f6815s;
        if (qVar != null) {
            ViewStubProxy viewStubProxy = qVar.f3723p;
            k.l(viewStubProxy, "binding.previewStub");
            openFullFolderContainer.o(viewStubProxy);
            ViewStubProxy viewStubProxy2 = qVar.f3722o;
            k.l(viewStubProxy2, "binding.paletteStub");
            if (openFullFolderContainer.o(viewStubProxy2) != null) {
                openFullFolderContainer.A(qVar);
            }
            ViewDataBinding binding = viewStubProxy2.getBinding();
            k.k(binding, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.databinding.OpenFolderColorPaletteBinding");
            ((bb.k) binding).f3702l.getShowPaletteButtons();
            ViewDataBinding binding2 = viewStubProxy.getBinding();
            k.k(binding2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.databinding.OpenFolderPreviewBinding");
            ((m) binding2).f3707e.setAlpha(1.0f);
        }
        super.h();
    }

    public final void A(q qVar) {
        ViewDataBinding binding = qVar.f3722o.getBinding();
        k.k(binding, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.databinding.OpenFolderColorPaletteBinding");
        bb.k kVar = (bb.k) binding;
        kVar.f3698h.setOnClickListener(new z2(this, qVar, 0));
        kVar.f3702l.b(getViewModel());
    }

    public final void B(boolean z2) {
        ImageView colorButton;
        ImageView addAppsButton;
        q qVar = this.f6815s;
        if (qVar != null) {
            int visibility = qVar.f3714e.getVisibility();
            int visibility2 = qVar.f3717j.getVisibility();
            ViewStubProxy viewStubProxy = qVar.f3716i;
            k.l(viewStubProxy, "binding.dragOutGuideStub");
            if (o(viewStubProxy) != null && getViewModel().q0()) {
                D(getViewModel().f13085q);
            }
            ViewStubProxy viewStubProxy2 = qVar.f3715h;
            k.l(viewStubProxy2, "binding.dragOutGuideBottomStub");
            o(viewStubProxy2);
            if (getViewModel().m0() && (addAppsButton = getAddAppsButton()) != null) {
                addAppsButton.setVisibility(visibility);
            }
            if (getViewModel().o0() && (colorButton = getColorButton()) != null) {
                colorButton.setVisibility(visibility2);
            }
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
            valueAnimatorOfFloat.setDuration(150L);
            valueAnimatorOfFloat.addUpdateListener(new a3(this, qVar, z2, valueAnimatorOfFloat, 0));
            valueAnimatorOfFloat.start();
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x000e  */
    public final void C(q qVar, boolean z2) {
        boolean z3;
        AnimatorSet paletteAnim = getPaletteAnim();
        if (paletteAnim != null) {
            z3 = paletteAnim.isRunning();
        }
        if (z3) {
            return;
        }
        ViewStubProxy viewStubProxy = qVar.f3723p;
        k.l(viewStubProxy, "binding.previewStub");
        o(viewStubProxy);
        ViewStubProxy viewStubProxy2 = qVar.f3722o;
        k.l(viewStubProxy2, "binding.paletteStub");
        if (o(viewStubProxy2) != null) {
            A(qVar);
            if (getViewModel().q0()) {
                D(getViewModel().f13085q);
            }
        }
        p(z2);
    }

    public final void D(int i6) {
        OpenFolderFRView openFolderFRView;
        if (Color.alpha(i6) == 0) {
            i6 = getContext().getColor(R.color.folder_background_color);
        }
        q qVar = this.f6815s;
        Drawable background = (qVar == null || (openFolderFRView = qVar.f3719l) == null) ? null : openFolderFRView.getBackground();
        LayerDrawable layerDrawable = background instanceof LayerDrawable ? (LayerDrawable) background : null;
        Drawable drawableFindDrawableByLayerId = layerDrawable != null ? layerDrawable.findDrawableByLayerId(R.id.folder_background) : null;
        GradientDrawable gradientDrawable = drawableFindDrawableByLayerId instanceof GradientDrawable ? (GradientDrawable) drawableFindDrawableByLayerId : null;
        if (gradientDrawable != null) {
            gradientDrawable.setColor(i6);
        }
    }

    @Override // eb.s1
    public final void a(BackgroundUtils backgroundUtils, int i6) {
        k.m(backgroundUtils, "backgroundUtil");
    }

    @Override // eb.s1
    public final void b(Drawable drawable) {
        ViewDataBinding binding;
        Drawable.ConstantState constantState;
        q qVar = this.f6815s;
        if (qVar == null || (binding = qVar.f3723p.getBinding()) == null) {
            return;
        }
        m mVar = (m) binding;
        if (drawable != null && (constantState = drawable.getConstantState()) != null) {
            mVar.f3707e.setBackground(constantState.newDrawable().mutate());
        }
        qVar.f3717j.a(getViewModel());
    }

    @Override // eb.s1
    public final void c() {
        ViewStub viewStub;
        View viewInflate;
        PageIndicatorBinding pageIndicatorBinding;
        q qVar = this.f6815s;
        if (qVar != null) {
            ViewStubProxy viewStubProxy = qVar.f3720m;
            if (viewStubProxy.isInflated() || (viewStub = viewStubProxy.getViewStub()) == null || (viewInflate = viewStub.inflate()) == null || (pageIndicatorBinding = (PageIndicatorBinding) DataBindingUtil.getBinding(viewInflate)) == null) {
                return;
            }
            w(pageIndicatorBinding, qVar.getLifecycleOwner());
        }
    }

    @Override // eb.u1, eb.s1
    public final void d(boolean z2) {
        q qVar = this.f6815s;
        if (qVar != null) {
            LogTagBuildersKt.info(this, "onUiModeUpdated " + getViewModel().d0() + "}");
            qVar.f3719l.setBackground(getViewModel().B());
            if (getViewModel().o0()) {
                qVar.f3717j.a(getViewModel());
                ViewStubProxy viewStubProxy = qVar.f3722o;
                if (viewStubProxy.isInflated()) {
                    ViewDataBinding binding = viewStubProxy.getBinding();
                    k.k(binding, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.databinding.OpenFolderColorPaletteBinding");
                    i0 viewModel = getViewModel();
                    OpenFolderPalette openFolderPalette = ((bb.k) binding).f3702l;
                    openFolderPalette.getClass();
                    k.m(viewModel, "viewModel");
                    b it = c.X0(0, 5).iterator();
                    while (it.f538i) {
                        int iA = it.a();
                        View childAt = openFolderPalette.getChildAt(iA);
                        if (childAt != null) {
                            if (OpenFolderPalette.c(iA, viewModel)) {
                                openFolderPalette.e((ImageView) childAt, viewModel.S().getColor(iA));
                            } else {
                                Drawable drawable = null;
                                if (iA == 0) {
                                    drawable = openFolderPalette.getContext().getResources().getDrawable(R.drawable.folder_color_white, null);
                                } else if (iA == 1) {
                                    drawable = openFolderPalette.getContext().getResources().getDrawable(R.drawable.folder_color_orange, null);
                                } else if (iA == 2) {
                                    drawable = openFolderPalette.getContext().getResources().getDrawable(R.drawable.folder_color_yellow, null);
                                } else if (iA == 3) {
                                    drawable = openFolderPalette.getContext().getResources().getDrawable(R.drawable.folder_color_green, null);
                                } else if (iA == 5) {
                                    drawable = openFolderPalette.getContext().getResources().getDrawable(R.drawable.folder_color_blue, null);
                                }
                                if (drawable != null) {
                                    ((ImageView) childAt).setBackground(drawable);
                                }
                            }
                        }
                    }
                }
            }
            if (z2) {
                u();
            }
        }
    }

    @Override // eb.s1
    public final void destroy() {
        q qVar = this.f6815s;
        if (qVar != null) {
            OpenFolderTitle openFolderTitle = qVar.f3721n.f3711e;
            k.l(openFolderTitle, "it.folderTitle.title");
            openFolderTitle.onEditorAction(6);
            Job job = this.f6818v;
            if (job != null) {
                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
            }
            this.f6818v = null;
            TipPopup tipPopup = this.f9584p;
            if (tipPopup != null && tipPopup.isShowing()) {
                tipPopup.dismiss(false);
            }
            this.f9584p = null;
            ViewStubProxy viewStubProxy = qVar.f3722o;
            if (viewStubProxy.isInflated()) {
                ViewDataBinding binding = viewStubProxy.getBinding();
                k.k(binding, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.databinding.OpenFolderColorPaletteBinding");
                OpenFolderPalette openFolderPalette = ((bb.k) binding).f3702l;
                k.l(openFolderPalette, "it.paletteStub.binding a…orPaletteBinding).palette");
                u1.k(openFolderPalette);
            }
        }
    }

    @Override // eb.u1, eb.s1
    public final void e() {
        post(new y2(this, 1));
    }

    @Override // eb.s1
    public final void f(boolean z2) {
        D(getViewModel().f13085q);
        if (z2) {
            u();
        }
    }

    @Override // eb.u1, eb.s1
    public final Boolean g() {
        r2.b bVar;
        q qVar = this.f6815s;
        if (qVar != null) {
            ViewStubProxy viewStubProxy = qVar.f3722o;
            if (viewStubProxy.isInflated()) {
                ViewDataBinding binding = viewStubProxy.getBinding();
                k.k(binding, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.databinding.OpenFolderColorPaletteBinding");
                r1 picker = ((bb.k) binding).f3702l.getPicker();
                if (picker != null && (bVar = picker.f9544k) != null) {
                    return Boolean.valueOf(bVar.isShowing());
                }
            }
        }
        return Boolean.FALSE;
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
        q qVar = this.f6815s;
        if (qVar != null) {
            return qVar.f3719l;
        }
        return null;
    }

    @Override // eb.u1, eb.s1
    public OpenFolderFRView getOpenFolderFRView() {
        q qVar = this.f6815s;
        if (qVar != null) {
            return qVar.f3719l;
        }
        return null;
    }

    @Override // android.view.View, com.honeyspace.common.log.LogTag
    public String getTag() {
        return this.f6814r;
    }

    @Override // eb.u1, eb.s1
    public EditText getTitleView() {
        return getTitle();
    }

    @Override // eb.u1, eb.s1
    public final void h() {
        post(new y2(this, 0));
    }

    @Override // eb.u1
    public final void i(int i6) {
        D(i6);
        u();
    }

    @Override // eb.u1
    public final AnimatorSet n(boolean z2) {
        float f10;
        q qVar = this.f6815s;
        if (qVar == null) {
            return null;
        }
        ImageView imageView = qVar.f3714e;
        k.l(imageView, "it.addApps");
        OpenFolderColorButton openFolderColorButton = qVar.f3717j;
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
        OpenFolderFRView openFolderFRView;
        i0 i0Var;
        i0 i0Var2;
        OpenFolderFRView openFolderFRView2;
        e2 viewHolder;
        i iVar;
        OpenFolderCellLayout openFolderCellLayout;
        i0 i0Var3;
        String strD0 = null;
        Integer numValueOf = dragEvent != null ? Integer.valueOf(dragEvent.getAction()) : null;
        if (numValueOf != null && numValueOf.intValue() == 1) {
            if (!m(dragEvent)) {
                return true;
            }
            q qVar = this.f6815s;
            LogTagBuildersKt.info(this, "drag started: " + ((qVar == null || (i0Var3 = qVar.f3724q) == null) ? null : i0Var3.d0()));
            i0 viewModel = getViewModel();
            if (3 == viewModel.L) {
                viewModel.J.setValue("");
            } else {
                BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(viewModel), null, null, new g0(viewModel, null), 3, null);
            }
            B(true);
            x(false);
            return true;
        }
        if (numValueOf != null && numValueOf.intValue() == 2) {
            if (!m(dragEvent)) {
                return true;
            }
            float x2 = dragEvent.getX();
            q qVar2 = this.f6815s;
            if (qVar2 == null || (openFolderFRView2 = qVar2.f3719l) == null || (viewHolder = openFolderFRView2.getViewHolder(0)) == null || (iVar = viewHolder.f9355e) == null || (openFolderCellLayout = iVar.f3692e) == null) {
                return true;
            }
            openFolderFRView2.showScrollHintOnDragOver(x2, openFolderCellLayout);
            return true;
        }
        if ((numValueOf != null && numValueOf.intValue() == 5) || (numValueOf != null && numValueOf.intValue() == 6)) {
            return true;
        }
        if (numValueOf != null && numValueOf.intValue() == 3) {
            if (!m(dragEvent)) {
                return true;
            }
            DragInfo dragInfo = getViewModel().X;
            q qVar3 = this.f6815s;
            if (qVar3 != null && (i0Var2 = qVar3.f3724q) != null) {
                strD0 = i0Var2.d0();
            }
            LogTagBuildersKt.info(this, "drag drop: " + dragInfo + " " + strD0);
            if (getViewModel().X == null) {
                getViewModel().i(dragEvent);
                return true;
            }
            getViewModel().W0(dragEvent, this, true);
            return true;
        }
        if (numValueOf == null || numValueOf.intValue() != 4) {
            return false;
        }
        if (!m(dragEvent)) {
            return true;
        }
        boolean result = dragEvent.getResult();
        q qVar4 = this.f6815s;
        LogTagBuildersKt.info(this, "drag ended: " + result + " " + ((qVar4 == null || (i0Var = qVar4.f3724q) == null) ? null : i0Var.d0()));
        v(0);
        B(false);
        q qVar5 = this.f6815s;
        if (qVar5 != null && (openFolderFRView = qVar5.f3719l) != null) {
            LogTagBuildersKt.info(openFolderFRView, "hideScrollHintOnDragOver()");
            Job job = openFolderFRView.f6803k;
            if (job != null) {
                Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
            }
            openFolderFRView.f6803k = null;
            Job job2 = openFolderFRView.f6804l;
            if (job2 != null) {
                Job.DefaultImpls.cancel$default(job2, (CancellationException) null, 1, (Object) null);
            }
            openFolderFRView.f6804l = null;
            openFolderFRView.d();
        }
        x(true);
        return true;
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        OpenFolderTitle title;
        super.onTouchEvent(motionEvent);
        if (motionEvent != null && !getViewModel().N0() && !getViewModel().N) {
            if ((motionEvent.getAction() == 1 || motionEvent.getAction() == 3) && (title = getTitle()) != null && title.isFocused()) {
                LogTagBuildersKt.info(this, "clear editing title touched");
                title.onEditorAction(6);
                return true;
            }
            if (motionEvent.getAction() == 1) {
                ScreenManagerUtil screenManagerUtil = ScreenManagerUtil.INSTANCE;
                Context context = getContext();
                k.l(context, "context");
                if (screenManagerUtil.getScreenManager(context).isOnStateTransition()) {
                    LogTagBuildersKt.info(this, "ignore close task: isOnStateTransition");
                } else {
                    LogTagBuildersKt.info(this, "close touched " + motionEvent.getX() + " " + motionEvent.getY());
                    BuildersKt__Builders_commonKt.launch$default(ViewExtensionKt.getViewScope(this), null, null, new b3(this, null), 3, null);
                    um.a close = getClose();
                    if (close != null) {
                        close.mo181invoke();
                    }
                }
            }
        }
        return true;
    }

    @Override // eb.u1
    public final void q(AnimatorSet animatorSet, boolean z2) {
        q qVar = this.f6815s;
        if (qVar != null) {
            animatorSet.play(qVar.f3721n.f3711e.c(!z2));
            ViewDataBinding binding = qVar.f3722o.getBinding();
            k.k(binding, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.databinding.OpenFolderColorPaletteBinding");
            bb.k kVar = (bb.k) binding;
            animatorSet.play(kVar.f3702l.a(kVar, z2));
            ViewDataBinding binding2 = qVar.f3723p.getBinding();
            k.k(binding2, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.folder.databinding.OpenFolderPreviewBinding");
            OpenFolderPreview openFolderPreview = ((m) binding2).f3707e;
            openFolderPreview.getClass();
            Property property = View.ALPHA;
            float[] fArr = new float[1];
            fArr[0] = z2 ? 1.0f : 0.0f;
            ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(openFolderPreview, (Property<OpenFolderPreview, Float>) property, fArr);
            objectAnimatorOfFloat.setInterpolator(gb.a.f12109b);
            objectAnimatorOfFloat.setDuration(z2 ? 200L : 150L);
            objectAnimatorOfFloat.setStartDelay(z2 ? 100L : 0L);
            animatorSet.play(objectAnimatorOfFloat);
        }
    }

    @Override // eb.u1
    public final void r(ViewStubProxy viewStubProxy, View view) {
        m mVar;
        q qVar = this.f6815s;
        if (qVar != null) {
            if (k.d(viewStubProxy, qVar.f3716i)) {
                bb.c cVar = (bb.c) DataBindingUtil.getBinding(view);
                if (cVar != null) {
                    cVar.f3682e.setUp(true);
                    cVar.setLifecycleOwner(qVar.getLifecycleOwner());
                    return;
                }
                return;
            }
            if (k.d(viewStubProxy, qVar.f3715h)) {
                e eVar = (e) DataBindingUtil.getBinding(view);
                if (eVar != null) {
                    eVar.f3685e.setUp(false);
                    eVar.setLifecycleOwner(qVar.getLifecycleOwner());
                    return;
                }
                return;
            }
            if (k.d(viewStubProxy, qVar.f3722o)) {
                bb.k kVar = (bb.k) DataBindingUtil.getBinding(view);
                if (kVar != null) {
                    kVar.setLifecycleOwner(qVar.getLifecycleOwner());
                    return;
                }
                return;
            }
            if (!k.d(viewStubProxy, qVar.f3723p) || (mVar = (m) DataBindingUtil.getBinding(view)) == null) {
                return;
            }
            mVar.setLifecycleOwner(qVar.getLifecycleOwner());
        }
    }

    @Override // eb.u1, eb.s1
    public void setTitleEditMode(int i6) {
        post(new n(i6, 5, this));
    }
}
