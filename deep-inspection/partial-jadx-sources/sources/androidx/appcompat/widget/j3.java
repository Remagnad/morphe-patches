package androidx.appcompat.widget;

import android.animation.AnimatorSet;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.Region;
import android.graphics.drawable.ClipDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.os.Bundle;
import android.util.AttributeSet;
import android.util.Log;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.animation.LinearInterpolator;
import android.widget.AbsSeekBar;
import com.google.api.client.http.HttpStatusCodes;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public abstract class j3 extends SeslProgressBar {
    public List A0;
    public final ArrayList B0;
    public final Rect C0;
    public int D0;
    public Drawable E0;
    public Drawable F0;
    public float G0;
    public int H0;
    public Drawable I0;
    public ColorStateList J0;
    public final ColorStateList K0;
    public final ColorStateList L0;
    public ColorStateList M0;
    public ColorStateList N0;
    public ColorStateList O0;
    public boolean P0;
    public AnimatorSet Q0;
    public boolean R0;
    public final boolean S0;
    public boolean T0;
    public boolean U0;
    public final int V0;
    public final int W0;
    public final int X0;
    public final int Y0;
    public final int Z0;

    /* JADX INFO: renamed from: a1, reason: collision with root package name */
    public final int f1094a1;

    /* JADX INFO: renamed from: b1, reason: collision with root package name */
    public boolean f1095b1;

    /* JADX INFO: renamed from: c1, reason: collision with root package name */
    public ValueAnimator f1096c1;

    /* JADX INFO: renamed from: d1, reason: collision with root package name */
    public float f1097d1;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public final Rect f1098h0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public Drawable f1099i0;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public ColorStateList f1100j0;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public PorterDuff.Mode f1101k0;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public boolean f1102l0;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public boolean f1103m0;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public Drawable f1104n0;

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public ColorStateList f1105o0;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public PorterDuff.Mode f1106p0;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public boolean f1107q0;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public boolean f1108r0;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public int f1109s0;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public boolean f1110t0;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public final boolean f1111u0;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public int f1112v0;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public final float f1113w0;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public final int f1114x0;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public float f1115y0;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public boolean f1116z0;

    public j3(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, R.attr.seekBarStyle);
        this.f1098h0 = new Rect();
        this.f1100j0 = null;
        this.f1101k0 = null;
        this.f1102l0 = false;
        this.f1103m0 = false;
        this.f1105o0 = null;
        this.f1106p0 = null;
        this.f1107q0 = false;
        this.f1108r0 = false;
        this.f1111u0 = true;
        this.f1112v0 = 1;
        this.A0 = Collections.emptyList();
        this.B0 = new ArrayList();
        this.C0 = new Rect();
        this.H0 = -1;
        this.P0 = false;
        this.R0 = false;
        this.T0 = false;
        this.U0 = false;
        this.f1095b1 = false;
        this.f1097d1 = 0.0f;
        int[] iArr = d.a.f8211g;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, iArr, R.attr.seekBarStyle, 0);
        try {
            saveAttributeDataForStyleable(context, iArr, attributeSet, typedArrayObtainStyledAttributes, R.attr.seekBarStyle, 0);
            Resources resources = context.getResources();
            setThumb(typedArrayObtainStyledAttributes.getDrawable(0));
            if (typedArrayObtainStyledAttributes.hasValue(4)) {
                this.f1101k0 = h1.b(typedArrayObtainStyledAttributes.getInt(4, -1), this.f1101k0);
                this.f1103m0 = true;
            }
            if (typedArrayObtainStyledAttributes.hasValue(3)) {
                this.f1100j0 = typedArrayObtainStyledAttributes.getColorStateList(3);
                this.f1102l0 = true;
            }
            setTickMark(typedArrayObtainStyledAttributes.getDrawable(9));
            if (typedArrayObtainStyledAttributes.hasValue(11)) {
                this.f1106p0 = h1.b(typedArrayObtainStyledAttributes.getInt(11, -1), this.f1106p0);
                this.f1108r0 = true;
            }
            if (typedArrayObtainStyledAttributes.hasValue(10)) {
                this.f1105o0 = typedArrayObtainStyledAttributes.getColorStateList(10);
                this.f1107q0 = true;
            }
            this.f1110t0 = typedArrayObtainStyledAttributes.getBoolean(2, false);
            this.V0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(8, Math.round(resources.getDimension(R.dimen.sesl_seekbar_track_height)));
            this.W0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(7, Math.round(resources.getDimension(R.dimen.sesl_seekbar_track_height_expand)));
            this.X0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(8, Math.round(resources.getDimension(R.dimen.sesl_seekbar_mode_expand_track_height)));
            this.Y0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(7, Math.round(resources.getDimension(R.dimen.sesl_seekbar_mode_expand_track_height_expand)));
            this.Z0 = typedArrayObtainStyledAttributes.getDimensionPixelSize(6, Math.round(resources.getDimension(R.dimen.sesl_seekbar_thumb_radius)));
            this.f1094a1 = typedArrayObtainStyledAttributes.getDimensionPixelSize(6, Math.round(resources.getDimension(R.dimen.sesl_seekbar_mode_expand_thumb_radius)));
            setThumbOffset(typedArrayObtainStyledAttributes.getDimensionPixelOffset(1, getThumbOffset()));
            if (typedArrayObtainStyledAttributes.hasValue(5)) {
                this.f855e = typedArrayObtainStyledAttributes.getInt(5, 0);
            }
            if (typedArrayObtainStyledAttributes.getBoolean(12, true)) {
                typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d.a.f8214j, 0, 0);
                try {
                    this.f1113w0 = typedArrayObtainStyledAttributes.getFloat(0, 0.5f);
                    typedArrayObtainStyledAttributes.recycle();
                } finally {
                    typedArrayObtainStyledAttributes.recycle();
                }
            } else {
                this.f1113w0 = 1.0f;
            }
            w();
            x();
            this.f1114x0 = ViewConfiguration.get(context).getScaledTouchSlop();
            boolean zA0 = k9.a.a0(context);
            this.S0 = zA0;
            this.L0 = y(resources.getColor(R.color.sesl_seekbar_control_color_default));
            this.K0 = y(resources.getColor(R.color.sesl_seekbar_control_color_secondary));
            this.J0 = y(resources.getColor(R.color.sesl_seekbar_control_color_activated));
            this.N0 = y(resources.getColor(zA0 ? R.color.sesl_seekbar_overlap_color_default_light : R.color.sesl_seekbar_overlap_color_default_dark));
            this.O0 = y(resources.getColor(zA0 ? R.color.sesl_seekbar_overlap_color_activated_light : R.color.sesl_seekbar_overlap_color_activated_dark));
            ColorStateList thumbTintList = getThumbTintList();
            this.M0 = thumbTintList;
            if (thumbTintList == null) {
                int[][] iArr2 = {new int[]{android.R.attr.state_enabled}, new int[]{-16842910}};
                int[] iArr3 = new int[2];
                iArr3[0] = resources.getColor(R.color.sesl_thumb_control_color_activated);
                iArr3[1] = resources.getColor(zA0 ? R.color.sesl_seekbar_disable_color_activated_light : R.color.sesl_seekbar_disable_color_activated_dark);
                this.M0 = new ColorStateList(iArr2, iArr3);
            }
            if (resources.getBoolean(R.bool.sesl_seekbar_sliding_animation)) {
                A();
            }
            int i6 = this.f855e;
            if (i6 != 0) {
                setMode(i6);
            } else {
                B();
            }
        } catch (Throwable th2) {
            typedArrayObtainStyledAttributes.recycle();
            throw th2;
        }
    }

    private int getHoverPopupType() {
        return 0;
    }

    private float getScale() {
        int min = getMin();
        int max = getMax() - min;
        if (max > 0) {
            return (getProgress() - min) / max;
        }
        return 0.0f;
    }

    private void setHoverPopupGravity(int i6) {
    }

    private void setProgressOverlapTintList(ColorStateList colorStateList) {
        super.setProgressTintList(colorStateList);
    }

    private void setThumbOverlapTintList(ColorStateList colorStateList) {
        this.f1100j0 = colorStateList;
        this.f1102l0 = true;
        w();
    }

    public static void v(j3 j3Var, int i6) {
        super.setProgress(i6);
    }

    private static ColorStateList y(int i6) {
        return new ColorStateList(new int[][]{new int[0]}, new int[]{i6});
    }

    public final void A() {
        this.Q0 = new AnimatorSet();
        ArrayList arrayList = new ArrayList();
        int i6 = HttpStatusCodes.STATUS_CODE_BAD_REQUEST;
        for (int i10 = 0; i10 < 8; i10++) {
            int i11 = 1;
            boolean z2 = i10 % 2 == 0;
            ValueAnimator valueAnimatorOfInt = z2 ? ValueAnimator.ofInt(0, i6) : ValueAnimator.ofInt(i6, 0);
            valueAnimatorOfInt.setDuration(62);
            valueAnimatorOfInt.setInterpolator(new LinearInterpolator());
            valueAnimatorOfInt.addUpdateListener(new d3(this, i11));
            arrayList.add(valueAnimatorOfInt);
            if (z2) {
                i6 = (int) (((double) i6) * 0.6d);
            }
        }
        this.Q0.playSequentially(arrayList);
    }

    public final void B() {
        int i6 = this.V0;
        int i10 = this.W0;
        g3 g3Var = new g3(this, i6, i10, this.L0);
        g3 g3Var2 = new g3(this, i6, i10, this.K0);
        g3 g3Var3 = new g3(this, i6, i10, this.J0);
        Drawable eVar = new g.e(new i3(this, this.Z0, this.M0, false));
        LayerDrawable layerDrawable = new LayerDrawable(new Drawable[]{g3Var, new ClipDrawable(g3Var2, 19, 1), new ClipDrawable(g3Var3, 19, 1)});
        layerDrawable.setPaddingMode(1);
        layerDrawable.setId(0, android.R.id.background);
        layerDrawable.setId(1, android.R.id.secondaryProgress);
        layerDrawable.setId(2, android.R.id.progress);
        setProgressDrawable(layerDrawable);
        setThumb(eVar);
        setBackgroundResource(R.drawable.sesl_seekbar_background_borderless_expand);
        if (getMaxHeight() > i10) {
            setMaxHeight(i10);
        }
    }

    public void C() {
        int i6 = 0;
        this.f1116z0 = false;
        if (!this.f1095b1 || !isPressed()) {
            if (this.f1095b1) {
                setProgress(Math.round(super.getProgress() / 1000.0f));
            }
        } else {
            ValueAnimator valueAnimatorOfInt = ValueAnimator.ofInt(super.getProgress(), (int) (Math.round(super.getProgress() / 1000.0f) * 1000.0f));
            this.f1096c1 = valueAnimatorOfInt;
            valueAnimatorOfInt.setDuration(300L);
            this.f1096c1.setInterpolator(e.a.f9126c);
            this.f1096c1.start();
            this.f1096c1.addUpdateListener(new d3(this, i6));
        }
    }

    public final void D(int i6, Drawable drawable, float f10, int i10) {
        int i11;
        int i12 = this.f855e;
        if (i12 == 3 || i12 == 6) {
            E(getHeight(), drawable, f10, i10);
            return;
        }
        int paddingLeft = ((i6 - getPaddingLeft()) - getPaddingRight()) - ((int) (this.f1097d1 * 2.0f));
        int intrinsicWidth = drawable.getIntrinsicWidth();
        int intrinsicHeight = drawable.getIntrinsicHeight();
        int i13 = (this.f1109s0 * 2) + (paddingLeft - intrinsicWidth);
        int i14 = (int) ((f10 * i13) + 0.5f);
        if (i10 == Integer.MIN_VALUE) {
            Rect bounds = drawable.getBounds();
            i10 = bounds.top;
            i11 = bounds.bottom;
        } else {
            i11 = i10 + intrinsicHeight;
        }
        int i15 = (int) this.f1097d1;
        if (y4.a(this) && this.W) {
            i14 = i13 - i14;
        }
        int i16 = i15 + i14;
        int i17 = i16 + intrinsicWidth;
        Drawable background = getBackground();
        if (background != null) {
            int paddingLeft2 = getPaddingLeft() - this.f1109s0;
            int paddingTop = getPaddingTop();
            s0.b.f(background, i16 + paddingLeft2, i10 + paddingTop, paddingLeft2 + i17, paddingTop + i11);
        }
        drawable.setBounds(i16, i10, i17, i11);
        I();
        this.D0 = (getPaddingLeft() + i16) - (getPaddingLeft() - (intrinsicWidth / 2));
        J();
    }

    public final void E(int i6, Drawable drawable, float f10, int i10) {
        int i11;
        int paddingTop = (i6 - getPaddingTop()) - getPaddingBottom();
        int intrinsicHeight = drawable.getIntrinsicHeight();
        int intrinsicHeight2 = drawable.getIntrinsicHeight();
        int i12 = (this.f1109s0 * 2) + (paddingTop - intrinsicHeight2);
        int i13 = (int) ((f10 * i12) + 0.5f);
        if (i10 == Integer.MIN_VALUE) {
            Rect bounds = drawable.getBounds();
            i10 = bounds.left;
            i11 = bounds.right;
        } else {
            i11 = i10 + intrinsicHeight;
        }
        int i14 = i12 - i13;
        int i15 = intrinsicHeight2 + i14;
        Drawable background = getBackground();
        if (background != null) {
            int paddingLeft = getPaddingLeft();
            int paddingTop2 = getPaddingTop() - this.f1109s0;
            s0.b.f(background, i10 + paddingLeft, i14 + paddingTop2, paddingLeft + i11, paddingTop2 + i15);
        }
        drawable.setBounds(i10, i14, i11, i15);
        this.D0 = getPaddingLeft() + (intrinsicHeight / 2) + i14;
    }

    public final void F(MotionEvent motionEvent) {
        setPressed(true);
        Drawable drawable = this.f1099i0;
        if (drawable != null) {
            invalidate(drawable.getBounds());
        }
        SeslSeekBar seslSeekBar = (SeslSeekBar) this;
        seslSeekBar.f1116z0 = true;
        ValueAnimator valueAnimator = seslSeekBar.f1096c1;
        if (valueAnimator != null) {
            valueAnimator.cancel();
        }
        u3 u3Var = seslSeekBar.f876f1;
        if (u3Var != null) {
            u3Var.d();
        }
        G(motionEvent);
        if (getParent() != null) {
            getParent().requestDisallowInterceptTouchEvent(true);
        }
    }

    /* JADX WARN: Code duplicated, block: B:20:0x0058  */
    /* JADX WARN: Code duplicated, block: B:23:0x0061  */
    public final void G(MotionEvent motionEvent) {
        float paddingBottom;
        float f10;
        int min;
        float paddingLeft;
        float f11;
        float f12;
        int min2;
        int i6 = this.f855e;
        if (i6 == 3 || i6 == 6) {
            int height = getHeight();
            int paddingTop = (height - getPaddingTop()) - getPaddingBottom();
            int iRound = Math.round(motionEvent.getX());
            int iRound2 = height - Math.round(motionEvent.getY());
            if (iRound2 < getPaddingBottom()) {
                paddingBottom = 0.0f;
            } else {
                paddingBottom = iRound2 > height - getPaddingTop() ? 1.0f : (iRound2 - getPaddingBottom()) / paddingTop;
            }
            if (this.f1095b1) {
                float max = super.getMax() - super.getMin();
                float f13 = 1.0f / max;
                if (paddingBottom > 0.0f && paddingBottom < 1.0f) {
                    float f14 = paddingBottom % f13;
                    if (f14 > f13 / 2.0f) {
                        paddingBottom += f13 - f14;
                    }
                }
                f10 = paddingBottom * max;
                min = super.getMin();
            } else {
                float max2 = getMax() - getMin();
                float f15 = 1.0f / max2;
                if (paddingBottom > 0.0f && paddingBottom < 1.0f) {
                    float f16 = paddingBottom % f15;
                    if (f16 > f15 / 2.0f) {
                        paddingBottom += f15 - f16;
                    }
                }
                f10 = paddingBottom * max2;
                min = getMin();
            }
            float f17 = f10 + min + 0.0f;
            float f18 = iRound;
            float f19 = iRound2;
            Drawable background = getBackground();
            if (background != null) {
                s0.b.e(background, f18, f19);
            }
            n(Math.round(f17), true, false);
            return;
        }
        int iRound3 = Math.round(motionEvent.getX());
        int iRound4 = Math.round(motionEvent.getY());
        int width = getWidth();
        int paddingLeft2 = (width - getPaddingLeft()) - getPaddingRight();
        if (y4.a(this) && this.W) {
            if (iRound3 > width - getPaddingRight()) {
                f11 = 0.0f;
            } else if (iRound3 < getPaddingLeft()) {
                f11 = 1.0f;
            } else {
                paddingLeft = getPaddingLeft() + (paddingLeft2 - iRound3);
                f11 = paddingLeft / paddingLeft2;
            }
        } else if (iRound3 < getPaddingLeft()) {
            f11 = 0.0f;
        } else if (iRound3 > width - getPaddingRight()) {
            f11 = 1.0f;
        } else {
            paddingLeft = iRound3 - getPaddingLeft();
            f11 = paddingLeft / paddingLeft2;
        }
        if (this.f1095b1) {
            float max3 = super.getMax() - super.getMin();
            float f20 = 1.0f / max3;
            if (f11 > 0.0f && f11 < 1.0f) {
                float f21 = f11 % f20;
                if (f21 > f20 / 2.0f) {
                    f11 += f20 - f21;
                }
            }
            f12 = f11 * max3;
            min2 = super.getMin();
        } else {
            float max4 = getMax() - getMin();
            float f22 = 1.0f / max4;
            if (f11 > 0.0f && f11 < 1.0f) {
                float f23 = f11 % f22;
                if (f23 > f22 / 2.0f) {
                    f11 += f22 - f23;
                }
            }
            f12 = f11 * max4;
            min2 = getMin();
        }
        float f24 = f12 + min2 + 0.0f;
        float f25 = iRound3;
        float f26 = iRound4;
        Drawable background2 = getBackground();
        if (background2 != null) {
            s0.b.e(background2, f25, f26);
        }
        n(Math.round(f24), true, false);
    }

    public final void H() {
        if (this.H0 == -1 || this.I0 == null) {
            return;
        }
        s0.b.h(this.I0, this.N0);
        if (!this.R0) {
            if ((!this.f1095b1 || super.getProgress() <= this.H0 * 1000.0f) && getProgress() <= this.H0) {
                setProgressTintList(this.J0);
                setThumbTintList(this.M0);
            } else {
                setProgressOverlapTintList(this.O0);
                setThumbOverlapTintList(this.O0);
            }
        }
        if (getCurrentDrawable() != null) {
            if (this.H0 == -1 || this.I0 == null) {
                return;
            }
            this.I0.setBounds(getCurrentDrawable().getBounds());
        }
    }

    public final void I() {
        Drawable drawable = this.f1099i0;
        if (drawable == null) {
            super.setSystemGestureExclusionRects(this.A0);
            return;
        }
        ArrayList arrayList = this.B0;
        arrayList.clear();
        Rect rect = this.C0;
        drawable.copyBounds(rect);
        arrayList.add(rect);
        arrayList.addAll(this.A0);
        super.setSystemGestureExclusionRects(arrayList);
    }

    public final void J() {
        if (this.f855e != 4) {
            return;
        }
        Drawable drawable = this.E0;
        Rect bounds = getCurrentDrawable().getBounds();
        if (drawable != null) {
            if (this.W && y4.a(this)) {
                drawable.setBounds(this.D0, bounds.top, getWidth() - getPaddingRight(), bounds.bottom);
            } else {
                drawable.setBounds(getPaddingLeft(), bounds.top, this.D0, bounds.bottom);
            }
        }
        int width = getWidth();
        int height = getHeight();
        Drawable drawable2 = this.F0;
        if (drawable2 != null) {
            float f10 = width / 2.0f;
            float f11 = this.f857h;
            float f12 = height / 2.0f;
            drawable2.setBounds((int) (f10 - ((f11 * 4.0f) / 2.0f)), (int) (f12 - ((f11 * 22.0f) / 2.0f)), (int) (((4.0f * f11) / 2.0f) + f10), (int) (((f11 * 22.0f) / 2.0f) + f12));
        }
    }

    public final void K(int i6, int i10) {
        int i11;
        int i12;
        int i13;
        int i14;
        int i15 = this.f855e;
        if (i15 == 3 || i15 == 6) {
            int paddingLeft = (i6 - getPaddingLeft()) - getPaddingRight();
            Drawable currentDrawable = getCurrentDrawable();
            Drawable drawable = this.f1099i0;
            int iMin = Math.min(this.f868s, paddingLeft);
            int intrinsicWidth = drawable == null ? 0 : drawable.getIntrinsicWidth();
            if (intrinsicWidth > iMin) {
                i12 = (paddingLeft - intrinsicWidth) / 2;
                i11 = ((intrinsicWidth - iMin) / 2) + i12;
            } else {
                int i16 = (paddingLeft - iMin) / 2;
                int i17 = ((iMin - intrinsicWidth) / 2) + i16;
                i11 = i16;
                i12 = i17;
            }
            if (currentDrawable != null) {
                currentDrawable.setBounds(i11, 0, paddingLeft - i11, (i10 - getPaddingBottom()) - getPaddingTop());
            }
            if (drawable != null) {
                E(i10, drawable, getScale(), i12);
                return;
            }
            return;
        }
        int paddingTop = (i10 - getPaddingTop()) - getPaddingBottom();
        Drawable currentDrawable2 = getCurrentDrawable();
        Drawable drawable2 = this.f1099i0;
        int iMin2 = Math.min(this.f870u, paddingTop);
        int intrinsicHeight = drawable2 == null ? 0 : drawable2.getIntrinsicHeight();
        if (intrinsicHeight > iMin2) {
            i14 = (paddingTop - intrinsicHeight) / 2;
            i13 = ((intrinsicHeight - iMin2) / 2) + i14;
        } else {
            int i18 = (paddingTop - iMin2) / 2;
            int i19 = ((iMin2 - intrinsicHeight) / 2) + i18;
            i13 = i18;
            i14 = i19;
        }
        if (currentDrawable2 != null) {
            currentDrawable2.setBounds(0, i13, (i6 - getPaddingRight()) - getPaddingLeft(), iMin2 + i13);
        }
        if (drawable2 != null) {
            D(i6, drawable2, getScale(), i14);
        }
        J();
    }

    public final void L(int i6) {
        if (this.f855e == 1) {
            if (i6 == getMax()) {
                setProgressOverlapTintList(this.O0);
                setThumbOverlapTintList(this.O0);
            } else {
                setProgressTintList(this.J0);
                setThumbTintList(this.M0);
            }
        }
    }

    @Override // androidx.appcompat.widget.SeslProgressBar, android.view.View
    public final void drawableHotspotChanged(float f10, float f11) {
        super.drawableHotspotChanged(f10, f11);
        Drawable drawable = this.f1099i0;
        if (drawable != null) {
            s0.b.e(drawable, f10, f11);
        }
    }

    @Override // androidx.appcompat.widget.SeslProgressBar, android.view.View
    public final void drawableStateChanged() {
        Drawable drawable;
        super.drawableStateChanged();
        Drawable progressDrawable = getProgressDrawable();
        if (progressDrawable != null) {
            float f10 = this.f1113w0;
            if (f10 < 1.0f) {
                int i6 = isEnabled() ? ScoverState.TYPE_NFC_SMART_COVER : (int) (f10 * 255.0f);
                progressDrawable.setAlpha(i6);
                Drawable drawable2 = this.I0;
                if (drawable2 != null) {
                    drawable2.setAlpha(i6);
                }
            }
        }
        if (this.f1099i0 != null && this.f1102l0) {
            if (isEnabled()) {
                s0.b.h(this.f1099i0, this.M0);
                H();
            } else {
                s0.b.h(this.f1099i0, null);
            }
        }
        if (this.T0 && progressDrawable != null && progressDrawable.isStateful() && (drawable = this.I0) != null) {
            drawable.setState(getDrawableState());
        }
        Drawable drawable3 = this.f1099i0;
        if (drawable3 != null && drawable3.isStateful() && drawable3.setState(getDrawableState())) {
            invalidateDrawable(drawable3);
        }
        Drawable drawable4 = this.f1104n0;
        if (drawable4 != null && drawable4.isStateful() && drawable4.setState(getDrawableState())) {
            invalidateDrawable(drawable4);
        }
    }

    @Override // androidx.appcompat.widget.SeslProgressBar
    public final void f(Canvas canvas) {
        int iMax;
        int max;
        Drawable drawable = this.f1099i0;
        Rect rect = this.f1098h0;
        if (drawable == null || !this.f1110t0) {
            super.f(canvas);
            z(canvas);
        } else {
            Rect rectA = h1.a(drawable);
            drawable.copyBounds(rect);
            rect.offset(getPaddingLeft() - this.f1109s0, getPaddingTop());
            rect.left += rectA.left;
            rect.right -= rectA.right;
            int iSave = canvas.save();
            canvas.clipRect(rect, Region.Op.DIFFERENCE);
            super.f(canvas);
            z(canvas);
            canvas.restoreToCount(iSave);
        }
        if (this.H0 == -1 || this.I0 == null) {
            return;
        }
        canvas.save();
        if (this.W && y4.a(this)) {
            canvas.translate(getWidth() - getPaddingRight(), getPaddingTop());
            canvas.scale(-1.0f, 1.0f);
        } else {
            canvas.translate(getPaddingLeft(), getPaddingTop());
        }
        Rect bounds = this.I0.getBounds();
        this.I0.copyBounds(rect);
        if (this.f1095b1) {
            iMax = Math.max(super.getProgress(), (int) (this.H0 * 1000.0f));
            max = super.getMax();
        } else {
            iMax = Math.max(getProgress(), this.H0);
            max = getMax();
        }
        int min = getMin();
        float f10 = (iMax - min) / (max - min);
        int i6 = this.f855e;
        if (i6 == 3 || i6 == 6) {
            rect.bottom = (int) (bounds.bottom - (bounds.height() * f10));
        } else {
            rect.left = (int) ((bounds.width() * f10) + bounds.left);
        }
        canvas.clipRect(rect);
        if (this.L0.getDefaultColor() != this.N0.getDefaultColor()) {
            this.I0.draw(canvas);
        }
        canvas.restore();
    }

    @Override // androidx.appcompat.widget.SeslProgressBar, android.view.View
    public CharSequence getAccessibilityClassName() {
        Log.d("SeslAbsSeekBar", "Stack:", new Throwable("stack dump"));
        return AbsSeekBar.class.getName();
    }

    public int getKeyProgressIncrement() {
        return this.f1112v0;
    }

    @Override // androidx.appcompat.widget.SeslProgressBar
    public synchronized int getMax() {
        return this.f1095b1 ? Math.round(super.getMax() / 1000.0f) : super.getMax();
    }

    @Override // androidx.appcompat.widget.SeslProgressBar
    public synchronized int getMin() {
        return this.f1095b1 ? Math.round(super.getMin() / 1000.0f) : super.getMin();
    }

    @Override // androidx.appcompat.widget.SeslProgressBar
    public synchronized int getProgress() {
        return this.f1095b1 ? Math.round(super.getProgress() / 1000.0f) : super.getProgress();
    }

    public boolean getSplitTrack() {
        return this.f1110t0;
    }

    public Drawable getThumb() {
        return this.f1099i0;
    }

    public Rect getThumbBounds() {
        Drawable drawable = this.f1099i0;
        if (drawable != null) {
            return drawable.getBounds();
        }
        return null;
    }

    public int getThumbHeight() {
        return this.f1099i0.getIntrinsicHeight();
    }

    public int getThumbOffset() {
        return this.f1109s0;
    }

    public ColorStateList getThumbTintList() {
        return this.f1100j0;
    }

    public PorterDuff.Mode getThumbTintMode() {
        return this.f1101k0;
    }

    public Drawable getTickMark() {
        return this.f1104n0;
    }

    public ColorStateList getTickMarkTintList() {
        return this.f1105o0;
    }

    public PorterDuff.Mode getTickMarkTintMode() {
        return this.f1106p0;
    }

    @Override // androidx.appcompat.widget.SeslProgressBar
    public void j(float f10, int i6, boolean z2) {
        AnimatorSet animatorSet = this.Q0;
        if (animatorSet != null && animatorSet.isRunning()) {
            this.Q0.cancel();
        }
        super.j(f10, i6, z2);
        Drawable drawable = this.f1099i0;
        if (drawable != null) {
            D(getWidth(), drawable, f10, Integer.MIN_VALUE);
            invalidate();
        }
        if (z2 && this.f855e == 8) {
            performHapticFeedback(tm.a.n0(41));
        }
    }

    @Override // androidx.appcompat.widget.SeslProgressBar, android.view.View
    public final void jumpDrawablesToCurrentState() {
        super.jumpDrawablesToCurrentState();
        Drawable drawable = this.f1099i0;
        if (drawable != null) {
            drawable.jumpToCurrentState();
        }
        Drawable drawable2 = this.f1104n0;
        if (drawable2 != null) {
            drawable2.jumpToCurrentState();
        }
    }

    @Override // androidx.appcompat.widget.SeslProgressBar
    public final void k(float f10, int i6) {
        Drawable drawable;
        if (i6 != 16908301 || (drawable = this.f1099i0) == null) {
            return;
        }
        D(getWidth(), drawable, f10, Integer.MIN_VALUE);
        invalidate();
    }

    @Override // androidx.appcompat.widget.SeslProgressBar
    public final boolean n(int i6, boolean z2, boolean z3) {
        boolean zN = super.n(i6, z2, z3);
        L(i6);
        H();
        return zN;
    }

    @Override // androidx.appcompat.widget.SeslProgressBar, android.view.View
    public final synchronized void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (this.f855e == 4) {
            this.E0.draw(canvas);
            this.F0.draw(canvas);
        }
        if (this.f1099i0 != null) {
            int iSave = canvas.save();
            int i6 = this.f855e;
            if (i6 == 3 || i6 == 6) {
                canvas.translate(getPaddingLeft(), getPaddingTop() - this.f1109s0);
            } else {
                canvas.translate(getPaddingLeft() - this.f1109s0, getPaddingTop());
            }
            this.f1099i0.draw(canvas);
            canvas.restoreToCount(iSave);
        }
    }

    @Override // android.view.View
    public final boolean onHoverEvent(MotionEvent motionEvent) {
        return super.onHoverEvent(motionEvent);
    }

    @Override // androidx.appcompat.widget.SeslProgressBar, android.view.View
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        if (isEnabled()) {
            int progress = getProgress();
            if (progress > getMin()) {
                accessibilityNodeInfo.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_BACKWARD);
            }
            if (progress < getMax()) {
                accessibilityNodeInfo.addAction(AccessibilityNodeInfo.AccessibilityAction.ACTION_SCROLL_FORWARD);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0029  */
    /* JADX WARN: Code duplicated, block: B:20:0x0030  */
    /* JADX WARN: Code duplicated, block: B:23:0x0035  */
    /* JADX WARN: Code duplicated, block: B:24:0x0041  */
    /* JADX WARN: Code duplicated, block: B:27:0x004c A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:39:0x0063  */
    /* JADX WARN: Code duplicated, block: B:42:0x0068  */
    /* JADX WARN: Code duplicated, block: B:43:0x0074  */
    /* JADX WARN: Code duplicated, block: B:46:0x007f A[RETURN] */
    @Override // android.view.View, android.view.KeyEvent.Callback
    public final boolean onKeyDown(int i6, KeyEvent keyEvent) {
        int progress;
        int progress2;
        if (isEnabled()) {
            int i10 = this.f1112v0;
            int i11 = this.f855e;
            if (i11 == 3 || i11 == 6) {
                if (i6 == 19) {
                    if (y4.a(this)) {
                        i10 = -i10;
                    }
                    if (this.f1095b1) {
                        progress = Math.round((getProgress() + i10) * 1000.0f);
                    } else {
                        progress = i10 + getProgress();
                    }
                    if (n(progress, true, true)) {
                        return true;
                    }
                } else {
                    if (i6 == 20 || i6 == 69) {
                        i10 = -i10;
                    } else if (i6 == 70 || i6 == 81) {
                    }
                    if (y4.a(this)) {
                        i10 = -i10;
                    }
                    if (this.f1095b1) {
                        progress = Math.round((getProgress() + i10) * 1000.0f);
                    } else {
                        progress = i10 + getProgress();
                    }
                    if (n(progress, true, true)) {
                        return true;
                    }
                }
            } else if (i6 == 21) {
                i10 = -i10;
                if (y4.a(this)) {
                    i10 = -i10;
                }
                if (this.f1095b1) {
                    progress2 = Math.round((getProgress() + i10) * 1000.0f);
                } else {
                    progress2 = i10 + getProgress();
                }
                if (n(progress2, true, true)) {
                    return true;
                }
            } else if (i6 == 22) {
                if (y4.a(this)) {
                    i10 = -i10;
                }
                if (this.f1095b1) {
                    progress2 = Math.round((getProgress() + i10) * 1000.0f);
                } else {
                    progress2 = i10 + getProgress();
                }
                if (n(progress2, true, true)) {
                    return true;
                }
            } else {
                if (i6 == 69) {
                    i10 = -i10;
                } else if (i6 == 70 || i6 == 81) {
                }
                if (y4.a(this)) {
                    i10 = -i10;
                }
                if (this.f1095b1) {
                    progress2 = Math.round((getProgress() + i10) * 1000.0f);
                } else {
                    progress2 = i10 + getProgress();
                }
                if (n(progress2, true, true)) {
                    return true;
                }
            }
        }
        return super.onKeyDown(i6, keyEvent);
    }

    @Override // androidx.appcompat.widget.SeslProgressBar, android.view.View
    public final synchronized void onMeasure(int i6, int i10) {
        int iMax;
        int iMax2;
        Drawable currentDrawable = getCurrentDrawable();
        if (currentDrawable != null) {
            int i11 = this.f855e;
            if (i11 == 3 || i11 == 6) {
                Drawable drawable = this.f1099i0;
                int intrinsicHeight = drawable == null ? 0 : drawable.getIntrinsicHeight();
                int iMax3 = Math.max(this.f867r, Math.min(this.f868s, currentDrawable.getIntrinsicHeight()));
                iMax = Math.max(this.f869t, Math.min(this.f870u, currentDrawable.getIntrinsicWidth()));
                iMax2 = Math.max(intrinsicHeight, iMax3);
            } else {
                Drawable drawable2 = this.f1099i0;
                int intrinsicHeight2 = drawable2 == null ? 0 : drawable2.getIntrinsicHeight();
                iMax2 = Math.max(this.f867r, Math.min(this.f868s, currentDrawable.getIntrinsicWidth()));
                iMax = Math.max(intrinsicHeight2, Math.max(this.f869t, Math.min(this.f870u, currentDrawable.getIntrinsicHeight())));
            }
        } else {
            iMax = 0;
            iMax2 = 0;
        }
        setMeasuredDimension(View.resolveSizeAndState(getPaddingLeft() + getPaddingRight() + iMax2, i6, 0), View.resolveSizeAndState(getPaddingTop() + getPaddingBottom() + iMax, i10, 0));
    }

    @Override // android.view.View
    public final void onRtlPropertiesChanged(int i6) {
        super.onRtlPropertiesChanged(i6);
        Drawable drawable = this.f1099i0;
        if (drawable != null) {
            D(getWidth(), drawable, getScale(), Integer.MIN_VALUE);
            invalidate();
        }
    }

    @Override // androidx.appcompat.widget.SeslProgressBar, android.view.View
    public final void onSizeChanged(int i6, int i10, int i11, int i12) {
        t(i6, i10);
        K(i6, i10);
    }

    /* JADX WARN: Code duplicated, block: B:58:0x00cd  */
    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        int i6;
        boolean zBooleanValue = false;
        if (!this.f1111u0 || !isEnabled()) {
            return false;
        }
        int action = motionEvent.getAction();
        if (action == 0) {
            this.P0 = false;
            int i10 = this.f855e;
            if (i10 == 5 || i10 == 6 || i10 == 0) {
                this.f1115y0 = motionEvent.getX();
                this.G0 = motionEvent.getY();
            } else {
                Method methodT = k9.c.T(View.class, "hidden_isInScrollingContainer", new Class[0]);
                if (methodT != null) {
                    Object objM0 = k9.c.m0(this, methodT, new Object[0]);
                    if (objM0 instanceof Boolean) {
                        zBooleanValue = ((Boolean) objM0).booleanValue();
                    }
                }
                if (zBooleanValue) {
                    this.f1115y0 = motionEvent.getX();
                    this.G0 = motionEvent.getY();
                } else {
                    F(motionEvent);
                }
            }
        } else if (action == 1) {
            if (this.P0) {
                this.P0 = false;
            }
            if (this.f1116z0) {
                G(motionEvent);
                C();
                setPressed(false);
            } else {
                SeslSeekBar seslSeekBar = (SeslSeekBar) this;
                seslSeekBar.f1116z0 = true;
                ValueAnimator valueAnimator = seslSeekBar.f1096c1;
                if (valueAnimator != null) {
                    valueAnimator.cancel();
                }
                u3 u3Var = seslSeekBar.f876f1;
                if (u3Var != null) {
                    u3Var.d();
                }
                G(motionEvent);
                C();
            }
            invalidate();
        } else if (action == 2) {
            this.P0 = true;
            if (this.f1116z0) {
                G(motionEvent);
            } else {
                float x2 = motionEvent.getX();
                float y2 = motionEvent.getY();
                int i11 = this.f855e;
                int i12 = this.f1114x0;
                if ((i11 != 3 && i11 != 6 && Math.abs(x2 - this.f1115y0) > i12) || (((i6 = this.f855e) == 3 || i6 == 6) && Math.abs(y2 - this.G0) > i12)) {
                    F(motionEvent);
                }
            }
        } else if (action == 3) {
            this.P0 = false;
            if (this.f1116z0) {
                C();
                setPressed(false);
            }
            invalidate();
        }
        return true;
    }

    @Override // android.view.View
    public final boolean performAccessibilityAction(int i6, Bundle bundle) {
        boolean z2;
        boolean z3;
        if (super.performAccessibilityAction(i6, bundle)) {
            return true;
        }
        if (!isEnabled()) {
            return false;
        }
        if (i6 == 4096 || i6 == 8192) {
            synchronized (this) {
                z2 = this.D;
            }
            if (!(!z2 && isEnabled())) {
                return false;
            }
            int iMax = Math.max(1, Math.round((getMax() - getMin()) / 20.0f));
            if (i6 == 8192) {
                iMax = -iMax;
            }
            return n(this.f1095b1 ? Math.round(((float) (getProgress() + iMax)) * 1000.0f) : getProgress() + iMax, true, true);
        }
        if (i6 != 16908349) {
            return false;
        }
        synchronized (this) {
            z3 = this.D;
        }
        if (!(!z3 && isEnabled()) || bundle == null || !bundle.containsKey("android.view.accessibility.action.ARGUMENT_PROGRESS_VALUE")) {
            return false;
        }
        float f10 = bundle.getFloat("android.view.accessibility.action.ARGUMENT_PROGRESS_VALUE");
        return n(this.f1095b1 ? Math.round(f10 * 1000.0f) : (int) f10, true, true);
    }

    public void setKeyProgressIncrement(int i6) {
        if (i6 < 0) {
            i6 = -i6;
        }
        this.f1112v0 = i6;
    }

    @Override // androidx.appcompat.widget.SeslProgressBar
    public synchronized void setMax(int i6) {
        if (this.f1095b1) {
            i6 = Math.round(i6 * 1000.0f);
        }
        super.setMax(i6);
        int max = getMax() - getMin();
        int i10 = this.f1112v0;
        if (i10 == 0 || max / i10 > 20) {
            setKeyProgressIncrement(Math.max(1, Math.round(max / 20.0f)));
        }
    }

    @Override // androidx.appcompat.widget.SeslProgressBar
    public synchronized void setMin(int i6) {
        if (this.f1095b1) {
            i6 = Math.round(i6 * 1000.0f);
        }
        super.setMin(i6);
        int max = getMax() - getMin();
        int i10 = this.f1112v0;
        if (i10 == 0 || max / i10 > 20) {
            setKeyProgressIncrement(Math.max(1, Math.round(max / 20.0f)));
        }
    }

    @Override // androidx.appcompat.widget.SeslProgressBar
    public void setMode(int i6) {
        if (this.f855e == i6 && this.U0) {
            Log.w("SeslAbsSeekBar", "Seekbar mode is already set. Do not call this method redundant");
            return;
        }
        super.setMode(i6);
        this.f1097d1 = 0.0f;
        if (i6 == 0) {
            setProgressTintList(this.J0);
            setThumbTintList(this.M0);
        } else if (i6 == 1) {
            L(getProgress());
        } else if (i6 == 3) {
            setThumb(getContext().getResources().getDrawable(this.S0 ? R.drawable.sesl_scrubber_control_anim_light : R.drawable.sesl_scrubber_control_anim_dark));
            setBackgroundResource(R.drawable.sesl_seek_bar_background_borderless);
        } else if (i6 != 4) {
            ColorStateList colorStateList = this.K0;
            ColorStateList colorStateList2 = this.L0;
            if (i6 == 5) {
                float f10 = this.X0;
                int i10 = this.Y0;
                float f11 = i10;
                g3 g3Var = new g3(this, f10, f11, colorStateList2);
                g3 g3Var2 = new g3(this, f10, f11, colorStateList);
                g3 g3Var3 = new g3(this, f10, f11, this.J0);
                Drawable eVar = new g.e(new i3(this, this.f1094a1, this.M0, false));
                LayerDrawable layerDrawable = new LayerDrawable(new Drawable[]{g3Var, new ClipDrawable(g3Var2, 19, 1), new ClipDrawable(g3Var3, 19, 1)});
                layerDrawable.setPaddingMode(1);
                layerDrawable.setId(0, android.R.id.background);
                layerDrawable.setId(1, android.R.id.secondaryProgress);
                layerDrawable.setId(2, android.R.id.progress);
                setProgressDrawable(layerDrawable);
                setThumb(eVar);
                setBackgroundResource(R.drawable.sesl_seekbar_background_borderless_expand);
                if (getMaxHeight() > i10) {
                    setMaxHeight(i10);
                }
                this.f1097d1 = getContext().getResources().getDimension(R.dimen.sesl_seekbar_level_progress_padding_start_end);
            } else if (i6 == 6) {
                float f12 = this.V0;
                int i11 = this.W0;
                float f13 = i11;
                g3 g3Var4 = new g3(this, f12, f13, colorStateList2, true);
                g3 g3Var5 = new g3(this, f12, f13, colorStateList, true);
                g3 g3Var6 = new g3(this, f12, f13, this.J0, true);
                Drawable eVar2 = new g.e(new i3(this, this.Z0, this.M0, true));
                LayerDrawable layerDrawable2 = new LayerDrawable(new Drawable[]{g3Var4, new ClipDrawable(g3Var5, 81, 2), new ClipDrawable(g3Var6, 81, 2)});
                layerDrawable2.setPaddingMode(1);
                layerDrawable2.setId(0, android.R.id.background);
                layerDrawable2.setId(1, android.R.id.secondaryProgress);
                layerDrawable2.setId(2, android.R.id.progress);
                setProgressDrawable(layerDrawable2);
                setThumb(eVar2);
                setBackgroundResource(R.drawable.sesl_seekbar_background_borderless_expand);
                if (getMaxWidth() > i11) {
                    setMaxWidth(i11);
                }
            } else if (i6 == 8) {
                this.f1097d1 = getContext().getResources().getDimension(R.dimen.sesl_seekbar_level_progress_padding_start_end);
                setProgressDrawable(getContext().getResources().getDrawable(R.drawable.sesl_level_seekbar_progress));
                setTickMark(getContext().getResources().getDrawable(R.drawable.sesl_level_seekbar_tick_mark));
                setThumb(getContext().getResources().getDrawable(R.drawable.sesl_level_seekbar_thumb));
                setBackgroundResource(R.drawable.sesl_seek_bar_background_borderless);
            }
        } else {
            this.E0 = getContext().getResources().getDrawable(R.drawable.sesl_split_seekbar_primary_progress);
            this.F0 = getContext().getResources().getDrawable(R.drawable.sesl_split_seekbar_vertical_bar);
            J();
        }
        invalidate();
        this.U0 = true;
    }

    @Deprecated
    public void setOverlapBackgroundForDualColor(int i6) {
        ColorStateList colorStateListY = y(i6);
        if (!colorStateListY.equals(this.N0)) {
            this.N0 = colorStateListY;
        }
        this.O0 = this.N0;
        this.R0 = true;
    }

    public void setOverlapPointForDualColor(int i6) {
        if (i6 >= getMax()) {
            return;
        }
        this.T0 = true;
        this.H0 = i6;
        if (i6 == -1) {
            setProgressTintList(this.J0);
            setThumbTintList(this.M0);
        } else {
            if (this.I0 == null) {
                int i10 = this.f855e;
                if (i10 == 5) {
                    this.I0 = new g3(this, this.X0, this.Y0, this.N0);
                } else {
                    int i11 = this.W0;
                    int i12 = this.V0;
                    if (i10 == 6) {
                        this.I0 = new g3(this, i12, i11, this.N0, true);
                    } else if (i10 == 0) {
                        this.I0 = new g3(this, i12, i11, this.N0, false);
                    } else if (getProgressDrawable() != null && getProgressDrawable().getConstantState() != null) {
                        this.I0 = getProgressDrawable().getConstantState().newDrawable().mutate();
                    }
                }
            }
            H();
        }
        invalidate();
    }

    @Override // androidx.appcompat.widget.SeslProgressBar
    public synchronized void setProgress(int i6) {
        if (this.f1095b1) {
            i6 = Math.round(i6 * 1000.0f);
        }
        super.setProgress(i6);
    }

    @Override // androidx.appcompat.widget.SeslProgressBar
    public void setProgressDrawable(Drawable drawable) {
        super.setProgressDrawable(drawable);
    }

    @Override // androidx.appcompat.widget.SeslProgressBar
    public void setProgressTintList(ColorStateList colorStateList) {
        super.setProgressTintList(colorStateList);
        this.J0 = colorStateList;
    }

    public void setSeamless(boolean z2) {
        if (this.f1095b1 != z2) {
            this.f1095b1 = z2;
            if (z2) {
                super.setMax(Math.round(super.getMax() * 1000.0f));
                super.setMin(Math.round(super.getMin() * 1000.0f));
                super.setProgress(Math.round(super.getProgress() * 1000.0f));
                super.setSecondaryProgress(Math.round(super.getSecondaryProgress() * 1000.0f));
                return;
            }
            super.setProgress(Math.round(super.getProgress() / 1000.0f));
            super.setSecondaryProgress(Math.round(super.getSecondaryProgress() / 1000.0f));
            super.setMax(Math.round(super.getMax() / 1000.0f));
            super.setMin(Math.round(super.getMin() / 1000.0f));
        }
    }

    @Override // androidx.appcompat.widget.SeslProgressBar
    public synchronized void setSecondaryProgress(int i6) {
        if (this.f1095b1) {
            i6 = Math.round(i6 * 1000.0f);
        }
        super.setSecondaryProgress(i6);
    }

    public void setSplitTrack(boolean z2) {
        this.f1110t0 = z2;
        invalidate();
    }

    @Override // android.view.View
    public void setSystemGestureExclusionRects(List<Rect> list) {
        if (list == null) {
            throw new NullPointerException("rects must not be null");
        }
        this.A0 = list;
        I();
    }

    public void setThumb(Drawable drawable) {
        boolean z2;
        Drawable drawable2 = this.f1099i0;
        if (drawable2 == null || drawable == drawable2) {
            z2 = false;
        } else {
            drawable2.setCallback(null);
            z2 = true;
        }
        if (drawable != null) {
            drawable.setCallback(this);
            if (canResolveLayoutDirection()) {
                WeakHashMap weakHashMap = y0.y0.f25901a;
                s0.c.b(drawable, y0.l0.d(this));
            }
            int i6 = this.f855e;
            if (i6 == 3 || i6 == 6) {
                this.f1109s0 = drawable.getIntrinsicHeight() / 2;
            } else {
                this.f1109s0 = drawable.getIntrinsicWidth() / 2;
            }
            if (z2 && (drawable.getIntrinsicWidth() != this.f1099i0.getIntrinsicWidth() || drawable.getIntrinsicHeight() != this.f1099i0.getIntrinsicHeight())) {
                requestLayout();
            }
        }
        this.f1099i0 = drawable;
        w();
        invalidate();
        if (z2) {
            K(getWidth(), getHeight());
            if (drawable == null || !drawable.isStateful()) {
                return;
            }
            drawable.setState(getDrawableState());
        }
    }

    public void setThumbOffset(int i6) {
        this.f1109s0 = i6;
        invalidate();
    }

    public void setThumbTintColor(int i6) {
        ColorStateList colorStateListY = y(i6);
        if (colorStateListY.equals(this.M0)) {
            return;
        }
        this.M0 = colorStateListY;
    }

    public void setThumbTintList(ColorStateList colorStateList) {
        this.f1100j0 = colorStateList;
        this.f1102l0 = true;
        w();
        this.M0 = colorStateList;
    }

    public void setThumbTintMode(PorterDuff.Mode mode) {
        this.f1101k0 = mode;
        this.f1103m0 = true;
        w();
    }

    public void setTickMark(Drawable drawable) {
        Drawable drawable2 = this.f1104n0;
        if (drawable2 != null) {
            drawable2.setCallback(null);
        }
        this.f1104n0 = drawable;
        if (drawable != null) {
            drawable.setCallback(this);
            WeakHashMap weakHashMap = y0.y0.f25901a;
            s0.c.b(drawable, y0.l0.d(this));
            if (drawable.isStateful()) {
                drawable.setState(getDrawableState());
            }
            x();
        }
        invalidate();
    }

    public void setTickMarkTintList(ColorStateList colorStateList) {
        this.f1105o0 = colorStateList;
        this.f1107q0 = true;
        x();
    }

    public void setTickMarkTintMode(PorterDuff.Mode mode) {
        this.f1106p0 = mode;
        this.f1108r0 = true;
        x();
    }

    @Override // androidx.appcompat.widget.SeslProgressBar
    public final void t(int i6, int i10) {
        super.t(i6, i10);
        K(i6, i10);
        if (getCurrentDrawable() != null) {
            if (this.H0 == -1 || this.I0 == null) {
                return;
            }
            this.I0.setBounds(getCurrentDrawable().getBounds());
        }
    }

    @Override // androidx.appcompat.widget.SeslProgressBar, android.view.View
    public final boolean verifyDrawable(Drawable drawable) {
        return drawable == this.f1099i0 || drawable == this.f1104n0 || super.verifyDrawable(drawable);
    }

    public final void w() {
        Drawable drawable = this.f1099i0;
        if (drawable != null) {
            if (this.f1102l0 || this.f1103m0) {
                Drawable drawableMutate = drawable.mutate();
                this.f1099i0 = drawableMutate;
                if (this.f1102l0) {
                    s0.b.h(drawableMutate, this.f1100j0);
                }
                if (this.f1103m0) {
                    s0.b.i(this.f1099i0, this.f1101k0);
                }
                if (this.f1099i0.isStateful()) {
                    this.f1099i0.setState(getDrawableState());
                }
            }
        }
    }

    public final void x() {
        Drawable drawable = this.f1104n0;
        if (drawable != null) {
            if (this.f1107q0 || this.f1108r0) {
                Drawable drawableMutate = drawable.mutate();
                this.f1104n0 = drawableMutate;
                if (this.f1107q0) {
                    s0.b.h(drawableMutate, this.f1105o0);
                }
                if (this.f1108r0) {
                    s0.b.i(this.f1104n0, this.f1106p0);
                }
                if (this.f1104n0.isStateful()) {
                    this.f1104n0.setState(getDrawableState());
                }
            }
        }
    }

    public final void z(Canvas canvas) {
        if (this.f1104n0 != null) {
            int max = getMax() - getMin();
            if (max > 1) {
                int intrinsicWidth = this.f1104n0.getIntrinsicWidth();
                int intrinsicHeight = this.f1104n0.getIntrinsicHeight();
                int i6 = intrinsicWidth >= 0 ? intrinsicWidth / 2 : 1;
                int i10 = intrinsicHeight >= 0 ? intrinsicHeight / 2 : 1;
                this.f1104n0.setBounds(-i6, -i10, i6, i10);
                float width = (((getWidth() - getPaddingLeft()) - getPaddingRight()) - (this.f1097d1 * 2.0f)) / max;
                int iSave = canvas.save();
                canvas.translate(this.f1097d1 + getPaddingLeft(), getHeight() / 2.0f);
                for (int i11 = 0; i11 <= max; i11++) {
                    this.f1104n0.draw(canvas);
                    canvas.translate(width, 0.0f);
                }
                canvas.restoreToCount(iSave);
            }
        }
    }
}
