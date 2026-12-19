package com.google.android.material.floatingactionbutton;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Matrix;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.widget.ImageView;
import androidx.appcompat.widget.h2;
import androidx.appcompat.widget.z;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.google.android.material.appbar.AppBarLayout;
import com.google.android.material.bottomsheet.BottomSheetBehavior;
import com.sec.android.app.launcher.R;
import e6.c;
import java.util.List;
import java.util.WeakHashMap;
import k0.b;
import k0.f;
import k0.g;
import p6.a;
import q6.d;
import q6.e;
import q6.j;
import q6.l;
import r6.q;
import w6.h;
import w6.i;
import w6.k;
import w6.v;
import y0.n0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public class FloatingActionButton extends q implements a, v, b {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ColorStateList f5203h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public PorterDuff.Mode f5204i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ColorStateList f5205j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public PorterDuff.Mode f5206k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public ColorStateList f5207l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f5208m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f5209n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f5210o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f5211p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f5212q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final Rect f5213r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final Rect f5214s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final z f5215t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final w0.a f5216u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public l f5217v;

    public static class Behavior extends BaseBehavior<FloatingActionButton> {
        public Behavior() {
        }

        public Behavior(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
        }
    }

    public FloatingActionButton(Context context, AttributeSet attributeSet) {
        super(k9.a.x0(context, attributeSet, R.attr.floatingActionButtonStyle, 2132018417), attributeSet);
        this.f5213r = new Rect();
        this.f5214s = new Rect();
        Context context2 = getContext();
        TypedArray typedArrayC0 = tm.a.c0(context2, attributeSet, d6.a.f8346l, R.attr.floatingActionButtonStyle, 2132018417, new int[0]);
        this.f5203h = k9.a.E(context2, typedArrayC0, 1);
        this.f5204i = k9.a.k0(typedArrayC0.getInt(2, -1), null);
        this.f5207l = k9.a.E(context2, typedArrayC0, 12);
        this.f5208m = typedArrayC0.getInt(7, -1);
        this.f5209n = typedArrayC0.getDimensionPixelSize(6, 0);
        int dimensionPixelSize = typedArrayC0.getDimensionPixelSize(3, 0);
        float dimension = typedArrayC0.getDimension(4, 0.0f);
        float dimension2 = typedArrayC0.getDimension(9, 0.0f);
        float dimension3 = typedArrayC0.getDimension(11, 0.0f);
        this.f5212q = typedArrayC0.getBoolean(16, false);
        int dimensionPixelSize2 = getResources().getDimensionPixelSize(R.dimen.mtrl_fab_min_touch_target);
        setMaxImageSize(typedArrayC0.getDimensionPixelSize(10, 0));
        c cVarA = c.a(context2, typedArrayC0, 15);
        c cVarA2 = c.a(context2, typedArrayC0, 8);
        i iVar = k.f24725m;
        TypedArray typedArrayObtainStyledAttributes = context2.obtainStyledAttributes(attributeSet, d6.a.w, R.attr.floatingActionButtonStyle, 2132018417);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(0, 0);
        int resourceId2 = typedArrayObtainStyledAttributes.getResourceId(1, 0);
        typedArrayObtainStyledAttributes.recycle();
        k kVar = new k(k.a(context2, resourceId, resourceId2, iVar));
        boolean z2 = typedArrayC0.getBoolean(5, false);
        setEnabled(typedArrayC0.getBoolean(0, true));
        typedArrayC0.recycle();
        z zVar = new z(this);
        this.f5215t = zVar;
        zVar.b(attributeSet, R.attr.floatingActionButtonStyle);
        this.f5216u = new w0.a(this);
        getImpl().n(kVar);
        getImpl().g(this.f5203h, this.f5204i, this.f5207l, dimensionPixelSize);
        getImpl().f20683k = dimensionPixelSize2;
        j impl = getImpl();
        if (impl.f20680h != dimension) {
            impl.f20680h = dimension;
            impl.k(dimension, impl.f20681i, impl.f20682j);
        }
        j impl2 = getImpl();
        if (impl2.f20681i != dimension2) {
            impl2.f20681i = dimension2;
            impl2.k(impl2.f20680h, dimension2, impl2.f20682j);
        }
        j impl3 = getImpl();
        if (impl3.f20682j != dimension3) {
            impl3.f20682j = dimension3;
            impl3.k(impl3.f20680h, impl3.f20681i, dimension3);
        }
        getImpl().f20685m = cVarA;
        getImpl().f20686n = cVarA2;
        getImpl().f20678f = z2;
        setScaleType(ImageView.ScaleType.MATRIX);
    }

    public static int f(int i6, int i10) {
        int mode = View.MeasureSpec.getMode(i10);
        int size = View.MeasureSpec.getSize(i10);
        if (mode == Integer.MIN_VALUE) {
            return Math.min(i6, size);
        }
        if (mode == 0) {
            return i6;
        }
        if (mode == 1073741824) {
            return size;
        }
        throw new IllegalArgumentException();
    }

    private j getImpl() {
        if (this.f5217v == null) {
            this.f5217v = new l(this, new j4.c(28, this));
        }
        return this.f5217v;
    }

    public final int c(int i6) {
        int i10 = this.f5209n;
        if (i10 != 0) {
            return i10;
        }
        Resources resources = getResources();
        if (i6 != -1) {
            return i6 != 1 ? resources.getDimensionPixelSize(R.dimen.design_fab_size_normal) : resources.getDimensionPixelSize(R.dimen.design_fab_size_mini);
        }
        return Math.max(resources.getConfiguration().screenWidthDp, resources.getConfiguration().screenHeightDp) < 470 ? c(1) : c(0);
    }

    public final void d() {
        j impl = getImpl();
        FloatingActionButton floatingActionButton = impl.f20691s;
        if (floatingActionButton.getVisibility() != 0 ? impl.f20690r != 2 : impl.f20690r == 1) {
            return;
        }
        Animator animator = impl.f20684l;
        if (animator != null) {
            animator.cancel();
        }
        WeakHashMap weakHashMap = y0.f25901a;
        FloatingActionButton floatingActionButton2 = impl.f20691s;
        if (!(n0.c(floatingActionButton2) && !floatingActionButton2.isInEditMode())) {
            floatingActionButton.a(4, false);
            return;
        }
        c cVar = impl.f20686n;
        AnimatorSet animatorSetB = cVar != null ? impl.b(cVar, 0.0f, 0.0f, 0.0f) : impl.c(0.0f, 0.4f, 0.4f, j.C, j.D);
        animatorSetB.addListener(new d(impl));
        impl.getClass();
        animatorSetB.start();
    }

    @Override // android.widget.ImageView, android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        getImpl().j(getDrawableState());
    }

    public final void e() {
        PorterDuffColorFilter porterDuffColorFilterE;
        Drawable drawable = getDrawable();
        if (drawable == null) {
            return;
        }
        ColorStateList colorStateList = this.f5205j;
        if (colorStateList == null) {
            drawable.clearColorFilter();
            return;
        }
        int colorForState = colorStateList.getColorForState(getDrawableState(), 0);
        PorterDuff.Mode mode = this.f5206k;
        if (mode == null) {
            mode = PorterDuff.Mode.SRC_IN;
        }
        Drawable drawableMutate = drawable.mutate();
        androidx.appcompat.widget.v vVar = androidx.appcompat.widget.v.f1319b;
        synchronized (androidx.appcompat.widget.v.class) {
            porterDuffColorFilterE = h2.e(colorForState, mode);
        }
        drawableMutate.setColorFilter(porterDuffColorFilterE);
    }

    public final void g() {
        j impl = getImpl();
        if (impl.f20691s.getVisibility() == 0 ? impl.f20690r != 1 : impl.f20690r == 2) {
            return;
        }
        Animator animator = impl.f20684l;
        if (animator != null) {
            animator.cancel();
        }
        boolean z2 = impl.f20685m == null;
        WeakHashMap weakHashMap = y0.f25901a;
        FloatingActionButton floatingActionButton = impl.f20691s;
        boolean z3 = n0.c(floatingActionButton) && !floatingActionButton.isInEditMode();
        Matrix matrix = impl.f20695x;
        if (!z3) {
            floatingActionButton.a(0, false);
            floatingActionButton.setAlpha(1.0f);
            floatingActionButton.setScaleY(1.0f);
            floatingActionButton.setScaleX(1.0f);
            impl.f20688p = 1.0f;
            impl.a(matrix, 1.0f);
            floatingActionButton.setImageMatrix(matrix);
            return;
        }
        if (floatingActionButton.getVisibility() != 0) {
            floatingActionButton.setAlpha(0.0f);
            floatingActionButton.setScaleY(z2 ? 0.4f : 0.0f);
            floatingActionButton.setScaleX(z2 ? 0.4f : 0.0f);
            float f10 = z2 ? 0.4f : 0.0f;
            impl.f20688p = f10;
            impl.a(matrix, f10);
            floatingActionButton.setImageMatrix(matrix);
        }
        c cVar = impl.f20685m;
        AnimatorSet animatorSetB = cVar != null ? impl.b(cVar, 1.0f, 1.0f, 1.0f) : impl.c(1.0f, 1.0f, 1.0f, j.A, j.B);
        animatorSetB.addListener(new e(impl));
        impl.getClass();
        animatorSetB.start();
    }

    @Override // android.view.View
    public ColorStateList getBackgroundTintList() {
        return this.f5203h;
    }

    @Override // android.view.View
    public PorterDuff.Mode getBackgroundTintMode() {
        return this.f5204i;
    }

    @Override // k0.b
    public k0.c getBehavior() {
        return new Behavior();
    }

    public float getCompatElevation() {
        return getImpl().e();
    }

    public float getCompatHoveredFocusedTranslationZ() {
        return getImpl().f20681i;
    }

    public float getCompatPressedTranslationZ() {
        return getImpl().f20682j;
    }

    public Drawable getContentBackground() {
        return getImpl().f20677e;
    }

    public int getCustomSize() {
        return this.f5209n;
    }

    public int getExpandedComponentIdHint() {
        return this.f5216u.f24596b;
    }

    public c getHideMotionSpec() {
        return getImpl().f20686n;
    }

    @Deprecated
    public int getRippleColor() {
        ColorStateList colorStateList = this.f5207l;
        if (colorStateList != null) {
            return colorStateList.getDefaultColor();
        }
        return 0;
    }

    public ColorStateList getRippleColorStateList() {
        return this.f5207l;
    }

    public k getShapeAppearanceModel() {
        k kVar = getImpl().f20673a;
        kVar.getClass();
        return kVar;
    }

    public c getShowMotionSpec() {
        return getImpl().f20685m;
    }

    public int getSize() {
        return this.f5208m;
    }

    public int getSizeDimension() {
        return c(this.f5208m);
    }

    public ColorStateList getSupportBackgroundTintList() {
        return getBackgroundTintList();
    }

    public PorterDuff.Mode getSupportBackgroundTintMode() {
        return getBackgroundTintMode();
    }

    public ColorStateList getSupportImageTintList() {
        return this.f5205j;
    }

    public PorterDuff.Mode getSupportImageTintMode() {
        return this.f5206k;
    }

    public boolean getUseCompatPadding() {
        return this.f5212q;
    }

    @Override // android.widget.ImageView, android.view.View
    public final void jumpDrawablesToCurrentState() {
        super.jumpDrawablesToCurrentState();
        getImpl().h();
    }

    @Override // android.widget.ImageView, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        j impl = getImpl();
        h hVar = impl.f20674b;
        FloatingActionButton floatingActionButton = impl.f20691s;
        if (hVar != null) {
            k9.a.q0(floatingActionButton, hVar);
        }
        if (!(impl instanceof l)) {
            ViewTreeObserver viewTreeObserver = floatingActionButton.getViewTreeObserver();
            if (impl.f20696y == null) {
                impl.f20696y = new g(4, impl);
            }
            viewTreeObserver.addOnPreDrawListener(impl.f20696y);
        }
    }

    @Override // android.widget.ImageView, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        j impl = getImpl();
        ViewTreeObserver viewTreeObserver = impl.f20691s.getViewTreeObserver();
        g gVar = impl.f20696y;
        if (gVar != null) {
            viewTreeObserver.removeOnPreDrawListener(gVar);
            impl.f20696y = null;
        }
    }

    @Override // android.widget.ImageView, android.view.View
    public final void onMeasure(int i6, int i10) {
        int sizeDimension = getSizeDimension();
        this.f5210o = (sizeDimension - this.f5211p) / 2;
        getImpl().q();
        int iMin = Math.min(f(sizeDimension, i6), f(sizeDimension, i10));
        Rect rect = this.f5213r;
        setMeasuredDimension(rect.left + iMin + rect.right, iMin + rect.top + rect.bottom);
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof y6.a)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        y6.a aVar = (y6.a) parcelable;
        super.onRestoreInstanceState(aVar.f10140e);
        Bundle bundle = (Bundle) aVar.f25969i.get("expandableWidgetHelper");
        bundle.getClass();
        w0.a aVar2 = this.f5216u;
        aVar2.getClass();
        aVar2.f24595a = bundle.getBoolean("expanded", false);
        aVar2.f24596b = bundle.getInt("expandedComponentIdHint", 0);
        if (aVar2.f24595a) {
            ViewParent parent = ((View) aVar2.f24597c).getParent();
            if (parent instanceof CoordinatorLayout) {
                ((CoordinatorLayout) parent).i((View) aVar2.f24597c);
            }
        }
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        Parcelable parcelableOnSaveInstanceState = super.onSaveInstanceState();
        if (parcelableOnSaveInstanceState == null) {
            parcelableOnSaveInstanceState = new Bundle();
        }
        y6.a aVar = new y6.a(parcelableOnSaveInstanceState);
        androidx.collection.k kVar = aVar.f25969i;
        w0.a aVar2 = this.f5216u;
        aVar2.getClass();
        Bundle bundle = new Bundle();
        bundle.putBoolean("expanded", aVar2.f24595a);
        bundle.putInt("expandedComponentIdHint", aVar2.f24596b);
        kVar.put("expandableWidgetHelper", bundle);
        return aVar;
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        boolean z2;
        if (motionEvent.getAction() == 0) {
            WeakHashMap weakHashMap = y0.f25901a;
            boolean zC = n0.c(this);
            Rect rect = this.f5214s;
            if (zC) {
                rect.set(0, 0, getWidth(), getHeight());
                int i6 = rect.left;
                Rect rect2 = this.f5213r;
                rect.left = i6 + rect2.left;
                rect.top += rect2.top;
                rect.right -= rect2.right;
                rect.bottom -= rect2.bottom;
                z2 = true;
            } else {
                z2 = false;
            }
            if (z2 && !rect.contains((int) motionEvent.getX(), (int) motionEvent.getY())) {
                return false;
            }
        }
        return super.onTouchEvent(motionEvent);
    }

    @Override // android.view.View
    public void setBackgroundColor(int i6) {
        Log.i("FloatingActionButton", "Setting a custom background is not supported.");
    }

    @Override // android.view.View
    public void setBackgroundDrawable(Drawable drawable) {
        Log.i("FloatingActionButton", "Setting a custom background is not supported.");
    }

    @Override // android.view.View
    public void setBackgroundResource(int i6) {
        Log.i("FloatingActionButton", "Setting a custom background is not supported.");
    }

    @Override // android.view.View
    public void setBackgroundTintList(ColorStateList colorStateList) {
        if (this.f5203h != colorStateList) {
            this.f5203h = colorStateList;
            j impl = getImpl();
            h hVar = impl.f20674b;
            if (hVar != null) {
                hVar.setTintList(colorStateList);
            }
            q6.a aVar = impl.f20676d;
            if (aVar != null) {
                if (colorStateList != null) {
                    aVar.f20636m = colorStateList.getColorForState(aVar.getState(), aVar.f20636m);
                }
                aVar.f20639p = colorStateList;
                aVar.f20637n = true;
                aVar.invalidateSelf();
            }
        }
    }

    @Override // android.view.View
    public void setBackgroundTintMode(PorterDuff.Mode mode) {
        if (this.f5204i != mode) {
            this.f5204i = mode;
            h hVar = getImpl().f20674b;
            if (hVar != null) {
                hVar.setTintMode(mode);
            }
        }
    }

    public void setCompatElevation(float f10) {
        j impl = getImpl();
        if (impl.f20680h != f10) {
            impl.f20680h = f10;
            impl.k(f10, impl.f20681i, impl.f20682j);
        }
    }

    public void setCompatElevationResource(int i6) {
        setCompatElevation(getResources().getDimension(i6));
    }

    public void setCompatHoveredFocusedTranslationZ(float f10) {
        j impl = getImpl();
        if (impl.f20681i != f10) {
            impl.f20681i = f10;
            impl.k(impl.f20680h, f10, impl.f20682j);
        }
    }

    public void setCompatHoveredFocusedTranslationZResource(int i6) {
        setCompatHoveredFocusedTranslationZ(getResources().getDimension(i6));
    }

    public void setCompatPressedTranslationZ(float f10) {
        j impl = getImpl();
        if (impl.f20682j != f10) {
            impl.f20682j = f10;
            impl.k(impl.f20680h, impl.f20681i, f10);
        }
    }

    public void setCompatPressedTranslationZResource(int i6) {
        setCompatPressedTranslationZ(getResources().getDimension(i6));
    }

    public void setCustomSize(int i6) {
        if (i6 < 0) {
            throw new IllegalArgumentException("Custom size must be non-negative");
        }
        if (i6 != this.f5209n) {
            this.f5209n = i6;
            requestLayout();
        }
    }

    @Override // android.view.View
    public void setElevation(float f10) {
        super.setElevation(f10);
        h hVar = getImpl().f20674b;
        if (hVar != null) {
            hVar.j(f10);
        }
    }

    public void setEnsureMinTouchTargetSize(boolean z2) {
        if (z2 != getImpl().f20678f) {
            getImpl().f20678f = z2;
            requestLayout();
        }
    }

    public void setExpandedComponentIdHint(int i6) {
        this.f5216u.f24596b = i6;
    }

    public void setHideMotionSpec(c cVar) {
        getImpl().f20686n = cVar;
    }

    public void setHideMotionSpecResource(int i6) {
        setHideMotionSpec(c.b(getContext(), i6));
    }

    @Override // android.widget.ImageView
    public void setImageDrawable(Drawable drawable) {
        if (getDrawable() != drawable) {
            super.setImageDrawable(drawable);
            j impl = getImpl();
            float f10 = impl.f20688p;
            impl.f20688p = f10;
            Matrix matrix = impl.f20695x;
            impl.a(matrix, f10);
            impl.f20691s.setImageMatrix(matrix);
            if (this.f5205j != null) {
                e();
            }
        }
    }

    @Override // android.widget.ImageView
    public void setImageResource(int i6) {
        this.f5215t.c(i6);
        e();
    }

    public void setMaxImageSize(int i6) {
        this.f5211p = i6;
        j impl = getImpl();
        if (impl.f20689q != i6) {
            impl.f20689q = i6;
            float f10 = impl.f20688p;
            impl.f20688p = f10;
            Matrix matrix = impl.f20695x;
            impl.a(matrix, f10);
            impl.f20691s.setImageMatrix(matrix);
        }
    }

    public void setRippleColor(int i6) {
        setRippleColor(ColorStateList.valueOf(i6));
    }

    @Override // android.view.View
    public void setScaleX(float f10) {
        super.setScaleX(f10);
        getImpl().getClass();
    }

    @Override // android.view.View
    public void setScaleY(float f10) {
        super.setScaleY(f10);
        getImpl().getClass();
    }

    public void setShadowPaddingEnabled(boolean z2) {
        j impl = getImpl();
        impl.f20679g = z2;
        impl.q();
    }

    @Override // w6.v
    public void setShapeAppearanceModel(k kVar) {
        getImpl().n(kVar);
    }

    public void setShowMotionSpec(c cVar) {
        getImpl().f20685m = cVar;
    }

    public void setShowMotionSpecResource(int i6) {
        setShowMotionSpec(c.b(getContext(), i6));
    }

    public void setSize(int i6) {
        this.f5209n = 0;
        if (i6 != this.f5208m) {
            this.f5208m = i6;
            requestLayout();
        }
    }

    public void setSupportBackgroundTintList(ColorStateList colorStateList) {
        setBackgroundTintList(colorStateList);
    }

    public void setSupportBackgroundTintMode(PorterDuff.Mode mode) {
        setBackgroundTintMode(mode);
    }

    public void setSupportImageTintList(ColorStateList colorStateList) {
        if (this.f5205j != colorStateList) {
            this.f5205j = colorStateList;
            e();
        }
    }

    public void setSupportImageTintMode(PorterDuff.Mode mode) {
        if (this.f5206k != mode) {
            this.f5206k = mode;
            e();
        }
    }

    @Override // android.view.View
    public void setTranslationX(float f10) {
        super.setTranslationX(f10);
        getImpl().l();
    }

    @Override // android.view.View
    public void setTranslationY(float f10) {
        super.setTranslationY(f10);
        getImpl().l();
    }

    @Override // android.view.View
    public void setTranslationZ(float f10) {
        super.setTranslationZ(f10);
        getImpl().l();
    }

    public void setUseCompatPadding(boolean z2) {
        if (this.f5212q != z2) {
            this.f5212q = z2;
            getImpl().i();
        }
    }

    @Override // r6.q, android.widget.ImageView, android.view.View
    public void setVisibility(int i6) {
        super.setVisibility(i6);
    }

    public static class BaseBehavior<T extends FloatingActionButton> extends k0.c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Rect f5218a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f5219b;

        public BaseBehavior() {
            this.f5219b = true;
        }

        @Override // k0.c
        public final boolean b(View view, Rect rect) {
            FloatingActionButton floatingActionButton = (FloatingActionButton) view;
            int left = floatingActionButton.getLeft();
            Rect rect2 = floatingActionButton.f5213r;
            rect.set(left + rect2.left, floatingActionButton.getTop() + rect2.top, floatingActionButton.getRight() - rect2.right, floatingActionButton.getBottom() - rect2.bottom);
            return true;
        }

        @Override // k0.c
        public final void d(f fVar) {
            if (fVar.f16005h == 0) {
                fVar.f16005h = 80;
            }
        }

        @Override // k0.c
        public final boolean e(CoordinatorLayout coordinatorLayout, View view, View view2) {
            FloatingActionButton floatingActionButton = (FloatingActionButton) view;
            if (view2 instanceof AppBarLayout) {
                u(coordinatorLayout, (AppBarLayout) view2, floatingActionButton);
            } else {
                ViewGroup.LayoutParams layoutParams = view2.getLayoutParams();
                if (layoutParams instanceof f ? ((f) layoutParams).f15998a instanceof BottomSheetBehavior : false) {
                    v(view2, floatingActionButton);
                }
            }
            return false;
        }

        @Override // k0.c
        public final boolean i(CoordinatorLayout coordinatorLayout, View view, int i6) {
            FloatingActionButton floatingActionButton = (FloatingActionButton) view;
            List listK = coordinatorLayout.k(floatingActionButton);
            int size = listK.size();
            int i10 = 0;
            for (int i11 = 0; i11 < size; i11++) {
                View view2 = (View) listK.get(i11);
                if (!(view2 instanceof AppBarLayout)) {
                    ViewGroup.LayoutParams layoutParams = view2.getLayoutParams();
                    if ((layoutParams instanceof f ? ((f) layoutParams).f15998a instanceof BottomSheetBehavior : false) && v(view2, floatingActionButton)) {
                        break;
                    }
                } else {
                    if (u(coordinatorLayout, (AppBarLayout) view2, floatingActionButton)) {
                        break;
                    }
                }
            }
            coordinatorLayout.r(i6, floatingActionButton);
            Rect rect = floatingActionButton.f5213r;
            if (rect == null || rect.centerX() <= 0 || rect.centerY() <= 0) {
                return true;
            }
            f fVar = (f) floatingActionButton.getLayoutParams();
            int i12 = floatingActionButton.getRight() >= coordinatorLayout.getWidth() - ((ViewGroup.MarginLayoutParams) fVar).rightMargin ? rect.right : floatingActionButton.getLeft() <= ((ViewGroup.MarginLayoutParams) fVar).leftMargin ? -rect.left : 0;
            if (floatingActionButton.getBottom() >= coordinatorLayout.getHeight() - ((ViewGroup.MarginLayoutParams) fVar).bottomMargin) {
                i10 = rect.bottom;
            } else if (floatingActionButton.getTop() <= ((ViewGroup.MarginLayoutParams) fVar).topMargin) {
                i10 = -rect.top;
            }
            if (i10 != 0) {
                WeakHashMap weakHashMap = y0.f25901a;
                floatingActionButton.offsetTopAndBottom(i10);
            }
            if (i12 == 0) {
                return true;
            }
            WeakHashMap weakHashMap2 = y0.f25901a;
            floatingActionButton.offsetLeftAndRight(i12);
            return true;
        }

        public final boolean t(View view, FloatingActionButton floatingActionButton) {
            return this.f5219b && ((f) floatingActionButton.getLayoutParams()).f16003f == view.getId() && floatingActionButton.getUserSetVisibility() == 0;
        }

        public final boolean u(CoordinatorLayout coordinatorLayout, AppBarLayout appBarLayout, FloatingActionButton floatingActionButton) {
            if (!t(appBarLayout, floatingActionButton)) {
                return false;
            }
            if (this.f5218a == null) {
                this.f5218a = new Rect();
            }
            Rect rect = this.f5218a;
            r6.e.a(coordinatorLayout, appBarLayout, rect);
            if (rect.bottom <= appBarLayout.getMinimumHeightForVisibleOverlappingContent()) {
                floatingActionButton.d();
                return true;
            }
            floatingActionButton.g();
            return true;
        }

        public final boolean v(View view, FloatingActionButton floatingActionButton) {
            if (!t(view, floatingActionButton)) {
                return false;
            }
            if (view.getTop() < (floatingActionButton.getHeight() / 2) + ((ViewGroup.MarginLayoutParams) ((f) floatingActionButton.getLayoutParams())).topMargin) {
                floatingActionButton.d();
                return true;
            }
            floatingActionButton.g();
            return true;
        }

        public BaseBehavior(Context context, AttributeSet attributeSet) {
            super(0);
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d6.a.f8347m);
            this.f5219b = typedArrayObtainStyledAttributes.getBoolean(0, true);
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    public void setRippleColor(ColorStateList colorStateList) {
        if (this.f5207l != colorStateList) {
            this.f5207l = colorStateList;
            getImpl().m(this.f5207l);
        }
    }
}
