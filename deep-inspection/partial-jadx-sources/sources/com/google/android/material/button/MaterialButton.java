package com.google.android.material.button;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.os.Parcelable;
import android.support.v4.media.e;
import android.text.Layout;
import android.text.TextPaint;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.Button;
import android.widget.Checkable;
import android.widget.CompoundButton;
import androidx.appcompat.widget.AppCompatButton;
import c1.q;
import f.u0;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.WeakHashMap;
import k6.a;
import k6.c;
import n0.g;
import s0.b;
import w6.k;
import w6.v;
import y0.l0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public class MaterialButton extends AppCompatButton implements Checkable, v {
    public static final int[] w = {R.attr.state_checkable};

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final int[] f5057x = {R.attr.state_checked};

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final c f5058j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final LinkedHashSet f5059k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public a f5060l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public PorterDuff.Mode f5061m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ColorStateList f5062n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Drawable f5063o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f5064p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f5065q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f5066r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f5067s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f5068t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public boolean f5069u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f5070v;

    public MaterialButton(Context context, AttributeSet attributeSet) {
        super(k9.a.x0(context, attributeSet, com.sec.android.app.launcher.R.attr.materialButtonStyle, 2132018602), attributeSet, com.sec.android.app.launcher.R.attr.materialButtonStyle);
        this.f5059k = new LinkedHashSet();
        this.f5068t = false;
        this.f5069u = false;
        Context context2 = getContext();
        TypedArray typedArrayC0 = tm.a.c0(context2, attributeSet, d6.a.f8351q, com.sec.android.app.launcher.R.attr.materialButtonStyle, 2132018602, new int[0]);
        this.f5067s = typedArrayC0.getDimensionPixelSize(12, 0);
        this.f5061m = k9.a.k0(typedArrayC0.getInt(15, -1), PorterDuff.Mode.SRC_IN);
        this.f5062n = k9.a.E(getContext(), typedArrayC0, 14);
        this.f5063o = k9.a.I(getContext(), typedArrayC0, 10);
        this.f5070v = typedArrayC0.getInteger(11, 1);
        this.f5064p = typedArrayC0.getDimensionPixelSize(13, 0);
        c cVar = new c(this, new k(k.b(context2, attributeSet, com.sec.android.app.launcher.R.attr.materialButtonStyle, 2132018602)));
        this.f5058j = cVar;
        cVar.f16141c = typedArrayC0.getDimensionPixelOffset(1, 0);
        cVar.f16142d = typedArrayC0.getDimensionPixelOffset(2, 0);
        cVar.f16143e = typedArrayC0.getDimensionPixelOffset(3, 0);
        cVar.f16144f = typedArrayC0.getDimensionPixelOffset(4, 0);
        if (typedArrayC0.hasValue(8)) {
            int dimensionPixelSize = typedArrayC0.getDimensionPixelSize(8, -1);
            cVar.f16145g = dimensionPixelSize;
            cVar.c(cVar.f16140b.e(dimensionPixelSize));
            cVar.f16154p = true;
        }
        cVar.f16146h = typedArrayC0.getDimensionPixelSize(20, 0);
        cVar.f16147i = k9.a.k0(typedArrayC0.getInt(7, -1), PorterDuff.Mode.SRC_IN);
        cVar.f16148j = k9.a.E(getContext(), typedArrayC0, 6);
        cVar.f16149k = k9.a.E(getContext(), typedArrayC0, 19);
        cVar.f16150l = k9.a.E(getContext(), typedArrayC0, 16);
        cVar.f16155q = typedArrayC0.getBoolean(5, false);
        cVar.f16158t = typedArrayC0.getDimensionPixelSize(9, 0);
        cVar.f16156r = typedArrayC0.getBoolean(21, true);
        WeakHashMap weakHashMap = y0.f25901a;
        int iF = l0.f(this);
        int paddingTop = getPaddingTop();
        int iE = l0.e(this);
        int paddingBottom = getPaddingBottom();
        if (typedArrayC0.hasValue(0)) {
            cVar.f16153o = true;
            setSupportBackgroundTintList(cVar.f16148j);
            setSupportBackgroundTintMode(cVar.f16147i);
        } else {
            cVar.e();
        }
        l0.k(this, iF + cVar.f16141c, paddingTop + cVar.f16143e, iE + cVar.f16142d, paddingBottom + cVar.f16144f);
        typedArrayC0.recycle();
        setCompoundDrawablePadding(this.f5067s);
        c(this.f5063o != null);
    }

    private String getA11yClassName() {
        c cVar = this.f5058j;
        return (cVar != null && cVar.f16155q ? CompoundButton.class : Button.class).getName();
    }

    private Layout.Alignment getActualTextAlignment() {
        int textAlignment = getTextAlignment();
        if (textAlignment == 1) {
            return getGravityTextAlignment();
        }
        if (textAlignment == 6 || textAlignment == 3) {
            return Layout.Alignment.ALIGN_OPPOSITE;
        }
        return textAlignment != 4 ? Layout.Alignment.ALIGN_NORMAL : Layout.Alignment.ALIGN_CENTER;
    }

    private Layout.Alignment getGravityTextAlignment() {
        int gravity = getGravity() & 8388615;
        if (gravity != 1) {
            return (gravity == 5 || gravity == 8388613) ? Layout.Alignment.ALIGN_OPPOSITE : Layout.Alignment.ALIGN_NORMAL;
        }
        return Layout.Alignment.ALIGN_CENTER;
    }

    private int getTextHeight() {
        if (getLineCount() > 1) {
            return getLayout().getHeight();
        }
        TextPaint paint = getPaint();
        String string = getText().toString();
        if (getTransformationMethod() != null) {
            string = getTransformationMethod().getTransformation(string, this).toString();
        }
        Rect rect = new Rect();
        paint.getTextBounds(string, 0, string.length(), rect);
        return Math.min(rect.height(), getLayout().getHeight());
    }

    private int getTextLayoutWidth() {
        int lineCount = getLineCount();
        int iMax = 0;
        for (int i6 = 0; i6 < lineCount; i6++) {
            CharSequence charSequenceSubSequence = getText().subSequence(getLayout().getLineStart(i6), getLayout().getLineEnd(i6));
            TextPaint paint = getPaint();
            String string = charSequenceSubSequence.toString();
            if (getTransformationMethod() != null) {
                string = getTransformationMethod().getTransformation(string, this).toString();
            }
            iMax = Math.max(iMax, Math.min((int) paint.measureText(string), getLayout().getEllipsizedWidth()));
        }
        return iMax;
    }

    public final boolean a() {
        c cVar = this.f5058j;
        return (cVar == null || cVar.f16153o) ? false : true;
    }

    public final void b() {
        int i6 = this.f5070v;
        if (i6 == 1 || i6 == 2) {
            q.e(this, this.f5063o, null, null, null);
            return;
        }
        if (i6 == 3 || i6 == 4) {
            q.e(this, null, null, this.f5063o, null);
            return;
        }
        if (i6 == 16 || i6 == 32) {
            q.e(this, null, this.f5063o, null, null);
        }
    }

    public final void c(boolean z2) {
        Drawable drawable = this.f5063o;
        boolean z3 = true;
        if (drawable != null) {
            Drawable drawableMutate = drawable.mutate();
            this.f5063o = drawableMutate;
            b.h(drawableMutate, this.f5062n);
            PorterDuff.Mode mode = this.f5061m;
            if (mode != null) {
                b.i(this.f5063o, mode);
            }
            int intrinsicWidth = this.f5064p;
            if (intrinsicWidth == 0) {
                intrinsicWidth = this.f5063o.getIntrinsicWidth();
            }
            int intrinsicHeight = this.f5064p;
            if (intrinsicHeight == 0) {
                intrinsicHeight = this.f5063o.getIntrinsicHeight();
            }
            Drawable drawable2 = this.f5063o;
            int i6 = this.f5065q;
            int i10 = this.f5066r;
            drawable2.setBounds(i6, i10, intrinsicWidth + i6, intrinsicHeight + i10);
            this.f5063o.setVisible(true, z2);
        }
        if (z2) {
            b();
            return;
        }
        Drawable[] drawableArrA = q.a(this);
        Drawable drawable3 = drawableArrA[0];
        Drawable drawable4 = drawableArrA[1];
        Drawable drawable5 = drawableArrA[2];
        int i11 = this.f5070v;
        if (!(i11 == 1 || i11 == 2) || drawable3 == this.f5063o) {
            if (!(i11 == 3 || i11 == 4) || drawable5 == this.f5063o) {
                if (!(i11 == 16 || i11 == 32) || drawable4 == this.f5063o) {
                    z3 = false;
                }
            }
        }
        if (z3) {
            b();
        }
    }

    public final void d(int i6, int i10) {
        if (this.f5063o == null || getLayout() == null) {
            return;
        }
        int i11 = this.f5070v;
        boolean z2 = true;
        if (!(i11 == 1 || i11 == 2)) {
            if (!(i11 == 3 || i11 == 4)) {
                if (i11 != 16 && i11 != 32) {
                    z2 = false;
                }
                if (z2) {
                    this.f5065q = 0;
                    if (i11 == 16) {
                        this.f5066r = 0;
                        c(false);
                        return;
                    }
                    int intrinsicHeight = this.f5064p;
                    if (intrinsicHeight == 0) {
                        intrinsicHeight = this.f5063o.getIntrinsicHeight();
                    }
                    int iMax = Math.max(0, (((((i10 - getTextHeight()) - getPaddingTop()) - intrinsicHeight) - this.f5067s) - getPaddingBottom()) / 2);
                    if (this.f5066r != iMax) {
                        this.f5066r = iMax;
                        c(false);
                        return;
                    }
                    return;
                }
                return;
            }
        }
        this.f5066r = 0;
        Layout.Alignment actualTextAlignment = getActualTextAlignment();
        int i12 = this.f5070v;
        if (i12 == 1 || i12 == 3 || ((i12 == 2 && actualTextAlignment == Layout.Alignment.ALIGN_NORMAL) || (i12 == 4 && actualTextAlignment == Layout.Alignment.ALIGN_OPPOSITE))) {
            this.f5065q = 0;
            c(false);
            return;
        }
        int intrinsicWidth = this.f5064p;
        if (intrinsicWidth == 0) {
            intrinsicWidth = this.f5063o.getIntrinsicWidth();
        }
        int textLayoutWidth = i6 - getTextLayoutWidth();
        WeakHashMap weakHashMap = y0.f25901a;
        int iE = (((textLayoutWidth - l0.e(this)) - intrinsicWidth) - this.f5067s) - l0.f(this);
        if (actualTextAlignment == Layout.Alignment.ALIGN_CENTER) {
            iE /= 2;
        }
        if ((l0.d(this) == 1) != (this.f5070v == 4)) {
            iE = -iE;
        }
        if (this.f5065q != iE) {
            this.f5065q = iE;
            c(false);
        }
    }

    @Override // android.view.View
    public ColorStateList getBackgroundTintList() {
        return getSupportBackgroundTintList();
    }

    @Override // android.view.View
    public PorterDuff.Mode getBackgroundTintMode() {
        return getSupportBackgroundTintMode();
    }

    public int getCornerRadius() {
        if (a()) {
            return this.f5058j.f16145g;
        }
        return 0;
    }

    public Drawable getIcon() {
        return this.f5063o;
    }

    public int getIconGravity() {
        return this.f5070v;
    }

    public int getIconPadding() {
        return this.f5067s;
    }

    public int getIconSize() {
        return this.f5064p;
    }

    public ColorStateList getIconTint() {
        return this.f5062n;
    }

    public PorterDuff.Mode getIconTintMode() {
        return this.f5061m;
    }

    public int getInsetBottom() {
        return this.f5058j.f16144f;
    }

    public int getInsetTop() {
        return this.f5058j.f16143e;
    }

    public ColorStateList getRippleColor() {
        if (a()) {
            return this.f5058j.f16150l;
        }
        return null;
    }

    public k getShapeAppearanceModel() {
        if (a()) {
            return this.f5058j.f16140b;
        }
        throw new IllegalStateException("Attempted to get ShapeAppearanceModel from a MaterialButton which has an overwritten background.");
    }

    public ColorStateList getStrokeColor() {
        if (a()) {
            return this.f5058j.f16149k;
        }
        return null;
    }

    public int getStrokeWidth() {
        if (a()) {
            return this.f5058j.f16146h;
        }
        return 0;
    }

    @Override // androidx.appcompat.widget.AppCompatButton
    public ColorStateList getSupportBackgroundTintList() {
        return a() ? this.f5058j.f16148j : super.getSupportBackgroundTintList();
    }

    @Override // androidx.appcompat.widget.AppCompatButton
    public PorterDuff.Mode getSupportBackgroundTintMode() {
        return a() ? this.f5058j.f16147i : super.getSupportBackgroundTintMode();
    }

    @Override // android.widget.Checkable
    public final boolean isChecked() {
        return this.f5068t;
    }

    @Override // android.widget.TextView, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (a()) {
            k9.a.q0(this, this.f5058j.b(false));
        }
    }

    @Override // android.widget.TextView, android.view.View
    public final int[] onCreateDrawableState(int i6) {
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i6 + 2);
        c cVar = this.f5058j;
        if (cVar != null && cVar.f16155q) {
            View.mergeDrawableStates(iArrOnCreateDrawableState, w);
        }
        if (isChecked()) {
            View.mergeDrawableStates(iArrOnCreateDrawableState, f5057x);
        }
        return iArrOnCreateDrawableState;
    }

    @Override // androidx.appcompat.widget.AppCompatButton, android.view.View
    public final void onInitializeAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(accessibilityEvent);
        accessibilityEvent.setClassName(getA11yClassName());
        accessibilityEvent.setChecked(isChecked());
    }

    @Override // androidx.appcompat.widget.AppCompatButton, android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setClassName(getA11yClassName());
        c cVar = this.f5058j;
        accessibilityNodeInfo.setCheckable(cVar != null && cVar.f16155q);
        accessibilityNodeInfo.setChecked(isChecked());
        accessibilityNodeInfo.setClickable(isClickable());
    }

    @Override // androidx.appcompat.widget.AppCompatButton, android.widget.TextView, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        super.onLayout(z2, i6, i10, i11, i12);
        d(getMeasuredWidth(), getMeasuredHeight());
    }

    @Override // android.widget.TextView, android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof k6.b)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        k6.b bVar = (k6.b) parcelable;
        super.onRestoreInstanceState(bVar.f10140e);
        setChecked(bVar.f16138i);
    }

    @Override // android.widget.TextView, android.view.View
    public final Parcelable onSaveInstanceState() {
        k6.b bVar = new k6.b(super.onSaveInstanceState());
        bVar.f16138i = this.f5068t;
        return bVar;
    }

    @Override // androidx.appcompat.widget.AppCompatButton, android.widget.TextView
    public final void onTextChanged(CharSequence charSequence, int i6, int i10, int i11) {
        super.onTextChanged(charSequence, i6, i10, i11);
        d(getMeasuredWidth(), getMeasuredHeight());
    }

    @Override // android.view.View
    public final boolean performClick() {
        if (this.f5058j.f16156r) {
            toggle();
        }
        return super.performClick();
    }

    @Override // android.view.View
    public final void refreshDrawableState() {
        super.refreshDrawableState();
        if (this.f5063o != null) {
            if (this.f5063o.setState(getDrawableState())) {
                invalidate();
            }
        }
    }

    @Override // android.view.View
    public void setBackground(Drawable drawable) {
        setBackgroundDrawable(drawable);
    }

    @Override // android.view.View
    public void setBackgroundColor(int i6) {
        if (!a()) {
            super.setBackgroundColor(i6);
            return;
        }
        c cVar = this.f5058j;
        if (cVar.b(false) != null) {
            cVar.b(false).setTint(i6);
        }
    }

    @Override // androidx.appcompat.widget.AppCompatButton, android.view.View
    public void setBackgroundDrawable(Drawable drawable) {
        if (!a()) {
            super.setBackgroundDrawable(drawable);
            return;
        }
        if (drawable == getBackground()) {
            getBackground().setState(drawable.getState());
            return;
        }
        Log.w("MaterialButton", "MaterialButton manages its own background to control elevation, shape, color and states. Consider using backgroundTint, shapeAppearance and other attributes where available. A custom background will ignore these attributes and you should consider handling interaction states such as pressed, focused and disabled");
        c cVar = this.f5058j;
        cVar.f16153o = true;
        ColorStateList colorStateList = cVar.f16148j;
        MaterialButton materialButton = cVar.f16139a;
        materialButton.setSupportBackgroundTintList(colorStateList);
        materialButton.setSupportBackgroundTintMode(cVar.f16147i);
        super.setBackgroundDrawable(drawable);
    }

    @Override // androidx.appcompat.widget.AppCompatButton, android.view.View
    public void setBackgroundResource(int i6) {
        setBackgroundDrawable(i6 != 0 ? k9.c.E(getContext(), i6) : null);
    }

    @Override // android.view.View
    public void setBackgroundTintList(ColorStateList colorStateList) {
        setSupportBackgroundTintList(colorStateList);
    }

    @Override // android.view.View
    public void setBackgroundTintMode(PorterDuff.Mode mode) {
        setSupportBackgroundTintMode(mode);
    }

    public void setCheckable(boolean z2) {
        if (a()) {
            this.f5058j.f16155q = z2;
        }
    }

    @Override // android.widget.Checkable
    public void setChecked(boolean z2) {
        c cVar = this.f5058j;
        if ((cVar != null && cVar.f16155q) && isEnabled() && this.f5068t != z2) {
            this.f5068t = z2;
            refreshDrawableState();
            if (getParent() instanceof MaterialButtonToggleGroup) {
                MaterialButtonToggleGroup materialButtonToggleGroup = (MaterialButtonToggleGroup) getParent();
                boolean z3 = this.f5068t;
                if (!materialButtonToggleGroup.f5077l) {
                    materialButtonToggleGroup.b(getId(), z3);
                }
            }
            if (this.f5069u) {
                return;
            }
            this.f5069u = true;
            Iterator it = this.f5059k.iterator();
            if (it.hasNext()) {
                e.w(it.next());
                throw null;
            }
            this.f5069u = false;
        }
    }

    public void setCornerRadius(int i6) {
        if (a()) {
            c cVar = this.f5058j;
            if (cVar.f16154p && cVar.f16145g == i6) {
                return;
            }
            cVar.f16145g = i6;
            cVar.f16154p = true;
            cVar.c(cVar.f16140b.e(i6));
        }
    }

    public void setCornerRadiusResource(int i6) {
        if (a()) {
            setCornerRadius(getResources().getDimensionPixelSize(i6));
        }
    }

    @Override // android.view.View
    public void setElevation(float f10) {
        super.setElevation(f10);
        if (a()) {
            this.f5058j.b(false).j(f10);
        }
    }

    public void setIcon(Drawable drawable) {
        if (this.f5063o != drawable) {
            this.f5063o = drawable;
            c(true);
            d(getMeasuredWidth(), getMeasuredHeight());
        }
    }

    public void setIconGravity(int i6) {
        if (this.f5070v != i6) {
            this.f5070v = i6;
            d(getMeasuredWidth(), getMeasuredHeight());
        }
    }

    public void setIconPadding(int i6) {
        if (this.f5067s != i6) {
            this.f5067s = i6;
            setCompoundDrawablePadding(i6);
        }
    }

    public void setIconResource(int i6) {
        setIcon(i6 != 0 ? k9.c.E(getContext(), i6) : null);
    }

    public void setIconSize(int i6) {
        if (i6 < 0) {
            throw new IllegalArgumentException("iconSize cannot be less than 0");
        }
        if (this.f5064p != i6) {
            this.f5064p = i6;
            c(true);
        }
    }

    public void setIconTint(ColorStateList colorStateList) {
        if (this.f5062n != colorStateList) {
            this.f5062n = colorStateList;
            c(false);
        }
    }

    public void setIconTintMode(PorterDuff.Mode mode) {
        if (this.f5061m != mode) {
            this.f5061m = mode;
            c(false);
        }
    }

    public void setIconTintResource(int i6) {
        setIconTint(g.c(getContext(), i6));
    }

    public void setInsetBottom(int i6) {
        c cVar = this.f5058j;
        cVar.d(cVar.f16143e, i6);
    }

    public void setInsetTop(int i6) {
        c cVar = this.f5058j;
        cVar.d(i6, cVar.f16144f);
    }

    public void setInternalBackground(Drawable drawable) {
        super.setBackgroundDrawable(drawable);
    }

    public void setOnPressedChangeListenerInternal(a aVar) {
        this.f5060l = aVar;
    }

    @Override // android.view.View
    public void setPressed(boolean z2) {
        a aVar = this.f5060l;
        if (aVar != null) {
            ((MaterialButtonToggleGroup) ((u0) aVar).f10108h).invalidate();
        }
        super.setPressed(z2);
    }

    public void setRippleColor(ColorStateList colorStateList) {
        if (a()) {
            c cVar = this.f5058j;
            if (cVar.f16150l != colorStateList) {
                cVar.f16150l = colorStateList;
                MaterialButton materialButton = cVar.f16139a;
                if (materialButton.getBackground() instanceof RippleDrawable) {
                    ((RippleDrawable) materialButton.getBackground()).setColor(zn.a.V(colorStateList));
                }
            }
        }
    }

    public void setRippleColorResource(int i6) {
        if (a()) {
            setRippleColor(g.c(getContext(), i6));
        }
    }

    @Override // w6.v
    public void setShapeAppearanceModel(k kVar) {
        if (!a()) {
            throw new IllegalStateException("Attempted to set ShapeAppearanceModel on a MaterialButton which has an overwritten background.");
        }
        this.f5058j.c(kVar);
    }

    public void setShouldDrawSurfaceColorStroke(boolean z2) {
        if (a()) {
            c cVar = this.f5058j;
            cVar.f16152n = z2;
            cVar.f();
        }
    }

    public void setStrokeColor(ColorStateList colorStateList) {
        if (a()) {
            c cVar = this.f5058j;
            if (cVar.f16149k != colorStateList) {
                cVar.f16149k = colorStateList;
                cVar.f();
            }
        }
    }

    public void setStrokeColorResource(int i6) {
        if (a()) {
            setStrokeColor(g.c(getContext(), i6));
        }
    }

    public void setStrokeWidth(int i6) {
        if (a()) {
            c cVar = this.f5058j;
            if (cVar.f16146h != i6) {
                cVar.f16146h = i6;
                cVar.f();
            }
        }
    }

    public void setStrokeWidthResource(int i6) {
        if (a()) {
            setStrokeWidth(getResources().getDimensionPixelSize(i6));
        }
    }

    @Override // androidx.appcompat.widget.AppCompatButton
    public void setSupportBackgroundTintList(ColorStateList colorStateList) {
        if (!a()) {
            super.setSupportBackgroundTintList(colorStateList);
            return;
        }
        c cVar = this.f5058j;
        if (cVar.f16148j != colorStateList) {
            cVar.f16148j = colorStateList;
            if (cVar.b(false) != null) {
                b.h(cVar.b(false), cVar.f16148j);
            }
        }
    }

    @Override // androidx.appcompat.widget.AppCompatButton
    public void setSupportBackgroundTintMode(PorterDuff.Mode mode) {
        if (!a()) {
            super.setSupportBackgroundTintMode(mode);
            return;
        }
        c cVar = this.f5058j;
        if (cVar.f16147i != mode) {
            cVar.f16147i = mode;
            if (cVar.b(false) == null || cVar.f16147i == null) {
                return;
            }
            b.i(cVar.b(false), cVar.f16147i);
        }
    }

    @Override // android.view.View
    public void setTextAlignment(int i6) {
        super.setTextAlignment(i6);
        d(getMeasuredWidth(), getMeasuredHeight());
    }

    public void setToggleCheckedStateOnClick(boolean z2) {
        this.f5058j.f16156r = z2;
    }

    @Override // android.widget.Checkable
    public final void toggle() {
        setChecked(!this.f5068t);
    }
}
