package com.google.android.material.chip;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.InsetDrawable;
import android.graphics.drawable.RippleDrawable;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.PointerIcon;
import android.view.View;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.CompoundButton;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatCheckBox;
import com.android.systemui.plugins.subscreen.PluginSubScreen;
import java.lang.ref.WeakReference;
import java.util.Arrays;
import java.util.Locale;
import java.util.WeakHashMap;
import m6.a;
import m6.b;
import m6.c;
import m6.d;
import m6.e;
import n0.g;
import r6.h;
import r6.i;
import r6.m;
import s0.f;
import w0.l;
import w6.k;
import w6.v;
import y0.k0;
import y0.l0;
import y0.q0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public class Chip extends AppCompatCheckBox implements d, v, i {
    public static final Rect D = new Rect();
    public static final int[] E = {R.attr.state_selected};
    public static final int[] F = {R.attr.state_checkable};
    public final Rect A;
    public final RectF B;
    public final a C;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public e f5082k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public InsetDrawable f5083l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public RippleDrawable f5084m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public View.OnClickListener f5085n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public CompoundButton.OnCheckedChangeListener f5086o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public h f5087p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f5088q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f5089r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f5090s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f5091t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public boolean f5092u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f5093v;
    public int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public CharSequence f5094x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final c f5095y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f5096z;

    public Chip(Context context, AttributeSet attributeSet) {
        int resourceId;
        super(k9.a.x0(context, attributeSet, com.sec.android.app.launcher.R.attr.chipStyle, 2132018616), attributeSet, com.sec.android.app.launcher.R.attr.chipStyle);
        this.A = new Rect();
        this.B = new RectF();
        int i6 = 0;
        this.C = new a(i6, this);
        Context context2 = getContext();
        int i10 = 1;
        if (attributeSet != null) {
            if (attributeSet.getAttributeValue("http://schemas.android.com/apk/res/android", "background") != null) {
                Log.w("Chip", "Do not set the background; Chip manages its own background drawable.");
            }
            if (attributeSet.getAttributeValue("http://schemas.android.com/apk/res/android", "drawableLeft") != null) {
                throw new UnsupportedOperationException("Please set left drawable using R.attr#chipIcon.");
            }
            if (attributeSet.getAttributeValue("http://schemas.android.com/apk/res/android", "drawableStart") != null) {
                throw new UnsupportedOperationException("Please set start drawable using R.attr#chipIcon.");
            }
            if (attributeSet.getAttributeValue("http://schemas.android.com/apk/res/android", "drawableEnd") != null) {
                throw new UnsupportedOperationException("Please set end drawable using R.attr#closeIcon.");
            }
            if (attributeSet.getAttributeValue("http://schemas.android.com/apk/res/android", "drawableRight") != null) {
                throw new UnsupportedOperationException("Please set end drawable using R.attr#closeIcon.");
            }
            if (!attributeSet.getAttributeBooleanValue("http://schemas.android.com/apk/res/android", "singleLine", true) || attributeSet.getAttributeIntValue("http://schemas.android.com/apk/res/android", "lines", 1) != 1 || attributeSet.getAttributeIntValue("http://schemas.android.com/apk/res/android", "minLines", 1) != 1 || attributeSet.getAttributeIntValue("http://schemas.android.com/apk/res/android", "maxLines", 1) != 1) {
                throw new UnsupportedOperationException("Chip does not support multi-line text");
            }
            if (attributeSet.getAttributeIntValue("http://schemas.android.com/apk/res/android", "gravity", 8388627) != 8388627) {
                Log.w("Chip", "Chip text must be vertically center and start aligned");
            }
        }
        e eVar = new e(context2, attributeSet);
        Context context3 = eVar.f17498k0;
        int[] iArr = d6.a.f8339e;
        TypedArray typedArrayC0 = tm.a.c0(context3, attributeSet, iArr, com.sec.android.app.launcher.R.attr.chipStyle, 2132018616, new int[0]);
        eVar.L0 = typedArrayC0.hasValue(37);
        Context context4 = eVar.f17498k0;
        ColorStateList colorStateListE = k9.a.E(context4, typedArrayC0, 24);
        if (eVar.D != colorStateListE) {
            eVar.D = colorStateListE;
            eVar.onStateChange(eVar.getState());
        }
        ColorStateList colorStateListE2 = k9.a.E(context4, typedArrayC0, 11);
        if (eVar.E != colorStateListE2) {
            eVar.E = colorStateListE2;
            eVar.onStateChange(eVar.getState());
        }
        float dimension = typedArrayC0.getDimension(19, 0.0f);
        if (eVar.F != dimension) {
            eVar.F = dimension;
            eVar.invalidateSelf();
            eVar.v();
        }
        if (typedArrayC0.hasValue(12)) {
            eVar.B(typedArrayC0.getDimension(12, 0.0f));
        }
        eVar.G(k9.a.E(context4, typedArrayC0, 22));
        eVar.H(typedArrayC0.getDimension(23, 0.0f));
        eVar.Q(k9.a.E(context4, typedArrayC0, 36));
        String text = typedArrayC0.getText(5);
        text = text == null ? "" : text;
        boolean zEquals = TextUtils.equals(eVar.K, text);
        m mVar = eVar.f17504q0;
        if (!zEquals) {
            eVar.K = text;
            mVar.f21309d = true;
            eVar.invalidateSelf();
            eVar.v();
        }
        t6.e eVar2 = (!typedArrayC0.hasValue(0) || (resourceId = typedArrayC0.getResourceId(0, 0)) == 0) ? null : new t6.e(context4, resourceId);
        eVar2.f22796k = typedArrayC0.getDimension(1, eVar2.f22796k);
        mVar.b(eVar2, context4);
        int i11 = typedArrayC0.getInt(3, 0);
        if (i11 == 1) {
            eVar.I0 = TextUtils.TruncateAt.START;
        } else if (i11 == 2) {
            eVar.I0 = TextUtils.TruncateAt.MIDDLE;
        } else if (i11 == 3) {
            eVar.I0 = TextUtils.TruncateAt.END;
        }
        eVar.F(typedArrayC0.getBoolean(18, false));
        if (attributeSet != null && attributeSet.getAttributeValue("http://schemas.android.com/apk/res-auto", "chipIconEnabled") != null && attributeSet.getAttributeValue("http://schemas.android.com/apk/res-auto", "chipIconVisible") == null) {
            eVar.F(typedArrayC0.getBoolean(15, false));
        }
        eVar.C(k9.a.I(context4, typedArrayC0, 14));
        if (typedArrayC0.hasValue(17)) {
            eVar.E(k9.a.E(context4, typedArrayC0, 17));
        }
        eVar.D(typedArrayC0.getDimension(16, -1.0f));
        eVar.N(typedArrayC0.getBoolean(31, false));
        if (attributeSet != null && attributeSet.getAttributeValue("http://schemas.android.com/apk/res-auto", "closeIconEnabled") != null && attributeSet.getAttributeValue("http://schemas.android.com/apk/res-auto", "closeIconVisible") == null) {
            eVar.N(typedArrayC0.getBoolean(26, false));
        }
        eVar.I(k9.a.I(context4, typedArrayC0, 25));
        eVar.M(k9.a.E(context4, typedArrayC0, 30));
        eVar.K(typedArrayC0.getDimension(28, 0.0f));
        eVar.x(typedArrayC0.getBoolean(6, false));
        eVar.A(typedArrayC0.getBoolean(10, false));
        if (attributeSet != null && attributeSet.getAttributeValue("http://schemas.android.com/apk/res-auto", "checkedIconEnabled") != null && attributeSet.getAttributeValue("http://schemas.android.com/apk/res-auto", "checkedIconVisible") == null) {
            eVar.A(typedArrayC0.getBoolean(8, false));
        }
        eVar.y(k9.a.I(context4, typedArrayC0, 7));
        if (typedArrayC0.hasValue(9)) {
            eVar.z(k9.a.E(context4, typedArrayC0, 9));
        }
        eVar.f17489a0 = e6.c.a(context4, typedArrayC0, 39);
        eVar.f17490b0 = e6.c.a(context4, typedArrayC0, 33);
        float dimension2 = typedArrayC0.getDimension(21, 0.0f);
        if (eVar.f17491c0 != dimension2) {
            eVar.f17491c0 = dimension2;
            eVar.invalidateSelf();
            eVar.v();
        }
        eVar.P(typedArrayC0.getDimension(35, 0.0f));
        eVar.O(typedArrayC0.getDimension(34, 0.0f));
        float dimension3 = typedArrayC0.getDimension(41, 0.0f);
        if (eVar.f0 != dimension3) {
            eVar.f0 = dimension3;
            eVar.invalidateSelf();
            eVar.v();
        }
        float dimension4 = typedArrayC0.getDimension(40, 0.0f);
        if (eVar.f17494g0 != dimension4) {
            eVar.f17494g0 = dimension4;
            eVar.invalidateSelf();
            eVar.v();
        }
        eVar.L(typedArrayC0.getDimension(29, 0.0f));
        eVar.J(typedArrayC0.getDimension(27, 0.0f));
        float dimension5 = typedArrayC0.getDimension(13, 0.0f);
        if (eVar.f17497j0 != dimension5) {
            eVar.f17497j0 = dimension5;
            eVar.invalidateSelf();
            eVar.v();
        }
        eVar.K0 = typedArrayC0.getDimensionPixelSize(4, Integer.MAX_VALUE);
        typedArrayC0.recycle();
        TypedArray typedArrayC1 = tm.a.c0(context2, attributeSet, iArr, com.sec.android.app.launcher.R.attr.chipStyle, 2132018616, new int[0]);
        this.f5092u = typedArrayC1.getBoolean(32, false);
        this.w = (int) Math.ceil(typedArrayC1.getDimension(20, (float) Math.ceil(k9.a.v(getContext(), 48))));
        typedArrayC1.recycle();
        setChipDrawable(eVar);
        WeakHashMap weakHashMap = y0.f25901a;
        eVar.j(q0.i(this));
        TypedArray typedArrayC2 = tm.a.c0(context2, attributeSet, iArr, com.sec.android.app.launcher.R.attr.chipStyle, 2132018616, new int[0]);
        boolean zHasValue = typedArrayC2.hasValue(37);
        typedArrayC2.recycle();
        this.f5095y = new c(this, this);
        e();
        if (!zHasValue) {
            setOutlineProvider(new b(this, i6));
        }
        setChecked(this.f5088q);
        setText(eVar.K);
        setEllipsize(eVar.I0);
        h();
        if (!this.f5082k.J0) {
            setLines(1);
            setHorizontallyScrolling(true);
        }
        setGravity(8388627);
        g();
        if (this.f5092u) {
            setMinHeight(this.w);
        }
        this.f5093v = l0.d(this);
        super.setOnCheckedChangeListener(new p4.d(i10, this));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public RectF getCloseIconTouchBounds() {
        RectF rectF = this.B;
        rectF.setEmpty();
        if (d() && this.f5085n != null) {
            e eVar = this.f5082k;
            Rect bounds = eVar.getBounds();
            rectF.setEmpty();
            if (eVar.T()) {
                float f10 = eVar.f17497j0 + eVar.f17496i0 + eVar.U + eVar.f17495h0 + eVar.f17494g0;
                if (s0.c.a(eVar) == 0) {
                    float f11 = bounds.right;
                    rectF.right = f11;
                    rectF.left = f11 - f10;
                } else {
                    float f12 = bounds.left;
                    rectF.left = f12;
                    rectF.right = f12 + f10;
                }
                rectF.top = bounds.top;
                rectF.bottom = bounds.bottom;
            }
        }
        return rectF;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public Rect getCloseIconTouchBoundsInt() {
        RectF closeIconTouchBounds = getCloseIconTouchBounds();
        int i6 = (int) closeIconTouchBounds.left;
        int i10 = (int) closeIconTouchBounds.top;
        int i11 = (int) closeIconTouchBounds.right;
        int i12 = (int) closeIconTouchBounds.bottom;
        Rect rect = this.A;
        rect.set(i6, i10, i11, i12);
        return rect;
    }

    private t6.e getTextAppearance() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.f17504q0.f21311f;
        }
        return null;
    }

    private void setCloseIconHovered(boolean z2) {
        if (this.f5090s != z2) {
            this.f5090s = z2;
            refreshDrawableState();
        }
    }

    private void setCloseIconPressed(boolean z2) {
        if (this.f5089r != z2) {
            this.f5089r = z2;
            refreshDrawableState();
        }
    }

    public final void c(int i6) {
        this.w = i6;
        if (!this.f5092u) {
            InsetDrawable insetDrawable = this.f5083l;
            if (insetDrawable == null) {
                f();
                return;
            } else {
                if (insetDrawable != null) {
                    this.f5083l = null;
                    setMinWidth(0);
                    setMinHeight((int) getChipMinHeight());
                    f();
                    return;
                }
                return;
            }
        }
        int iMax = Math.max(0, i6 - ((int) this.f5082k.F));
        int iMax2 = Math.max(0, i6 - this.f5082k.getIntrinsicWidth());
        if (iMax2 <= 0 && iMax <= 0) {
            InsetDrawable insetDrawable2 = this.f5083l;
            if (insetDrawable2 == null) {
                f();
                return;
            } else {
                if (insetDrawable2 != null) {
                    this.f5083l = null;
                    setMinWidth(0);
                    setMinHeight((int) getChipMinHeight());
                    f();
                    return;
                }
                return;
            }
        }
        int i10 = iMax2 > 0 ? iMax2 / 2 : 0;
        int i11 = iMax > 0 ? iMax / 2 : 0;
        if (this.f5083l != null) {
            Rect rect = new Rect();
            this.f5083l.getPadding(rect);
            if (rect.top == i11 && rect.bottom == i11 && rect.left == i10 && rect.right == i10) {
                f();
                return;
            }
        }
        if (getMinHeight() != i6) {
            setMinHeight(i6);
        }
        if (getMinWidth() != i6) {
            setMinWidth(i6);
        }
        this.f5083l = new InsetDrawable((Drawable) this.f5082k, i10, i11, i10, i11);
        f();
    }

    public final boolean d() {
        e eVar = this.f5082k;
        if (eVar != null) {
            Object obj = eVar.R;
            if (obj == null) {
                obj = null;
            } else if (obj instanceof s0.e) {
                ((f) ((s0.e) obj)).getClass();
                obj = null;
            }
            if (obj != null) {
                return true;
            }
        }
        return false;
    }

    @Override // android.view.View
    public final boolean dispatchHoverEvent(MotionEvent motionEvent) {
        if (this.f5096z) {
            return this.f5095y.dispatchHoverEvent(motionEvent) || super.dispatchHoverEvent(motionEvent);
        }
        return super.dispatchHoverEvent(motionEvent);
    }

    @Override // android.view.View
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        if (!this.f5096z) {
            return super.dispatchKeyEvent(keyEvent);
        }
        c cVar = this.f5095y;
        if (!cVar.dispatchKeyEvent(keyEvent) || cVar.getKeyboardFocusedVirtualViewId() == Integer.MIN_VALUE) {
            return super.dispatchKeyEvent(keyEvent);
        }
        return true;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r2v0, types: [boolean, int] */
    @Override // androidx.appcompat.widget.AppCompatCheckBox, android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final void drawableStateChanged() {
        int i6;
        super.drawableStateChanged();
        e eVar = this.f5082k;
        boolean zW = false;
        if (eVar != null && e.u(eVar.R)) {
            e eVar2 = this.f5082k;
            ?? IsEnabled = isEnabled();
            int i10 = IsEnabled;
            if (this.f5091t) {
                i10 = IsEnabled + 1;
            }
            int i11 = i10;
            if (this.f5090s) {
                i11 = i10 + 1;
            }
            int i12 = i11;
            if (this.f5089r) {
                i12 = i11 + 1;
            }
            int i13 = i12;
            if (isChecked()) {
                i13 = i12 + 1;
            }
            int[] iArr = new int[i13];
            if (isEnabled()) {
                iArr[0] = 16842910;
                i6 = 1;
            } else {
                i6 = 0;
            }
            if (this.f5091t) {
                iArr[i6] = 16842908;
                i6++;
            }
            if (this.f5090s) {
                iArr[i6] = 16843623;
                i6++;
            }
            if (this.f5089r) {
                iArr[i6] = 16842919;
                i6++;
            }
            if (isChecked()) {
                iArr[i6] = 16842913;
            }
            if (!Arrays.equals(eVar2.E0, iArr)) {
                eVar2.E0 = iArr;
                if (eVar2.T()) {
                    zW = eVar2.w(eVar2.getState(), iArr);
                }
            }
        }
        if (zW) {
            invalidate();
        }
    }

    public final void e() {
        if (d()) {
            e eVar = this.f5082k;
            if ((eVar != null && eVar.Q) && this.f5085n != null) {
                y0.j(this, this.f5095y);
                this.f5096z = true;
                return;
            }
        }
        y0.j(this, null);
        this.f5096z = false;
    }

    public final void f() {
        this.f5084m = new RippleDrawable(zn.a.V(this.f5082k.J), getBackgroundDrawable(), null);
        e eVar = this.f5082k;
        if (eVar.F0) {
            eVar.F0 = false;
            eVar.G0 = null;
            eVar.onStateChange(eVar.getState());
        }
        RippleDrawable rippleDrawable = this.f5084m;
        WeakHashMap weakHashMap = y0.f25901a;
        k0.q(this, rippleDrawable);
        g();
    }

    public final void g() {
        e eVar;
        if (TextUtils.isEmpty(getText()) || (eVar = this.f5082k) == null) {
            return;
        }
        int iR = (int) (eVar.r() + eVar.f17497j0 + eVar.f17494g0);
        e eVar2 = this.f5082k;
        int iQ = (int) (eVar2.q() + eVar2.f17491c0 + eVar2.f0);
        if (this.f5083l != null) {
            Rect rect = new Rect();
            this.f5083l.getPadding(rect);
            iQ += rect.left;
            iR += rect.right;
        }
        int paddingTop = getPaddingTop();
        int paddingBottom = getPaddingBottom();
        WeakHashMap weakHashMap = y0.f25901a;
        l0.k(this, iQ, paddingTop, iR, paddingBottom);
    }

    @Override // android.widget.CheckBox, android.widget.CompoundButton, android.widget.Button, android.widget.TextView, android.view.View
    public CharSequence getAccessibilityClassName() {
        if (!TextUtils.isEmpty(this.f5094x)) {
            return this.f5094x;
        }
        e eVar = this.f5082k;
        if (!(eVar != null && eVar.W)) {
            return isClickable() ? "android.widget.Button" : "android.view.View";
        }
        ViewParent parent = getParent();
        return ((parent instanceof ChipGroup) && ((ChipGroup) parent).f5100n.f21240d) ? "android.widget.RadioButton" : "android.widget.Button";
    }

    public Drawable getBackgroundDrawable() {
        InsetDrawable insetDrawable = this.f5083l;
        return insetDrawable == null ? this.f5082k : insetDrawable;
    }

    public Drawable getCheckedIcon() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.Y;
        }
        return null;
    }

    public ColorStateList getCheckedIconTint() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.Z;
        }
        return null;
    }

    public ColorStateList getChipBackgroundColor() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.E;
        }
        return null;
    }

    public float getChipCornerRadius() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return Math.max(0.0f, eVar.s());
        }
        return 0.0f;
    }

    public Drawable getChipDrawable() {
        return this.f5082k;
    }

    public float getChipEndPadding() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.f17497j0;
        }
        return 0.0f;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public Drawable getChipIcon() {
        Drawable drawable;
        e eVar = this.f5082k;
        if (eVar == null || (drawable = eVar.M) == 0) {
            return null;
        }
        if (!(drawable instanceof s0.e)) {
            return drawable;
        }
        ((f) ((s0.e) drawable)).getClass();
        return null;
    }

    public float getChipIconSize() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.O;
        }
        return 0.0f;
    }

    public ColorStateList getChipIconTint() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.N;
        }
        return null;
    }

    public float getChipMinHeight() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.F;
        }
        return 0.0f;
    }

    public float getChipStartPadding() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.f17491c0;
        }
        return 0.0f;
    }

    public ColorStateList getChipStrokeColor() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.H;
        }
        return null;
    }

    public float getChipStrokeWidth() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.I;
        }
        return 0.0f;
    }

    @Deprecated
    public CharSequence getChipText() {
        return getText();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public Drawable getCloseIcon() {
        Drawable drawable;
        e eVar = this.f5082k;
        if (eVar == null || (drawable = eVar.R) == 0) {
            return null;
        }
        if (!(drawable instanceof s0.e)) {
            return drawable;
        }
        ((f) ((s0.e) drawable)).getClass();
        return null;
    }

    public CharSequence getCloseIconContentDescription() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.V;
        }
        return null;
    }

    public float getCloseIconEndPadding() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.f17496i0;
        }
        return 0.0f;
    }

    public float getCloseIconSize() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.U;
        }
        return 0.0f;
    }

    public float getCloseIconStartPadding() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.f17495h0;
        }
        return 0.0f;
    }

    public ColorStateList getCloseIconTint() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.T;
        }
        return null;
    }

    @Override // android.widget.TextView
    public TextUtils.TruncateAt getEllipsize() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.I0;
        }
        return null;
    }

    @Override // android.widget.TextView, android.view.View
    public final void getFocusedRect(Rect rect) {
        if (this.f5096z) {
            c cVar = this.f5095y;
            if (cVar.getKeyboardFocusedVirtualViewId() == 1 || cVar.getAccessibilityFocusedVirtualViewId() == 1) {
                rect.set(getCloseIconTouchBoundsInt());
                return;
            }
        }
        super.getFocusedRect(rect);
    }

    public e6.c getHideMotionSpec() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.f17490b0;
        }
        return null;
    }

    public float getIconEndPadding() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.f17493e0;
        }
        return 0.0f;
    }

    public float getIconStartPadding() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.f17492d0;
        }
        return 0.0f;
    }

    public ColorStateList getRippleColor() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.J;
        }
        return null;
    }

    public k getShapeAppearanceModel() {
        return this.f5082k.f24705e.f24684a;
    }

    public e6.c getShowMotionSpec() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.f17489a0;
        }
        return null;
    }

    public float getTextEndPadding() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.f17494g0;
        }
        return 0.0f;
    }

    public float getTextStartPadding() {
        e eVar = this.f5082k;
        if (eVar != null) {
            return eVar.f0;
        }
        return 0.0f;
    }

    public final void h() {
        TextPaint paint = getPaint();
        e eVar = this.f5082k;
        if (eVar != null) {
            paint.drawableState = eVar.getState();
        }
        t6.e textAppearance = getTextAppearance();
        if (textAppearance != null) {
            textAppearance.e(getContext(), paint, this.C);
        }
    }

    @Override // android.widget.TextView, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        k9.a.q0(this, this.f5082k);
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final int[] onCreateDrawableState(int i6) {
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i6 + 2);
        if (isChecked()) {
            View.mergeDrawableStates(iArrOnCreateDrawableState, E);
        }
        e eVar = this.f5082k;
        if (eVar != null && eVar.W) {
            View.mergeDrawableStates(iArrOnCreateDrawableState, F);
        }
        return iArrOnCreateDrawableState;
    }

    @Override // android.widget.TextView, android.view.View
    public final void onFocusChanged(boolean z2, int i6, Rect rect) {
        super.onFocusChanged(z2, i6, rect);
        if (this.f5096z) {
            this.f5095y.onFocusChanged(z2, i6, rect);
        }
    }

    @Override // android.view.View
    public final boolean onHoverEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 7) {
            setCloseIconHovered(getCloseIconTouchBounds().contains(motionEvent.getX(), motionEvent.getY()));
        } else if (actionMasked == 10) {
            setCloseIconHovered(false);
        }
        return super.onHoverEvent(motionEvent);
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        int i6;
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setClassName(getAccessibilityClassName());
        e eVar = this.f5082k;
        accessibilityNodeInfo.setCheckable(eVar != null && eVar.W);
        accessibilityNodeInfo.setClickable(isClickable());
        if (getParent() instanceof ChipGroup) {
            ChipGroup chipGroup = (ChipGroup) getParent();
            if (!chipGroup.f21288i) {
                i6 = -1;
                break;
            }
            int i10 = 0;
            i6 = 0;
            while (true) {
                if (i10 >= chipGroup.getChildCount()) {
                    i6 = -1;
                    break;
                }
                View childAt = chipGroup.getChildAt(i10);
                if (childAt instanceof Chip) {
                    if (!(chipGroup.getChildAt(i10).getVisibility() == 0)) {
                        continue;
                    } else if (((Chip) childAt) == this) {
                        break;
                    } else {
                        i6++;
                    }
                }
                i10++;
            }
            Object tag = getTag(com.sec.android.app.launcher.R.id.row_index_key);
            accessibilityNodeInfo.setCollectionItemInfo((AccessibilityNodeInfo.CollectionItemInfo) androidx.recyclerview.widget.y0.d(tag instanceof Integer ? ((Integer) tag).intValue() : -1, 1, i6, 1, isChecked()).f3551e);
        }
    }

    @Override // android.widget.Button, android.widget.TextView, android.view.View
    public final PointerIcon onResolvePointerIcon(MotionEvent motionEvent, int i6) {
        if (getCloseIconTouchBounds().contains(motionEvent.getX(), motionEvent.getY()) && isEnabled()) {
            return PointerIcon.getSystemIcon(getContext(), PluginSubScreen.BIOMETRIC_TYPE_FINGERPRINT);
        }
        return null;
    }

    @Override // android.widget.TextView, android.view.View
    public final void onRtlPropertiesChanged(int i6) {
        super.onRtlPropertiesChanged(i6);
        if (this.f5093v != i6) {
            this.f5093v = i6;
            g();
        }
    }

    @Override // android.widget.TextView, android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        boolean z2;
        int actionMasked = motionEvent.getActionMasked();
        boolean zContains = getCloseIconTouchBounds().contains(motionEvent.getX(), motionEvent.getY());
        if (actionMasked != 0) {
            if (actionMasked != 1) {
                if (actionMasked != 2) {
                    if (actionMasked != 3) {
                    }
                } else if (this.f5089r) {
                    if (!zContains) {
                        setCloseIconPressed(false);
                    }
                    z2 = true;
                }
                z2 = false;
            } else {
                if (this.f5089r) {
                    playSoundEffect(0);
                    View.OnClickListener onClickListener = this.f5085n;
                    if (onClickListener != null) {
                        onClickListener.onClick(this);
                    }
                    if (this.f5096z) {
                        this.f5095y.sendEventForVirtualView(1, 1);
                    }
                    z2 = true;
                }
                setCloseIconPressed(false);
            }
            z2 = false;
            setCloseIconPressed(false);
        } else if (zContains) {
            setCloseIconPressed(true);
            z2 = true;
        } else {
            z2 = false;
        }
        return z2 || super.onTouchEvent(motionEvent);
    }

    public void setAccessibilityClassName(CharSequence charSequence) {
        this.f5094x = charSequence;
    }

    @Override // android.view.View
    public void setBackground(Drawable drawable) {
        if (drawable == getBackgroundDrawable() || drawable == this.f5084m) {
            super.setBackground(drawable);
        } else {
            Log.w("Chip", "Do not set the background; Chip manages its own background drawable.");
        }
    }

    @Override // android.view.View
    public void setBackgroundColor(int i6) {
        Log.w("Chip", "Do not set the background color; Chip manages its own background drawable.");
    }

    @Override // androidx.appcompat.widget.AppCompatCheckBox, android.view.View
    public void setBackgroundDrawable(Drawable drawable) {
        if (drawable == getBackgroundDrawable() || drawable == this.f5084m) {
            super.setBackgroundDrawable(drawable);
        } else {
            Log.w("Chip", "Do not set the background drawable; Chip manages its own background drawable.");
        }
    }

    @Override // androidx.appcompat.widget.AppCompatCheckBox, android.view.View
    public void setBackgroundResource(int i6) {
        Log.w("Chip", "Do not set the background resource; Chip manages its own background drawable.");
    }

    @Override // android.view.View
    public void setBackgroundTintList(ColorStateList colorStateList) {
        Log.w("Chip", "Do not set the background tint list; Chip manages its own background drawable.");
    }

    @Override // android.view.View
    public void setBackgroundTintMode(PorterDuff.Mode mode) {
        Log.w("Chip", "Do not set the background tint mode; Chip manages its own background drawable.");
    }

    public void setCheckable(boolean z2) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.x(z2);
        }
    }

    public void setCheckableResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.x(eVar.f17498k0.getResources().getBoolean(i6));
        }
    }

    @Override // android.widget.CompoundButton, android.widget.Checkable
    public void setChecked(boolean z2) {
        e eVar = this.f5082k;
        if (eVar == null) {
            this.f5088q = z2;
        } else if (eVar.W) {
            super.setChecked(z2);
        }
    }

    public void setCheckedIcon(Drawable drawable) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.y(drawable);
        }
    }

    @Deprecated
    public void setCheckedIconEnabled(boolean z2) {
        setCheckedIconVisible(z2);
    }

    @Deprecated
    public void setCheckedIconEnabledResource(int i6) {
        setCheckedIconVisible(i6);
    }

    public void setCheckedIconResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.y(k9.c.E(eVar.f17498k0, i6));
        }
    }

    public void setCheckedIconTint(ColorStateList colorStateList) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.z(colorStateList);
        }
    }

    public void setCheckedIconTintResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.z(g.c(eVar.f17498k0, i6));
        }
    }

    public void setCheckedIconVisible(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.A(eVar.f17498k0.getResources().getBoolean(i6));
        }
    }

    public void setChipBackgroundColor(ColorStateList colorStateList) {
        e eVar = this.f5082k;
        if (eVar == null || eVar.E == colorStateList) {
            return;
        }
        eVar.E = colorStateList;
        eVar.onStateChange(eVar.getState());
    }

    public void setChipBackgroundColorResource(int i6) {
        ColorStateList colorStateListC;
        e eVar = this.f5082k;
        if (eVar == null || eVar.E == (colorStateListC = g.c(eVar.f17498k0, i6))) {
            return;
        }
        eVar.E = colorStateListC;
        eVar.onStateChange(eVar.getState());
    }

    @Deprecated
    public void setChipCornerRadius(float f10) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.B(f10);
        }
    }

    @Deprecated
    public void setChipCornerRadiusResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.B(eVar.f17498k0.getResources().getDimension(i6));
        }
    }

    public void setChipDrawable(e eVar) {
        e eVar2 = this.f5082k;
        if (eVar2 != eVar) {
            if (eVar2 != null) {
                eVar2.H0 = new WeakReference(null);
            }
            this.f5082k = eVar;
            eVar.J0 = false;
            eVar.H0 = new WeakReference(this);
            c(this.w);
        }
    }

    public void setChipEndPadding(float f10) {
        e eVar = this.f5082k;
        if (eVar == null || eVar.f17497j0 == f10) {
            return;
        }
        eVar.f17497j0 = f10;
        eVar.invalidateSelf();
        eVar.v();
    }

    public void setChipEndPaddingResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            float dimension = eVar.f17498k0.getResources().getDimension(i6);
            if (eVar.f17497j0 != dimension) {
                eVar.f17497j0 = dimension;
                eVar.invalidateSelf();
                eVar.v();
            }
        }
    }

    public void setChipIcon(Drawable drawable) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.C(drawable);
        }
    }

    @Deprecated
    public void setChipIconEnabled(boolean z2) {
        setChipIconVisible(z2);
    }

    @Deprecated
    public void setChipIconEnabledResource(int i6) {
        setChipIconVisible(i6);
    }

    public void setChipIconResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.C(k9.c.E(eVar.f17498k0, i6));
        }
    }

    public void setChipIconSize(float f10) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.D(f10);
        }
    }

    public void setChipIconSizeResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.D(eVar.f17498k0.getResources().getDimension(i6));
        }
    }

    public void setChipIconTint(ColorStateList colorStateList) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.E(colorStateList);
        }
    }

    public void setChipIconTintResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.E(g.c(eVar.f17498k0, i6));
        }
    }

    public void setChipIconVisible(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.F(eVar.f17498k0.getResources().getBoolean(i6));
        }
    }

    public void setChipMinHeight(float f10) {
        e eVar = this.f5082k;
        if (eVar == null || eVar.F == f10) {
            return;
        }
        eVar.F = f10;
        eVar.invalidateSelf();
        eVar.v();
    }

    public void setChipMinHeightResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            float dimension = eVar.f17498k0.getResources().getDimension(i6);
            if (eVar.F != dimension) {
                eVar.F = dimension;
                eVar.invalidateSelf();
                eVar.v();
            }
        }
    }

    public void setChipStartPadding(float f10) {
        e eVar = this.f5082k;
        if (eVar == null || eVar.f17491c0 == f10) {
            return;
        }
        eVar.f17491c0 = f10;
        eVar.invalidateSelf();
        eVar.v();
    }

    public void setChipStartPaddingResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            float dimension = eVar.f17498k0.getResources().getDimension(i6);
            if (eVar.f17491c0 != dimension) {
                eVar.f17491c0 = dimension;
                eVar.invalidateSelf();
                eVar.v();
            }
        }
    }

    public void setChipStrokeColor(ColorStateList colorStateList) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.G(colorStateList);
        }
    }

    public void setChipStrokeColorResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.G(g.c(eVar.f17498k0, i6));
        }
    }

    public void setChipStrokeWidth(float f10) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.H(f10);
        }
    }

    public void setChipStrokeWidthResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.H(eVar.f17498k0.getResources().getDimension(i6));
        }
    }

    @Deprecated
    public void setChipText(CharSequence charSequence) {
        setText(charSequence);
    }

    @Deprecated
    public void setChipTextResource(int i6) {
        setText(getResources().getString(i6));
    }

    public void setCloseIcon(Drawable drawable) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.I(drawable);
        }
        e();
    }

    public void setCloseIconContentDescription(CharSequence charSequence) {
        e eVar = this.f5082k;
        if (eVar == null || eVar.V == charSequence) {
            return;
        }
        String str = w0.c.f24603d;
        Locale locale = Locale.getDefault();
        int i6 = l.f24621a;
        w0.c cVar = w0.k.a(locale) == 1 ? w0.c.f24606g : w0.c.f24605f;
        eVar.V = cVar.c(charSequence, cVar.f24609c);
        eVar.invalidateSelf();
    }

    @Deprecated
    public void setCloseIconEnabled(boolean z2) {
        setCloseIconVisible(z2);
    }

    @Deprecated
    public void setCloseIconEnabledResource(int i6) {
        setCloseIconVisible(i6);
    }

    public void setCloseIconEndPadding(float f10) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.J(f10);
        }
    }

    public void setCloseIconEndPaddingResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.J(eVar.f17498k0.getResources().getDimension(i6));
        }
    }

    public void setCloseIconResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.I(k9.c.E(eVar.f17498k0, i6));
        }
        e();
    }

    public void setCloseIconSize(float f10) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.K(f10);
        }
    }

    public void setCloseIconSizeResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.K(eVar.f17498k0.getResources().getDimension(i6));
        }
    }

    public void setCloseIconStartPadding(float f10) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.L(f10);
        }
    }

    public void setCloseIconStartPaddingResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.L(eVar.f17498k0.getResources().getDimension(i6));
        }
    }

    public void setCloseIconTint(ColorStateList colorStateList) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.M(colorStateList);
        }
    }

    public void setCloseIconTintResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.M(g.c(eVar.f17498k0, i6));
        }
    }

    public void setCloseIconVisible(int i6) {
        setCloseIconVisible(getResources().getBoolean(i6));
    }

    @Override // androidx.appcompat.widget.AppCompatCheckBox, android.widget.TextView
    public final void setCompoundDrawables(Drawable drawable, Drawable drawable2, Drawable drawable3, Drawable drawable4) {
        if (drawable != null) {
            throw new UnsupportedOperationException("Please set start drawable using R.attr#chipIcon.");
        }
        if (drawable3 != null) {
            throw new UnsupportedOperationException("Please set end drawable using R.attr#closeIcon.");
        }
        super.setCompoundDrawables(drawable, drawable2, drawable3, drawable4);
    }

    @Override // androidx.appcompat.widget.AppCompatCheckBox, android.widget.TextView
    public final void setCompoundDrawablesRelative(Drawable drawable, Drawable drawable2, Drawable drawable3, Drawable drawable4) {
        if (drawable != null) {
            throw new UnsupportedOperationException("Please set start drawable using R.attr#chipIcon.");
        }
        if (drawable3 != null) {
            throw new UnsupportedOperationException("Please set end drawable using R.attr#closeIcon.");
        }
        super.setCompoundDrawablesRelative(drawable, drawable2, drawable3, drawable4);
    }

    @Override // android.widget.TextView
    public final void setCompoundDrawablesRelativeWithIntrinsicBounds(int i6, int i10, int i11, int i12) {
        if (i6 != 0) {
            throw new UnsupportedOperationException("Please set start drawable using R.attr#chipIcon.");
        }
        if (i11 != 0) {
            throw new UnsupportedOperationException("Please set end drawable using R.attr#closeIcon.");
        }
        super.setCompoundDrawablesRelativeWithIntrinsicBounds(i6, i10, i11, i12);
    }

    @Override // android.widget.TextView
    public final void setCompoundDrawablesWithIntrinsicBounds(int i6, int i10, int i11, int i12) {
        if (i6 != 0) {
            throw new UnsupportedOperationException("Please set start drawable using R.attr#chipIcon.");
        }
        if (i11 != 0) {
            throw new UnsupportedOperationException("Please set end drawable using R.attr#closeIcon.");
        }
        super.setCompoundDrawablesWithIntrinsicBounds(i6, i10, i11, i12);
    }

    @Override // android.view.View
    public void setElevation(float f10) {
        super.setElevation(f10);
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.j(f10);
        }
    }

    @Override // android.widget.TextView
    public void setEllipsize(TextUtils.TruncateAt truncateAt) {
        if (this.f5082k == null) {
            return;
        }
        if (truncateAt == TextUtils.TruncateAt.MARQUEE) {
            throw new UnsupportedOperationException("Text within a chip are not allowed to scroll.");
        }
        super.setEllipsize(truncateAt);
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.I0 = truncateAt;
        }
    }

    public void setEnsureMinTouchTargetSize(boolean z2) {
        this.f5092u = z2;
        c(this.w);
    }

    @Override // android.widget.TextView
    public void setGravity(int i6) {
        if (i6 != 8388627) {
            Log.w("Chip", "Chip text must be vertically center and start aligned");
        } else {
            super.setGravity(i6);
        }
    }

    public void setHideMotionSpec(e6.c cVar) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.f17490b0 = cVar;
        }
    }

    public void setHideMotionSpecResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.f17490b0 = e6.c.b(eVar.f17498k0, i6);
        }
    }

    public void setIconEndPadding(float f10) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.O(f10);
        }
    }

    public void setIconEndPaddingResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.O(eVar.f17498k0.getResources().getDimension(i6));
        }
    }

    public void setIconStartPadding(float f10) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.P(f10);
        }
    }

    public void setIconStartPaddingResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.P(eVar.f17498k0.getResources().getDimension(i6));
        }
    }

    @Override // r6.i
    public void setInternalOnCheckedChangeListener(h hVar) {
        this.f5087p = hVar;
    }

    @Override // android.view.View
    public void setLayoutDirection(int i6) {
        if (this.f5082k == null) {
            return;
        }
        super.setLayoutDirection(i6);
    }

    @Override // android.widget.TextView
    public void setLines(int i6) {
        if (i6 > 1) {
            throw new UnsupportedOperationException("Chip does not support multi-line text");
        }
        super.setLines(i6);
    }

    @Override // android.widget.TextView
    public void setMaxLines(int i6) {
        if (i6 > 1) {
            throw new UnsupportedOperationException("Chip does not support multi-line text");
        }
        super.setMaxLines(i6);
    }

    @Override // android.widget.TextView
    public void setMaxWidth(int i6) {
        super.setMaxWidth(i6);
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.K0 = i6;
        }
    }

    @Override // android.widget.TextView
    public void setMinLines(int i6) {
        if (i6 > 1) {
            throw new UnsupportedOperationException("Chip does not support multi-line text");
        }
        super.setMinLines(i6);
    }

    @Override // android.widget.CompoundButton
    public void setOnCheckedChangeListener(CompoundButton.OnCheckedChangeListener onCheckedChangeListener) {
        this.f5086o = onCheckedChangeListener;
    }

    public void setOnCloseIconClickListener(View.OnClickListener onClickListener) {
        this.f5085n = onClickListener;
        e();
    }

    public void setRippleColor(ColorStateList colorStateList) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.Q(colorStateList);
        }
        if (this.f5082k.F0) {
            return;
        }
        f();
    }

    public void setRippleColorResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.Q(g.c(eVar.f17498k0, i6));
            if (this.f5082k.F0) {
                return;
            }
            f();
        }
    }

    @Override // w6.v
    public void setShapeAppearanceModel(k kVar) {
        this.f5082k.setShapeAppearanceModel(kVar);
    }

    public void setShowMotionSpec(e6.c cVar) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.f17489a0 = cVar;
        }
    }

    public void setShowMotionSpecResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.f17489a0 = e6.c.b(eVar.f17498k0, i6);
        }
    }

    @Override // android.widget.TextView
    public void setSingleLine(boolean z2) {
        if (!z2) {
            throw new UnsupportedOperationException("Chip does not support multi-line text");
        }
        super.setSingleLine(z2);
    }

    @Override // android.widget.TextView
    public final void setText(CharSequence charSequence, TextView.BufferType bufferType) {
        e eVar = this.f5082k;
        if (eVar == null) {
            return;
        }
        if (charSequence == null) {
            charSequence = "";
        }
        super.setText(eVar.J0 ? null : charSequence, bufferType);
        e eVar2 = this.f5082k;
        if (eVar2 == null || TextUtils.equals(eVar2.K, charSequence)) {
            return;
        }
        eVar2.K = charSequence;
        eVar2.f17504q0.f21309d = true;
        eVar2.invalidateSelf();
        eVar2.v();
    }

    public void setTextAppearance(t6.e eVar) {
        e eVar2 = this.f5082k;
        if (eVar2 != null) {
            eVar2.f17504q0.b(eVar, eVar2.f17498k0);
        }
        h();
    }

    public void setTextAppearanceResource(int i6) {
        setTextAppearance(getContext(), i6);
    }

    public void setTextEndPadding(float f10) {
        e eVar = this.f5082k;
        if (eVar == null || eVar.f17494g0 == f10) {
            return;
        }
        eVar.f17494g0 = f10;
        eVar.invalidateSelf();
        eVar.v();
    }

    public void setTextEndPaddingResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            float dimension = eVar.f17498k0.getResources().getDimension(i6);
            if (eVar.f17494g0 != dimension) {
                eVar.f17494g0 = dimension;
                eVar.invalidateSelf();
                eVar.v();
            }
        }
    }

    @Override // android.widget.TextView
    public final void setTextSize(int i6, float f10) {
        super.setTextSize(i6, f10);
        e eVar = this.f5082k;
        if (eVar != null) {
            float fApplyDimension = TypedValue.applyDimension(i6, f10, getResources().getDisplayMetrics());
            m mVar = eVar.f17504q0;
            t6.e eVar2 = mVar.f21311f;
            if (eVar2 != null) {
                eVar2.f22796k = fApplyDimension;
                mVar.f21306a.setTextSize(fApplyDimension);
                eVar.a();
            }
        }
        h();
    }

    public void setTextStartPadding(float f10) {
        e eVar = this.f5082k;
        if (eVar == null || eVar.f0 == f10) {
            return;
        }
        eVar.f0 = f10;
        eVar.invalidateSelf();
        eVar.v();
    }

    public void setTextStartPaddingResource(int i6) {
        e eVar = this.f5082k;
        if (eVar != null) {
            float dimension = eVar.f17498k0.getResources().getDimension(i6);
            if (eVar.f0 != dimension) {
                eVar.f0 = dimension;
                eVar.invalidateSelf();
                eVar.v();
            }
        }
    }

    public void setCloseIconVisible(boolean z2) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.N(z2);
        }
        e();
    }

    public void setCheckedIconVisible(boolean z2) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.A(z2);
        }
    }

    public void setChipIconVisible(boolean z2) {
        e eVar = this.f5082k;
        if (eVar != null) {
            eVar.F(z2);
        }
    }

    @Override // android.widget.TextView
    public final void setCompoundDrawablesRelativeWithIntrinsicBounds(Drawable drawable, Drawable drawable2, Drawable drawable3, Drawable drawable4) {
        if (drawable != null) {
            throw new UnsupportedOperationException("Please set start drawable using R.attr#chipIcon.");
        }
        if (drawable3 == null) {
            super.setCompoundDrawablesRelativeWithIntrinsicBounds(drawable, drawable2, drawable3, drawable4);
            return;
        }
        throw new UnsupportedOperationException("Please set end drawable using R.attr#closeIcon.");
    }

    @Override // android.widget.TextView
    public final void setCompoundDrawablesWithIntrinsicBounds(Drawable drawable, Drawable drawable2, Drawable drawable3, Drawable drawable4) {
        if (drawable != null) {
            throw new UnsupportedOperationException("Please set left drawable using R.attr#chipIcon.");
        }
        if (drawable3 == null) {
            super.setCompoundDrawablesWithIntrinsicBounds(drawable, drawable2, drawable3, drawable4);
            return;
        }
        throw new UnsupportedOperationException("Please set right drawable using R.attr#closeIcon.");
    }

    @Override // android.widget.TextView
    public final void setTextAppearance(Context context, int i6) {
        super.setTextAppearance(context, i6);
        e eVar = this.f5082k;
        if (eVar != null) {
            Context context2 = eVar.f17498k0;
            eVar.f17504q0.b(new t6.e(context2, i6), context2);
        }
        h();
    }

    @Override // android.widget.TextView
    public void setTextAppearance(int i6) {
        super.setTextAppearance(i6);
        e eVar = this.f5082k;
        if (eVar != null) {
            Context context = eVar.f17498k0;
            eVar.f17504q0.b(new t6.e(context, i6), context);
        }
        h();
    }
}
