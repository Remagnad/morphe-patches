package com.honeyspace.ui.honeypots.homescreen.droptargetbar;

import android.animation.Animator;
import android.animation.AnimatorInflater;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.appwidget.AppWidgetProviderInfo;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Point;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.VectorDrawable;
import android.util.AttributeSet;
import android.view.DragEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.dynamicanimation.animation.i;
import androidx.dynamicanimation.animation.p;
import androidx.dynamicanimation.animation.q;
import androidx.dynamicanimation.animation.r;
import androidx.recyclerview.widget.a0;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.ui.common.ModelFeature;
import com.honeyspace.ui.common.c;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.common.util.DisplayCutoutUtils;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostView;
import com.honeyspace.ui.honeypots.homescreen.droptargetbar.CancelDropTarget;
import com.samsung.android.graphics.spr.SemPathRenderingDrawable;
import com.sec.android.app.launcher.R;
import gi.k;
import i4.e;
import mm.j;
import tb.b;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class CancelDropTarget extends TextView {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final /* synthetic */ int f6869q = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f6870e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f6871h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public CancelDropTargetBar f6872i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public b f6873j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f6874k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Drawable f6875l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final j f6876m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final j f6877n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final boolean f6878o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public a f6879p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public CancelDropTarget(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, 0);
        k.m(context, "context");
        this.f6876m = e.n(context, 18);
        this.f6877n = e.n(context, 17);
        ModelFeature.Companion.isTabletModel();
        this.f6878o = getResources().getConfiguration().getLayoutDirection() == 1;
    }

    public static void a(CancelDropTarget cancelDropTarget, View view, float f10, float f11) {
        k.m(cancelDropTarget, "this$0");
        k.m(view, "$dropView");
        float x2 = view.getX();
        float y2 = view.getY();
        boolean z2 = cancelDropTarget.f6878o;
        if (!z2 || x2 <= cancelDropTarget.getWidth()) {
            f10 = x2;
        }
        float f12 = -f10;
        float f13 = -y2;
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isTabletModel() || (companion.isFoldModel() && DeviceStatusSource.DefaultImpls.isMainState$default(cancelDropTarget.getDeviceStatusSource(), false, 1, null))) {
            view.setX((cancelDropTarget.getWindowBounds().getInsetsIgnoreCutout().left * f11) + ((((cancelDropTarget.getWindowBounds().getBaseScreenSize().x / 2) * f11) + ((f12 * f11) + f10)) - ((view.getWidth() / 2) * f11)));
            view.setY(((((int) cancelDropTarget.getResources().getDimension(R.dimen.drop_target_cancel_circle_top_padding_width_fold_tablet)) + (companion.isTabletModel() ? cancelDropTarget.getWindowBounds().getCutout().top : 0)) * f11) + (f13 * f11) + y2);
        } else if (cancelDropTarget.e()) {
            view.setX((cancelDropTarget.getWindowBounds().getInsetsIgnoreCutout().left * f11) + ((((cancelDropTarget.getWindowBounds().getBaseScreenSize().x / 2) * f11) + ((f12 * f11) + f10)) - ((view.getWidth() / 2) * f11)));
            view.setY((f13 * f11) + y2);
        } else {
            int fraction = (int) cancelDropTarget.getResources().getFraction(R.fraction.drop_target_shift_left_padding_ratio, cancelDropTarget.getWindowBounds().getBaseScreenSize().x, 1);
            if (z2) {
                int width = cancelDropTarget.getWidth() - fraction;
                Drawable drawable = cancelDropTarget.f6875l;
                k.j(drawable);
                fraction = width - (drawable.getIntrinsicWidth() / 2);
            }
            view.setX(((f12 + fraction) * f11) + f10);
            view.setY((f13 * f11) + y2);
        }
        float f14 = 1.0f - (f11 * 0.9f);
        view.setScaleX(f14);
        view.setScaleY(f14);
    }

    private final DeviceStatusSource getDeviceStatusSource() {
        return (DeviceStatusSource) this.f6877n.getValue();
    }

    private final float getNormalTextSize() {
        return getResources().getDimension(R.dimen.drop_target_cancel_text_size);
    }

    private final WindowBounds getWindowBounds() {
        return (WindowBounds) this.f6876m.getValue();
    }

    private final void setDrawable(int i6) {
        Bitmap bitmap;
        ModelFeature.Companion companion = ModelFeature.Companion;
        int dimension = (int) (companion.isTabletModel() ? getResources().getDimension(R.dimen.drop_target_cancel_image_size) : getResources().getFraction(R.fraction.drop_target_cancel_image_size_ratio, getWindowBounds().getBaseScreenSize().x, 1));
        BitmapDrawable bitmapDrawable = null;
        if (companion.isFoldModel() && DeviceStatusSource.DefaultImpls.isMainState$default(getDeviceStatusSource(), false, 1, null) && !e()) {
            dimension /= 2;
        }
        this.f6875l = getContext().getDrawable(i6);
        Context context = getContext();
        k.l(context, "context");
        SemPathRenderingDrawable semPathRenderingDrawable = this.f6875l;
        if (semPathRenderingDrawable instanceof BitmapDrawable) {
            bitmap = ((BitmapDrawable) semPathRenderingDrawable).getBitmap();
            k.l(bitmap, "d.bitmap");
        } else {
            if (!(semPathRenderingDrawable instanceof SemPathRenderingDrawable)) {
                if (semPathRenderingDrawable instanceof VectorDrawable) {
                    VectorDrawable vectorDrawable = (VectorDrawable) semPathRenderingDrawable;
                    Bitmap bitmapCreateBitmap = Bitmap.createBitmap(vectorDrawable.getIntrinsicWidth(), vectorDrawable.getIntrinsicHeight(), Bitmap.Config.ARGB_8888);
                    k.l(bitmapCreateBitmap, "createBitmap(\n          …GB_8888\n                )");
                    Canvas canvas = new Canvas(bitmapCreateBitmap);
                    vectorDrawable.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
                    vectorDrawable.draw(canvas);
                    bitmap = bitmapCreateBitmap;
                }
                this.f6875l = bitmapDrawable;
            }
            bitmap = semPathRenderingDrawable.getBitmap();
            k.l(bitmap, "d.bitmap");
        }
        bitmap.setDensity(context.getResources().getDisplayMetrics().densityDpi);
        bitmapDrawable = new BitmapDrawable(context.getResources(), Bitmap.createScaledBitmap(bitmap, dimension, dimension, true));
        this.f6875l = bitmapDrawable;
    }

    public final void b(boolean z2) {
        b bVar = this.f6873j;
        k.j(bVar);
        a0 a0Var = new a0(z2, bVar);
        Animator animatorLoadAnimator = AnimatorInflater.loadAnimator(getContext(), z2 ? R.animator.drop_target_cancel_circle_show : R.animator.drop_target_cancel_circle_hide);
        animatorLoadAnimator.addListener(a0Var);
        animatorLoadAnimator.setTarget(bVar);
        animatorLoadAnimator.setDuration(233L);
        animatorLoadAnimator.start();
    }

    public final void c() {
        AnimatorSet animatorSet = new AnimatorSet();
        animatorSet.setDuration(133L);
        DisplayCutoutUtils displayCutoutUtils = DisplayCutoutUtils.INSTANCE;
        Context context = getContext();
        k.l(context, "context");
        if (displayCutoutUtils.needToShiftLayout(context, e()) || (DeviceStatusSource.DefaultImpls.isCoverState$default(getDeviceStatusSource(), false, 1, null) && !e())) {
            Drawable drawable = this.f6875l;
            k.j(drawable);
            setPivotX(drawable.getIntrinsicWidth() / 2.0f);
        } else {
            resetPivot();
        }
        animatorSet.playTogether(ObjectAnimator.ofFloat(this, "scaleX", 0.0f, 1.0f), ObjectAnimator.ofFloat(this, "scaleY", 0.0f, 1.0f));
        animatorSet.start();
    }

    public final void d(boolean z2) {
        float intrinsicWidth;
        AnimatorSet animatorSet = new AnimatorSet();
        animatorSet.setDuration(133L);
        float f10 = z2 ? 1.0f : 1.2f;
        float f11 = z2 ? 1.2f : 1.0f;
        DisplayCutoutUtils displayCutoutUtils = DisplayCutoutUtils.INSTANCE;
        Context context = getContext();
        k.l(context, "context");
        if (displayCutoutUtils.needToShiftLayout(context, e()) || (DeviceStatusSource.DefaultImpls.isCoverState$default(getDeviceStatusSource(), false, 1, null) && !e())) {
            if (this.f6878o) {
                float width = getWidth();
                Drawable drawable = this.f6875l;
                k.j(drawable);
                intrinsicWidth = width - (drawable.getIntrinsicWidth() / 2.0f);
            } else {
                Drawable drawable2 = this.f6875l;
                k.j(drawable2);
                intrinsicWidth = drawable2.getIntrinsicWidth() / 2.0f;
            }
            setPivotX(intrinsicWidth);
            setPivotY(getHeight() / 2.0f);
        } else {
            resetPivot();
        }
        animatorSet.playTogether(ObjectAnimator.ofFloat(this, "scaleX", f10, f11), ObjectAnimator.ofFloat(this, "scaleY", f10, f11));
        animatorSet.start();
    }

    public final boolean e() {
        return getWindowBounds().isLandscape();
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    public final void f(DragEvent dragEvent) {
        int width;
        k.m(dragEvent, "event");
        if (dragEvent.getLocalState() instanceof DragInfo) {
            Object localState = dragEvent.getLocalState();
            k.k(localState, "null cannot be cast to non-null type com.honeyspace.ui.common.drag.DragInfo");
            View view = ((DragInfo) localState).getDragItems().get(0).getView();
            if (view != null) {
                this.f6874k = true;
                Point point = new Point((int) dragEvent.getX(), (int) dragEvent.getY());
                boolean z2 = view instanceof IconView;
                if (z2) {
                    width = ((IconView) view).getIconStyle().getIconSize();
                } else {
                    width = view instanceof HoneyAppWidgetHostView ? ((HoneyAppWidgetHostView) view).getWidth() : 0;
                }
                final ImageView imageView = new ImageView(getContext());
                if (z2) {
                    Drawable icon = ((IconView) view).getIcon();
                    imageView.setImageBitmap(icon != null ? k9.a.v0(icon, 0, 0, 7) : null);
                } else if (view instanceof HoneyAppWidgetHostView) {
                    AppWidgetProviderInfo appWidgetInfo = ((HoneyAppWidgetHostView) view).getAppWidgetInfo();
                    imageView.setImageDrawable(appWidgetInfo != null ? appWidgetInfo.loadPreviewImage(imageView.getContext(), 0) : null);
                }
                int i6 = width / 2;
                imageView.setX((point.x - i6) - getWindowBounds().getInsetsIgnoreCutout().left);
                imageView.setY(point.y - i6);
                CancelDropTargetBar cancelDropTargetBar = this.f6872i;
                if (cancelDropTargetBar != null) {
                    cancelDropTargetBar.addView(imageView, new ViewGroup.LayoutParams(width, getHeight()));
                }
                ViewGroup.LayoutParams layoutParams = getLayoutParams();
                k.l(layoutParams, "layoutParams");
                imageView.measure(View.MeasureSpec.makeMeasureSpec(layoutParams.width, Integer.MIN_VALUE), View.MeasureSpec.makeMeasureSpec(layoutParams.height, Integer.MIN_VALUE));
                if (this.f6872i != null) {
                    q qVar = new q(new p());
                    final float x2 = imageView.getX();
                    qVar.b(new i() { // from class: tb.a
                        @Override // androidx.dynamicanimation.animation.i
                        public final void a(androidx.dynamicanimation.animation.k kVar, float f10, float f11) {
                            CancelDropTarget.a(this.f23014a, imageView, x2, f10);
                        }
                    });
                    qVar.a(new c(imageView, (Object) this, 3));
                    r rVar = new r();
                    rVar.b(200.0f);
                    rVar.a(0.78f);
                    qVar.f1943s = rVar;
                    qVar.e(0.002f);
                    qVar.g(0.0f);
                    qVar.k(1.0f);
                    b(false);
                }
            }
        }
    }

    public final void g(int i6) {
        setText(R.string.cancel);
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isTabletModel() || ((companion.isFoldModel() && DeviceStatusSource.DefaultImpls.isMainState$default(getDeviceStatusSource(), false, 1, null)) || e())) {
            setGravity(17);
        } else {
            int fraction = (int) getResources().getFraction(R.fraction.drop_target_shift_horizontal_margin_ratio, getWindowBounds().getBaseScreenSize().x, 1);
            int fraction2 = (int) getResources().getFraction(R.fraction.drop_target_shift_left_padding_ratio, getWindowBounds().getBaseScreenSize().x, 1);
            setWidth(getWindowBounds().getBaseScreenSize().x - (fraction * 2));
            setHeight(i6);
            setPadding(fraction2, 0, 0, 0);
            setGravity(8388627);
        }
        setCompoundDrawablesRelativeWithIntrinsicBounds(this.f6875l, (Drawable) null, (Drawable) null, (Drawable) null);
        b bVar = this.f6873j;
        if (bVar != null) {
            bVar.b(getWidth());
        }
    }

    public final boolean getCancelActive() {
        return this.f6870e;
    }

    public final boolean getCancelVisible() {
        return this.f6871h;
    }

    public final a getOnHidden() {
        return this.f6879p;
    }

    public final void h() {
        DisplayCutoutUtils displayCutoutUtils = DisplayCutoutUtils.INSTANCE;
        Context context = getContext();
        k.l(context, "context");
        float dimension = (displayCutoutUtils.needToShiftLayout(context, e()) || (DeviceStatusSource.DefaultImpls.isCoverState$default(getDeviceStatusSource(), false, 1, null) && !e())) ? getResources().getDimension(R.dimen.drop_target_cancel_shifted_left_text_size) : getNormalTextSize();
        float f10 = getResources().getConfiguration().fontScale;
        float f11 = dimension / f10;
        if (f10 > 1.0f) {
            f10 = 1.0f;
        }
        float f12 = f11 * f10;
        float fraction = getResources().getFraction(R.fraction.drop_target_height_ratio_in_page_top, getWindowBounds().getWidth(), 1);
        if (f12 > fraction) {
            f12 = fraction;
        }
        setTextSize(0, f12);
    }

    @Override // android.view.View
    public final void onFinishInflate() {
        super.onFinishInflate();
        WindowBounds windowBounds = getWindowBounds();
        Context context = getContext();
        k.l(context, "context");
        windowBounds.update(context);
        setContentDescription(getText());
        setDrawable(R.drawable.ic_remove_no_shadow);
    }

    public final void setCancelActive(boolean z2) {
        this.f6870e = z2;
    }

    public final void setCancelVisible(boolean z2) {
        this.f6871h = z2;
    }

    public final void setDropTargetBar(CancelDropTargetBar cancelDropTargetBar) {
        k.m(cancelDropTargetBar, "cancelDropTargetBar");
        this.f6872i = cancelDropTargetBar;
    }

    public final void setOnHidden(a aVar) {
        this.f6879p = aVar;
    }
}
