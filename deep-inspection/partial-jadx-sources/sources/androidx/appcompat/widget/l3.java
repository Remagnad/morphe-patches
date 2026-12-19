package androidx.appcompat.widget;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.Gravity;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.Checkable;
import android.widget.CheckedTextView;
import android.widget.TextView;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public abstract class l3 extends TextView implements Checkable {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final int[] f1147s = {R.attr.state_checked};

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f1148e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f1149h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Drawable f1150i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ColorStateList f1151j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public PorterDuff.Mode f1152k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f1153l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f1154m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f1155n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f1156o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int f1157p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f1158q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f1159r;

    public l3(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, R.attr.textViewStyle, 0);
        this.f1151j = null;
        this.f1152k = null;
        this.f1153l = false;
        this.f1154m = false;
        this.f1157p = 8388611;
        int[] iArr = d.a.f8216l;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, iArr, R.attr.textViewStyle, 0);
        try {
            saveAttributeDataForStyleable(context, iArr, attributeSet, typedArrayObtainStyledAttributes, R.attr.textViewStyle, 0);
            Drawable drawable = typedArrayObtainStyledAttributes.getDrawable(1);
            if (drawable != null) {
                setCheckMarkDrawable(drawable);
            }
            if (typedArrayObtainStyledAttributes.hasValue(3)) {
                this.f1152k = h1.b(typedArrayObtainStyledAttributes.getInt(3, -1), this.f1152k);
                this.f1154m = true;
            }
            if (typedArrayObtainStyledAttributes.hasValue(2)) {
                this.f1151j = typedArrayObtainStyledAttributes.getColorStateList(2);
                this.f1153l = true;
            }
            this.f1157p = typedArrayObtainStyledAttributes.getInt(5, 8388611);
            setChecked(typedArrayObtainStyledAttributes.getBoolean(0, false));
            typedArrayObtainStyledAttributes.recycle();
            this.f1159r = context.getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_checked_text_padding);
            a();
        } catch (Throwable th2) {
            typedArrayObtainStyledAttributes.recycle();
            throw th2;
        }
    }

    private void setBasePadding(boolean z2) {
        if (z2) {
            this.f1155n = getPaddingLeft();
        } else {
            this.f1155n = getPaddingRight();
        }
    }

    public final void a() {
        Drawable drawable = this.f1150i;
        if (drawable != null) {
            if (this.f1153l || this.f1154m) {
                Drawable drawableMutate = drawable.mutate();
                this.f1150i = drawableMutate;
                if (this.f1153l) {
                    drawableMutate.setTintList(this.f1151j);
                }
                if (this.f1154m) {
                    this.f1150i.setTintMode(this.f1152k);
                }
                if (this.f1150i.isStateful()) {
                    this.f1150i.setState(getDrawableState());
                }
            }
        }
    }

    public final boolean b() {
        WeakHashMap weakHashMap = y0.y0.f25901a;
        return (Gravity.getAbsoluteGravity(this.f1157p, y0.l0.d(this)) & 7) == 3;
    }

    public final void c(Drawable drawable, int i6) {
        Drawable drawable2 = this.f1150i;
        if (drawable2 != null) {
            drawable2.setCallback(null);
            unscheduleDrawable(this.f1150i);
        }
        this.f1158q = drawable != this.f1150i;
        if (drawable != null) {
            drawable.setCallback(this);
            drawable.setVisible(getVisibility() == 0, false);
            drawable.setState(f1147s);
            setMinHeight(drawable.getIntrinsicHeight());
            this.f1156o = drawable.getIntrinsicWidth();
            drawable.setState(getDrawableState());
        } else {
            this.f1156o = 0;
        }
        this.f1150i = drawable;
        this.f1149h = i6;
        a();
        Method methodC = k9.c.C(View.class, "hidden_resolvePadding", new Class[0]);
        if (methodC != null) {
            k9.c.m0(this, methodC, new Object[0]);
        }
        setBasePadding(b());
    }

    @Override // android.widget.TextView, android.view.View
    public final void drawableHotspotChanged(float f10, float f11) {
        super.drawableHotspotChanged(f10, f11);
        Drawable drawable = this.f1150i;
        if (drawable != null) {
            s0.b.e(drawable, f10, f11);
        }
    }

    @Override // android.widget.TextView, android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        Drawable drawable = this.f1150i;
        if (drawable != null && drawable.isStateful() && drawable.setState(getDrawableState())) {
            invalidateDrawable(drawable);
        }
    }

    @Override // android.widget.TextView, android.view.View
    public CharSequence getAccessibilityClassName() {
        return CheckedTextView.class.getName();
    }

    public Drawable getCheckMarkDrawable() {
        return this.f1150i;
    }

    public ColorStateList getCheckMarkTintList() {
        return this.f1151j;
    }

    public PorterDuff.Mode getCheckMarkTintMode() {
        return this.f1152k;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x002c  */
    @Override // android.widget.TextView, android.view.View, android.graphics.drawable.Drawable.Callback
    public final void invalidateDrawable(Drawable drawable) {
        boolean zBooleanValue;
        super.invalidateDrawable(drawable);
        if (verifyDrawable(drawable)) {
            Rect bounds = drawable.getBounds();
            if (y4.a(this)) {
                Field fieldB = k9.c.B(TextView.class, "mSingleLine");
                if (fieldB != null) {
                    Object objU = k9.c.u(this, fieldB);
                    if (objU instanceof Boolean) {
                        zBooleanValue = ((Boolean) objU).booleanValue();
                    } else {
                        zBooleanValue = false;
                    }
                } else {
                    zBooleanValue = false;
                }
                if (zBooleanValue) {
                    invalidate(bounds.left, bounds.top, bounds.right, bounds.bottom);
                }
            }
        }
    }

    @Override // android.widget.Checkable
    public final boolean isChecked() {
        return this.f1148e;
    }

    @Override // android.widget.TextView, android.view.View
    public final void jumpDrawablesToCurrentState() {
        super.jumpDrawablesToCurrentState();
        Drawable drawable = this.f1150i;
        if (drawable != null) {
            drawable.jumpToCurrentState();
        }
    }

    @Override // android.widget.TextView, android.view.View
    public final int[] onCreateDrawableState(int i6) {
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i6 + 1);
        if (isChecked()) {
            View.mergeDrawableStates(iArrOnCreateDrawableState, f1147s);
        }
        return iArrOnCreateDrawableState;
    }

    @Override // android.widget.TextView, android.view.View
    public final void onDraw(Canvas canvas) {
        int height;
        int i6;
        int i10;
        super.onDraw(canvas);
        Drawable drawable = this.f1150i;
        if (drawable != null) {
            int gravity = getGravity() & 112;
            int intrinsicHeight = drawable.getIntrinsicHeight();
            if (gravity != 16) {
                height = gravity != 80 ? 0 : getHeight() - intrinsicHeight;
            } else {
                height = (getHeight() - intrinsicHeight) / 2;
            }
            boolean zB = b();
            int width = getWidth();
            int i11 = intrinsicHeight + height;
            if (zB) {
                i10 = this.f1155n;
                i6 = this.f1156o + i10;
            } else {
                i6 = width - this.f1155n;
                i10 = i6 - this.f1156o;
            }
            int scrollX = getScrollX();
            if (y4.a(this)) {
                drawable.setBounds(scrollX + i10, height, scrollX + i6, i11);
            } else {
                drawable.setBounds(i10, height, i6, i11);
            }
            drawable.draw(canvas);
            Drawable background = getBackground();
            if (background != null) {
                s0.b.f(background, i10 + scrollX, height, scrollX + i6, i11);
            }
        }
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(accessibilityEvent);
        accessibilityEvent.setChecked(this.f1148e);
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setCheckable(true);
        accessibilityNodeInfo.setChecked(this.f1148e);
    }

    @Override // android.widget.TextView, android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        k3 k3Var = (k3) parcelable;
        super.onRestoreInstanceState(k3Var.getSuperState());
        setChecked(k3Var.f1126e);
        requestLayout();
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0044  */
    /* JADX WARN: Code duplicated, block: B:28:0x0073  */
    @Override // android.widget.TextView, android.view.View
    public final void onRtlPropertiesChanged(int i6) {
        int iIntValue;
        int iIntValue2;
        super.onRtlPropertiesChanged(i6);
        Method methodC = k9.c.C(View.class, "resetPaddingToInitialValues", new Class[0]);
        if (methodC != null) {
            k9.c.m0(this, methodC, new Object[0]);
        }
        int i10 = this.f1150i != null ? this.f1156o + this.f1155n + this.f1159r : this.f1155n;
        if (b()) {
            boolean z2 = this.f1158q;
            Field fieldB = k9.c.B(View.class, "mPaddingLeft");
            if (fieldB != null) {
                Object objU = k9.c.u(this, fieldB);
                if (objU instanceof Integer) {
                    iIntValue2 = ((Integer) objU).intValue();
                } else {
                    iIntValue2 = 0;
                }
            } else {
                iIntValue2 = 0;
            }
            this.f1158q = z2 | (iIntValue2 != i10);
            Field fieldB2 = k9.c.B(View.class, "mPaddingLeft");
            if (fieldB2 != null) {
                k9.c.E0(fieldB2, this, Integer.valueOf(i10));
            }
        } else {
            boolean z3 = this.f1158q;
            Field fieldB3 = k9.c.B(View.class, "mPaddingRight");
            if (fieldB3 != null) {
                Object objU2 = k9.c.u(this, fieldB3);
                if (objU2 instanceof Integer) {
                    iIntValue = ((Integer) objU2).intValue();
                } else {
                    iIntValue = 0;
                }
            } else {
                iIntValue = 0;
            }
            this.f1158q = z3 | (iIntValue != i10);
            Field fieldB4 = k9.c.B(View.class, "mPaddingRight");
            if (fieldB4 != null) {
                k9.c.E0(fieldB4, this, Integer.valueOf(i10));
            }
        }
        if (this.f1158q) {
            requestLayout();
            this.f1158q = false;
        }
    }

    @Override // android.widget.TextView, android.view.View
    public final Parcelable onSaveInstanceState() {
        k3 k3Var = new k3(super.onSaveInstanceState());
        k3Var.f1126e = isChecked();
        return k3Var;
    }

    public void setCheckMarkDrawable(int i6) {
        Drawable drawableB;
        if (i6 == 0 || i6 != this.f1149h) {
            if (i6 != 0) {
                Context context = getContext();
                Object obj = n0.g.f17990a;
                drawableB = o0.b.b(context, i6);
            } else {
                drawableB = null;
            }
            c(drawableB, i6);
        }
    }

    public void setCheckMarkTintList(ColorStateList colorStateList) {
        this.f1151j = colorStateList;
        this.f1153l = true;
        a();
    }

    public void setCheckMarkTintMode(PorterDuff.Mode mode) {
        this.f1152k = mode;
        this.f1154m = true;
        a();
    }

    public void setChecked(boolean z2) {
        if (this.f1148e != z2) {
            this.f1148e = z2;
            refreshDrawableState();
            Method methodT = k9.c.T(View.class, "hidden_notifyViewAccessibilityStateChangedIfNeeded", Integer.TYPE);
            if (methodT != null) {
                k9.c.m0(this, methodT, 0);
            }
        }
    }

    @Override // android.view.View
    public void setVisibility(int i6) {
        super.setVisibility(i6);
        Drawable drawable = this.f1150i;
        if (drawable != null) {
            drawable.setVisible(i6 == 0, false);
        }
    }

    @Override // android.widget.Checkable
    public final void toggle() {
        setChecked(!this.f1148e);
    }

    @Override // android.widget.TextView, android.view.View
    public final boolean verifyDrawable(Drawable drawable) {
        return drawable == this.f1150i || super.verifyDrawable(drawable);
    }

    public void setCheckMarkDrawable(Drawable drawable) {
        c(drawable, 0);
    }
}
