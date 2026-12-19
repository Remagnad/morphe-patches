package com.google.android.material.textfield;

import a7.f;
import a7.l;
import a7.o;
import a7.q;
import a7.s;
import a7.t;
import a7.u;
import a7.v;
import a7.w;
import android.R;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.RippleDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Parcelable;
import android.text.Editable;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseArray;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewStructure;
import android.view.animation.LinearInterpolator;
import android.widget.AutoCompleteTextView;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.appcompat.widget.h1;
import androidx.appcompat.widget.h2;
import androidx.appcompat.widget.l2;
import androidx.appcompat.widget.x2;
import androidx.picker.widget.x0;
import com.android.systemui.plugins.omni.b;
import com.android.systemui.shared.launcher.ViewCompat;
import com.google.android.material.internal.CheckableImageButton;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.Locale;
import java.util.WeakHashMap;
import k9.a;
import n0.g;
import o0.c;
import r3.i;
import r6.d;
import r6.e;
import w6.h;
import w6.k;
import y0.j;
import y0.k0;
import y0.l0;
import y0.n0;
import y0.s0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public class TextInputLayout extends LinearLayout {
    public static final int[][] E0 = {new int[]{R.attr.state_pressed}, new int[0]};
    public ColorStateList A;
    public boolean A0;
    public int B;
    public ValueAnimator B0;
    public i C;
    public boolean C0;
    public i D;
    public boolean D0;
    public ColorStateList E;
    public ColorStateList F;
    public boolean G;
    public CharSequence H;
    public boolean I;
    public h J;
    public h K;
    public StateListDrawable L;
    public boolean M;
    public h N;
    public h O;
    public k P;
    public boolean Q;
    public final int R;
    public int S;
    public int T;
    public int U;
    public int V;
    public int W;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public int f5282a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public int f5283b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public final Rect f5284c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public final Rect f5285d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final FrameLayout f5286e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public final RectF f5287e0;
    public Typeface f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public ColorDrawable f5288g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final s f5289h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public int f5290h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final l f5291i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public final LinkedHashSet f5292i0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public EditText f5293j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public ColorDrawable f5294j0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public CharSequence f5295k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public int f5296k0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f5297l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public Drawable f5298l0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f5299m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public ColorStateList f5300m0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f5301n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public ColorStateList f5302n0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f5303o;

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public int f5304o0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final o f5305p;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public int f5306p0;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f5307q;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public int f5308q0;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f5309r;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public ColorStateList f5310r0;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f5311s;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public int f5312s0;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public v f5313t;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public int f5314t0;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public AppCompatTextView f5315u;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public int f5316u0;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f5317v;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public int f5318v0;
    public int w;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public int f5319w0;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public CharSequence f5320x;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public boolean f5321x0;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f5322y;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public final d f5323y0;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public AppCompatTextView f5324z;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public boolean f5325z0;

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v39 */
    /* JADX WARN: Type inference failed for: r4v40, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r4v49 */
    public TextInputLayout(Context context, AttributeSet attributeSet) {
        ?? r10;
        super(a.x0(context, attributeSet, com.sec.android.app.launcher.R.attr.textInputStyle, 2132018431), attributeSet, com.sec.android.app.launcher.R.attr.textInputStyle);
        this.f5297l = -1;
        this.f5299m = -1;
        this.f5301n = -1;
        this.f5303o = -1;
        this.f5305p = new o(this);
        this.f5313t = new b(1);
        this.f5284c0 = new Rect();
        this.f5285d0 = new Rect();
        this.f5287e0 = new RectF();
        this.f5292i0 = new LinkedHashSet();
        d dVar = new d(this);
        this.f5323y0 = dVar;
        Context context2 = getContext();
        setOrientation(1);
        setWillNotDraw(false);
        setAddStatesFromChildren(true);
        FrameLayout frameLayout = new FrameLayout(context2);
        this.f5286e = frameLayout;
        frameLayout.setAddStatesFromChildren(true);
        LinearInterpolator linearInterpolator = e6.a.f9219a;
        dVar.U = linearInterpolator;
        dVar.i(false);
        dVar.T = linearInterpolator;
        dVar.i(false);
        dVar.l(8388659);
        int[] iArr = d6.a.H;
        tm.a.g(context2, attributeSet, com.sec.android.app.launcher.R.attr.textInputStyle, 2132018431);
        tm.a.j(context2, attributeSet, iArr, com.sec.android.app.launcher.R.attr.textInputStyle, 2132018431, 22, 20, 35, 40, 44);
        TypedArray typedArrayObtainStyledAttributes = context2.obtainStyledAttributes(attributeSet, iArr, com.sec.android.app.launcher.R.attr.textInputStyle, 2132018431);
        x2 x2Var = new x2(context2, typedArrayObtainStyledAttributes);
        s sVar = new s(this, x2Var);
        this.f5289h = sVar;
        this.G = x2Var.a(43, true);
        setHint(x2Var.k(4));
        this.A0 = x2Var.a(42, true);
        this.f5325z0 = x2Var.a(37, true);
        if (x2Var.l(6)) {
            setMinEms(x2Var.h(6, -1));
        } else if (x2Var.l(3)) {
            setMinWidth(x2Var.d(3, -1));
        }
        if (x2Var.l(5)) {
            setMaxEms(x2Var.h(5, -1));
        } else if (x2Var.l(2)) {
            setMaxWidth(x2Var.d(2, -1));
        }
        this.P = new k(k.b(context2, attributeSet, com.sec.android.app.launcher.R.attr.textInputStyle, 2132018431));
        this.R = context2.getResources().getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.mtrl_textinput_box_label_cutout_padding);
        this.T = x2Var.c(9, 0);
        this.V = x2Var.d(16, context2.getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.mtrl_textinput_box_stroke_width_default));
        this.W = x2Var.d(17, context2.getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.mtrl_textinput_box_stroke_width_focused));
        this.U = this.V;
        float dimension = typedArrayObtainStyledAttributes.getDimension(13, -1.0f);
        float dimension2 = typedArrayObtainStyledAttributes.getDimension(12, -1.0f);
        float dimension3 = typedArrayObtainStyledAttributes.getDimension(10, -1.0f);
        float dimension4 = typedArrayObtainStyledAttributes.getDimension(11, -1.0f);
        k kVar = this.P;
        kVar.getClass();
        w8.d dVar2 = new w8.d(kVar);
        if (dimension >= 0.0f) {
            dVar2.f24830e = new w6.a(dimension);
        }
        if (dimension2 >= 0.0f) {
            dVar2.f24831f = new w6.a(dimension2);
        }
        if (dimension3 >= 0.0f) {
            dVar2.f24832g = new w6.a(dimension3);
        }
        if (dimension4 >= 0.0f) {
            dVar2.f24833h = new w6.a(dimension4);
        }
        this.P = new k(dVar2);
        ColorStateList colorStateListF = a.F(context2, x2Var, 7);
        if (colorStateListF != null) {
            int defaultColor = colorStateListF.getDefaultColor();
            this.f5312s0 = defaultColor;
            this.f5283b0 = defaultColor;
            if (colorStateListF.isStateful()) {
                this.f5314t0 = colorStateListF.getColorForState(new int[]{-16842910}, -1);
                this.f5316u0 = colorStateListF.getColorForState(new int[]{R.attr.state_focused, R.attr.state_enabled}, -1);
                this.f5318v0 = colorStateListF.getColorForState(new int[]{R.attr.state_hovered, R.attr.state_enabled}, -1);
            } else {
                this.f5316u0 = this.f5312s0;
                ColorStateList colorStateListC = g.c(context2, com.sec.android.app.launcher.R.color.mtrl_filled_background_color);
                this.f5314t0 = colorStateListC.getColorForState(new int[]{-16842910}, -1);
                this.f5318v0 = colorStateListC.getColorForState(new int[]{R.attr.state_hovered}, -1);
            }
        } else {
            this.f5283b0 = 0;
            this.f5312s0 = 0;
            this.f5314t0 = 0;
            this.f5316u0 = 0;
            this.f5318v0 = 0;
        }
        if (x2Var.l(1)) {
            ColorStateList colorStateListB = x2Var.b(1);
            this.f5302n0 = colorStateListB;
            this.f5300m0 = colorStateListB;
        }
        ColorStateList colorStateListF2 = a.F(context2, x2Var, 14);
        this.f5308q0 = typedArrayObtainStyledAttributes.getColor(14, 0);
        Object obj = g.f17990a;
        this.f5304o0 = c.a(context2, com.sec.android.app.launcher.R.color.mtrl_textinput_default_box_stroke_color);
        this.f5319w0 = c.a(context2, com.sec.android.app.launcher.R.color.mtrl_textinput_disabled_color);
        this.f5306p0 = c.a(context2, com.sec.android.app.launcher.R.color.mtrl_textinput_hovered_box_stroke_color);
        if (colorStateListF2 != null) {
            setBoxStrokeColorStateList(colorStateListF2);
        }
        if (x2Var.l(15)) {
            setBoxStrokeErrorColor(a.F(context2, x2Var, 15));
        }
        if (x2Var.i(44, -1) != -1) {
            r10 = 0;
            setHintTextAppearance(x2Var.i(44, 0));
        } else {
            r10 = 0;
        }
        int i6 = x2Var.i(35, r10);
        CharSequence charSequenceK = x2Var.k(30);
        boolean zA = x2Var.a(31, r10);
        int i10 = x2Var.i(40, r10);
        boolean zA2 = x2Var.a(39, r10);
        CharSequence charSequenceK2 = x2Var.k(38);
        int i11 = x2Var.i(52, r10);
        CharSequence charSequenceK3 = x2Var.k(51);
        boolean zA3 = x2Var.a(18, r10);
        setCounterMaxLength(x2Var.h(19, -1));
        this.w = x2Var.i(22, r10);
        this.f5317v = x2Var.i(20, r10);
        setBoxBackgroundMode(x2Var.h(8, r10));
        setErrorContentDescription(charSequenceK);
        setCounterOverflowTextAppearance(this.f5317v);
        setHelperTextTextAppearance(i10);
        setErrorTextAppearance(i6);
        setCounterTextAppearance(this.w);
        setPlaceholderText(charSequenceK3);
        setPlaceholderTextAppearance(i11);
        if (x2Var.l(36)) {
            setErrorTextColor(x2Var.b(36));
        }
        if (x2Var.l(41)) {
            setHelperTextColor(x2Var.b(41));
        }
        if (x2Var.l(45)) {
            setHintTextColor(x2Var.b(45));
        }
        if (x2Var.l(23)) {
            setCounterTextColor(x2Var.b(23));
        }
        if (x2Var.l(21)) {
            setCounterOverflowTextColor(x2Var.b(21));
        }
        if (x2Var.l(53)) {
            setPlaceholderTextColor(x2Var.b(53));
        }
        l lVar = new l(this, x2Var);
        this.f5291i = lVar;
        boolean zA4 = x2Var.a(0, true);
        x2Var.n();
        WeakHashMap weakHashMap = y0.f25901a;
        k0.s(this, 2);
        s0.l(this, 1);
        frameLayout.addView(sVar);
        frameLayout.addView(lVar);
        addView(frameLayout);
        setEnabled(zA4);
        setHelperTextEnabled(zA2);
        setErrorEnabled(zA);
        setCounterEnabled(zA3);
        setHelperText(charSequenceK2);
    }

    private Drawable getEditTextBoxBackground() {
        int iA;
        EditText editText = this.f5293j;
        if (editText instanceof AutoCompleteTextView) {
            if (!(editText.getInputType() != 0)) {
                int iC = a.C(com.sec.android.app.launcher.R.attr.colorControlHighlight, this.f5293j);
                int i6 = this.S;
                int[][] iArr = E0;
                if (i6 != 2) {
                    if (i6 != 1) {
                        return null;
                    }
                    h hVar = this.J;
                    int i10 = this.f5283b0;
                    return new RippleDrawable(new ColorStateList(iArr, new int[]{a.c0(0.1f, iC, i10), i10}), hVar, hVar);
                }
                Context context = getContext();
                h hVar2 = this.J;
                TypedValue typedValueC0 = xn.s.c0(context, com.sec.android.app.launcher.R.attr.colorSurface, "TextInputLayout");
                int i11 = typedValueC0.resourceId;
                if (i11 != 0) {
                    Object obj = g.f17990a;
                    iA = c.a(context, i11);
                } else {
                    iA = typedValueC0.data;
                }
                h hVar3 = new h(hVar2.f24705e.f24684a);
                int iC0 = a.c0(0.1f, iC, iA);
                hVar3.k(new ColorStateList(iArr, new int[]{iC0, 0}));
                hVar3.setTint(iA);
                ColorStateList colorStateList = new ColorStateList(iArr, new int[]{iC0, iA});
                h hVar4 = new h(hVar2.f24705e.f24684a);
                hVar4.setTint(-1);
                return new LayerDrawable(new Drawable[]{new RippleDrawable(colorStateList, hVar3, hVar4), hVar2});
            }
        }
        return this.J;
    }

    private Drawable getOrCreateFilledDropDownMenuBackground() {
        if (this.L == null) {
            StateListDrawable stateListDrawable = new StateListDrawable();
            this.L = stateListDrawable;
            stateListDrawable.addState(new int[]{R.attr.state_above_anchor}, getOrCreateOutlinedDropDownMenuBackground());
            this.L.addState(new int[0], e(false));
        }
        return this.L;
    }

    private Drawable getOrCreateOutlinedDropDownMenuBackground() {
        if (this.K == null) {
            this.K = e(true);
        }
        return this.K;
    }

    public static void j(ViewGroup viewGroup, boolean z2) {
        int childCount = viewGroup.getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = viewGroup.getChildAt(i6);
            childAt.setEnabled(z2);
            if (childAt instanceof ViewGroup) {
                j((ViewGroup) childAt, z2);
            }
        }
    }

    private void setEditText(EditText editText) {
        if (this.f5293j != null) {
            throw new IllegalArgumentException("We already have an EditText, can only have one");
        }
        if (getEndIconMode() != 3 && !(editText instanceof TextInputEditText)) {
            Log.i("TextInputLayout", "EditText added is not a TextInputEditText. Please switch to using that class instead.");
        }
        this.f5293j = editText;
        int i6 = this.f5297l;
        if (i6 != -1) {
            setMinEms(i6);
        } else {
            setMinWidth(this.f5301n);
        }
        int i10 = this.f5299m;
        if (i10 != -1) {
            setMaxEms(i10);
        } else {
            setMaxWidth(this.f5303o);
        }
        this.M = false;
        h();
        setTextInputAccessibilityDelegate(new u(this));
        Typeface typeface = this.f5293j.getTypeface();
        d dVar = this.f5323y0;
        boolean zM = dVar.m(typeface);
        boolean zO = dVar.o(typeface);
        if (zM || zO) {
            dVar.i(false);
        }
        float textSize = this.f5293j.getTextSize();
        if (dVar.f21262j != textSize) {
            dVar.f21262j = textSize;
            dVar.i(false);
        }
        float letterSpacing = this.f5293j.getLetterSpacing();
        if (dVar.f21254e0 != letterSpacing) {
            dVar.f21254e0 = letterSpacing;
            dVar.i(false);
        }
        int gravity = this.f5293j.getGravity();
        dVar.l((gravity & (-113)) | 48);
        if (dVar.f21258h != gravity) {
            dVar.f21258h = gravity;
            dVar.i(false);
        }
        this.f5293j.addTextChangedListener(new l2(this, 1));
        if (this.f5300m0 == null) {
            this.f5300m0 = this.f5293j.getHintTextColors();
        }
        if (this.G) {
            if (TextUtils.isEmpty(this.H)) {
                CharSequence hint = this.f5293j.getHint();
                this.f5295k = hint;
                setHint(hint);
                this.f5293j.setHint((CharSequence) null);
            }
            this.I = true;
        }
        if (this.f5315u != null) {
            m(this.f5293j.getText());
        }
        p();
        this.f5305p.b();
        this.f5289h.bringToFront();
        l lVar = this.f5291i;
        lVar.bringToFront();
        Iterator it = this.f5292i0.iterator();
        while (it.hasNext()) {
            ((a7.k) it.next()).a(this);
        }
        lVar.l();
        if (!isEnabled()) {
            editText.setEnabled(false);
        }
        s(false, true);
    }

    private void setHintInternal(CharSequence charSequence) {
        if (TextUtils.equals(charSequence, this.H)) {
            return;
        }
        this.H = charSequence;
        d dVar = this.f5323y0;
        if (charSequence == null || !TextUtils.equals(dVar.E, charSequence)) {
            dVar.E = charSequence;
            dVar.F = null;
            Bitmap bitmap = dVar.I;
            if (bitmap != null) {
                bitmap.recycle();
                dVar.I = null;
            }
            dVar.i(false);
        }
        if (this.f5321x0) {
            return;
        }
        i();
    }

    private void setPlaceholderTextEnabled(boolean z2) {
        if (this.f5322y == z2) {
            return;
        }
        if (z2) {
            AppCompatTextView appCompatTextView = this.f5324z;
            if (appCompatTextView != null) {
                this.f5286e.addView(appCompatTextView);
                this.f5324z.setVisibility(0);
            }
        } else {
            AppCompatTextView appCompatTextView2 = this.f5324z;
            if (appCompatTextView2 != null) {
                appCompatTextView2.setVisibility(8);
            }
            this.f5324z = null;
        }
        this.f5322y = z2;
    }

    public final void a(float f10) {
        d dVar = this.f5323y0;
        if (dVar.f21247b == f10) {
            return;
        }
        if (this.B0 == null) {
            ValueAnimator valueAnimator = new ValueAnimator();
            this.B0 = valueAnimator;
            valueAnimator.setInterpolator(e6.a.f9220b);
            this.B0.setDuration(167L);
            this.B0.addUpdateListener(new a4.v(5, this));
        }
        this.B0.setFloatValues(dVar.f21247b, f10);
        this.B0.start();
    }

    @Override // android.view.ViewGroup
    public final void addView(View view, int i6, ViewGroup.LayoutParams layoutParams) {
        if (!(view instanceof EditText)) {
            super.addView(view, i6, layoutParams);
            return;
        }
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(layoutParams);
        layoutParams2.gravity = (layoutParams2.gravity & (-113)) | 16;
        FrameLayout frameLayout = this.f5286e;
        frameLayout.addView(view, layoutParams2);
        frameLayout.setLayoutParams(layoutParams);
        r();
        setEditText((EditText) view);
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0027  */
    public final void b() {
        boolean z2;
        h hVar = this.J;
        if (hVar == null) {
            return;
        }
        k kVar = hVar.f24705e.f24684a;
        k kVar2 = this.P;
        if (kVar != kVar2) {
            hVar.setShapeAppearanceModel(kVar2);
        }
        boolean z3 = false;
        if (this.S != 2) {
            z2 = false;
        } else {
            if (this.U > -1 && this.f5282a0 != 0) {
                z2 = true;
            } else {
                z2 = false;
            }
        }
        if (z2) {
            h hVar2 = this.J;
            float f10 = this.U;
            int i6 = this.f5282a0;
            hVar2.f24705e.f24694k = f10;
            hVar2.invalidateSelf();
            ColorStateList colorStateListValueOf = ColorStateList.valueOf(i6);
            w6.g gVar = hVar2.f24705e;
            if (gVar.f24687d != colorStateListValueOf) {
                gVar.f24687d = colorStateListValueOf;
                hVar2.onStateChange(hVar2.getState());
            }
        }
        int iH = this.f5283b0;
        if (this.S == 1) {
            iH = r0.a.h(this.f5283b0, a.D(getContext(), com.sec.android.app.launcher.R.attr.colorSurface, 0));
        }
        this.f5283b0 = iH;
        this.J.k(ColorStateList.valueOf(iH));
        h hVar3 = this.N;
        if (hVar3 != null && this.O != null) {
            if (this.U > -1 && this.f5282a0 != 0) {
                z3 = true;
            }
            if (z3) {
                hVar3.k(this.f5293j.isFocused() ? ColorStateList.valueOf(this.f5304o0) : ColorStateList.valueOf(this.f5282a0));
                this.O.k(ColorStateList.valueOf(this.f5282a0));
            }
            invalidate();
        }
        q();
    }

    public final int c() {
        float fE;
        if (!this.G) {
            return 0;
        }
        int i6 = this.S;
        d dVar = this.f5323y0;
        if (i6 == 0) {
            fE = dVar.e();
        } else {
            if (i6 != 2) {
                return 0;
            }
            fE = dVar.e() / 2.0f;
        }
        return (int) fE;
    }

    public final boolean d() {
        return this.G && !TextUtils.isEmpty(this.H) && (this.J instanceof f);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void dispatchProvideAutofillStructure(ViewStructure viewStructure, int i6) {
        EditText editText = this.f5293j;
        if (editText == null) {
            super.dispatchProvideAutofillStructure(viewStructure, i6);
            return;
        }
        if (this.f5295k != null) {
            boolean z2 = this.I;
            this.I = false;
            CharSequence hint = editText.getHint();
            this.f5293j.setHint(this.f5295k);
            try {
                super.dispatchProvideAutofillStructure(viewStructure, i6);
                return;
            } finally {
                this.f5293j.setHint(hint);
                this.I = z2;
            }
        }
        viewStructure.setAutofillId(getAutofillId());
        onProvideAutofillStructure(viewStructure, i6);
        onProvideAutofillVirtualStructure(viewStructure, i6);
        FrameLayout frameLayout = this.f5286e;
        viewStructure.setChildCount(frameLayout.getChildCount());
        for (int i10 = 0; i10 < frameLayout.getChildCount(); i10++) {
            View childAt = frameLayout.getChildAt(i10);
            ViewStructure viewStructureNewChild = viewStructure.newChild(i10);
            childAt.dispatchProvideAutofillStructure(viewStructureNewChild, i6);
            if (childAt == this.f5293j) {
                viewStructureNewChild.setHint(getHint());
            }
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void dispatchRestoreInstanceState(SparseArray sparseArray) {
        this.D0 = true;
        super.dispatchRestoreInstanceState(sparseArray);
        this.D0 = false;
    }

    @Override // android.view.View
    public final void draw(Canvas canvas) {
        h hVar;
        super.draw(canvas);
        boolean z2 = this.G;
        d dVar = this.f5323y0;
        if (z2) {
            dVar.d(canvas);
        }
        if (this.O == null || (hVar = this.N) == null) {
            return;
        }
        hVar.draw(canvas);
        if (this.f5293j.isFocused()) {
            Rect bounds = this.O.getBounds();
            Rect bounds2 = this.N.getBounds();
            float f10 = dVar.f21247b;
            int iCenterX = bounds2.centerX();
            bounds.left = e6.a.b(f10, iCenterX, bounds2.left);
            bounds.right = e6.a.b(f10, iCenterX, bounds2.right);
            this.O.draw(canvas);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void drawableStateChanged() {
        if (this.C0) {
            return;
        }
        this.C0 = true;
        super.drawableStateChanged();
        int[] drawableState = getDrawableState();
        d dVar = this.f5323y0;
        boolean zR = dVar != null ? dVar.r(drawableState) | false : false;
        if (this.f5293j != null) {
            WeakHashMap weakHashMap = y0.f25901a;
            s(n0.c(this) && isEnabled(), false);
        }
        p();
        v();
        if (zR) {
            invalidate();
        }
        this.C0 = false;
    }

    public final h e(boolean z2) {
        int iA;
        float dimensionPixelOffset = getResources().getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.mtrl_shape_corner_size_small_component);
        float f10 = z2 ? dimensionPixelOffset : 0.0f;
        EditText editText = this.f5293j;
        float popupElevation = editText instanceof q ? ((q) editText).getPopupElevation() : getResources().getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.mtrl_exposed_dropdown_menu_popup_elevation);
        int dimensionPixelOffset2 = getResources().getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.mtrl_exposed_dropdown_menu_popup_vertical_padding);
        w8.d dVar = new w8.d();
        dVar.f24830e = new w6.a(f10);
        dVar.f24831f = new w6.a(f10);
        dVar.f24833h = new w6.a(dimensionPixelOffset);
        dVar.f24832g = new w6.a(dimensionPixelOffset);
        k kVar = new k(dVar);
        Context context = getContext();
        Paint paint = h.C;
        TypedValue typedValueC0 = xn.s.c0(context, com.sec.android.app.launcher.R.attr.colorSurface, h.class.getSimpleName());
        int i6 = typedValueC0.resourceId;
        if (i6 != 0) {
            Object obj = g.f17990a;
            iA = c.a(context, i6);
        } else {
            iA = typedValueC0.data;
        }
        h hVar = new h();
        hVar.i(context);
        hVar.k(ColorStateList.valueOf(iA));
        hVar.j(popupElevation);
        hVar.setShapeAppearanceModel(kVar);
        w6.g gVar = hVar.f24705e;
        if (gVar.f24691h == null) {
            gVar.f24691h = new Rect();
        }
        hVar.f24705e.f24691h.set(0, dimensionPixelOffset2, 0, dimensionPixelOffset2);
        hVar.invalidateSelf();
        return hVar;
    }

    public final int f(int i6, boolean z2) {
        int compoundPaddingLeft = this.f5293j.getCompoundPaddingLeft() + i6;
        return (getPrefixText() == null || z2) ? compoundPaddingLeft : (compoundPaddingLeft - getPrefixTextView().getMeasuredWidth()) + getPrefixTextView().getPaddingLeft();
    }

    public final int g(int i6, boolean z2) {
        int compoundPaddingRight = i6 - this.f5293j.getCompoundPaddingRight();
        return (getPrefixText() == null || !z2) ? compoundPaddingRight : compoundPaddingRight + (getPrefixTextView().getMeasuredWidth() - getPrefixTextView().getPaddingRight());
    }

    @Override // android.widget.LinearLayout, android.view.View
    public int getBaseline() {
        EditText editText = this.f5293j;
        if (editText == null) {
            return super.getBaseline();
        }
        return c() + getPaddingTop() + editText.getBaseline();
    }

    public h getBoxBackground() {
        int i6 = this.S;
        if (i6 == 1 || i6 == 2) {
            return this.J;
        }
        throw new IllegalStateException();
    }

    public int getBoxBackgroundColor() {
        return this.f5283b0;
    }

    public int getBoxBackgroundMode() {
        return this.S;
    }

    public int getBoxCollapsedPaddingTop() {
        return this.T;
    }

    public float getBoxCornerRadiusBottomEnd() {
        boolean zY = a.Y(this);
        RectF rectF = this.f5287e0;
        return zY ? this.P.f24733h.a(rectF) : this.P.f24732g.a(rectF);
    }

    public float getBoxCornerRadiusBottomStart() {
        boolean zY = a.Y(this);
        RectF rectF = this.f5287e0;
        return zY ? this.P.f24732g.a(rectF) : this.P.f24733h.a(rectF);
    }

    public float getBoxCornerRadiusTopEnd() {
        boolean zY = a.Y(this);
        RectF rectF = this.f5287e0;
        return zY ? this.P.f24730e.a(rectF) : this.P.f24731f.a(rectF);
    }

    public float getBoxCornerRadiusTopStart() {
        boolean zY = a.Y(this);
        RectF rectF = this.f5287e0;
        return zY ? this.P.f24731f.a(rectF) : this.P.f24730e.a(rectF);
    }

    public int getBoxStrokeColor() {
        return this.f5308q0;
    }

    public ColorStateList getBoxStrokeErrorColor() {
        return this.f5310r0;
    }

    public int getBoxStrokeWidth() {
        return this.V;
    }

    public int getBoxStrokeWidthFocused() {
        return this.W;
    }

    public int getCounterMaxLength() {
        return this.f5309r;
    }

    public CharSequence getCounterOverflowDescription() {
        AppCompatTextView appCompatTextView;
        if (this.f5307q && this.f5311s && (appCompatTextView = this.f5315u) != null) {
            return appCompatTextView.getContentDescription();
        }
        return null;
    }

    public ColorStateList getCounterOverflowTextColor() {
        return this.E;
    }

    public ColorStateList getCounterTextColor() {
        return this.E;
    }

    public ColorStateList getDefaultHintTextColor() {
        return this.f5300m0;
    }

    public EditText getEditText() {
        return this.f5293j;
    }

    public CharSequence getEndIconContentDescription() {
        return this.f5291i.f192m.getContentDescription();
    }

    public Drawable getEndIconDrawable() {
        return this.f5291i.f192m.getDrawable();
    }

    public int getEndIconMode() {
        return this.f5291i.f194o;
    }

    public CheckableImageButton getEndIconView() {
        return this.f5291i.f192m;
    }

    public CharSequence getError() {
        o oVar = this.f5305p;
        if (oVar.f224k) {
            return oVar.f223j;
        }
        return null;
    }

    public CharSequence getErrorContentDescription() {
        return this.f5305p.f226m;
    }

    public int getErrorCurrentTextColors() {
        AppCompatTextView appCompatTextView = this.f5305p.f225l;
        if (appCompatTextView != null) {
            return appCompatTextView.getCurrentTextColor();
        }
        return -1;
    }

    public Drawable getErrorIconDrawable() {
        return this.f5291i.f188i.getDrawable();
    }

    public CharSequence getHelperText() {
        o oVar = this.f5305p;
        if (oVar.f230q) {
            return oVar.f229p;
        }
        return null;
    }

    public int getHelperTextCurrentTextColor() {
        AppCompatTextView appCompatTextView = this.f5305p.f231r;
        if (appCompatTextView != null) {
            return appCompatTextView.getCurrentTextColor();
        }
        return -1;
    }

    public CharSequence getHint() {
        if (this.G) {
            return this.H;
        }
        return null;
    }

    public final float getHintCollapsedTextHeight() {
        return this.f5323y0.e();
    }

    public final int getHintCurrentCollapsedTextColor() {
        d dVar = this.f5323y0;
        return dVar.f(dVar.f21268m);
    }

    public ColorStateList getHintTextColor() {
        return this.f5302n0;
    }

    public v getLengthCounter() {
        return this.f5313t;
    }

    public int getMaxEms() {
        return this.f5299m;
    }

    public int getMaxWidth() {
        return this.f5303o;
    }

    public int getMinEms() {
        return this.f5297l;
    }

    public int getMinWidth() {
        return this.f5301n;
    }

    @Deprecated
    public CharSequence getPasswordVisibilityToggleContentDescription() {
        return this.f5291i.f192m.getContentDescription();
    }

    @Deprecated
    public Drawable getPasswordVisibilityToggleDrawable() {
        return this.f5291i.f192m.getDrawable();
    }

    public CharSequence getPlaceholderText() {
        if (this.f5322y) {
            return this.f5320x;
        }
        return null;
    }

    public int getPlaceholderTextAppearance() {
        return this.B;
    }

    public ColorStateList getPlaceholderTextColor() {
        return this.A;
    }

    public CharSequence getPrefixText() {
        return this.f5289h.f250i;
    }

    public ColorStateList getPrefixTextColor() {
        return this.f5289h.f249h.getTextColors();
    }

    public TextView getPrefixTextView() {
        return this.f5289h.f249h;
    }

    public CharSequence getStartIconContentDescription() {
        return this.f5289h.f251j.getContentDescription();
    }

    public Drawable getStartIconDrawable() {
        return this.f5289h.f251j.getDrawable();
    }

    public CharSequence getSuffixText() {
        return this.f5291i.f199t;
    }

    public ColorStateList getSuffixTextColor() {
        return this.f5291i.f200u.getTextColors();
    }

    public TextView getSuffixTextView() {
        return this.f5291i.f200u;
    }

    public Typeface getTypeface() {
        return this.f0;
    }

    public final void h() {
        int i6 = this.S;
        if (i6 == 0) {
            this.J = null;
            this.N = null;
            this.O = null;
        } else if (i6 == 1) {
            this.J = new h(this.P);
            this.N = new h();
            this.O = new h();
        } else {
            if (i6 != 2) {
                throw new IllegalArgumentException(com.honeyspace.ui.common.parser.a.l(new StringBuilder(), this.S, " is illegal; only @BoxBackgroundMode constants are supported."));
            }
            if (!this.G || (this.J instanceof f)) {
                this.J = new h(this.P);
            } else {
                this.J = new f(this.P);
            }
            this.N = null;
            this.O = null;
        }
        q();
        v();
        if (this.S == 1) {
            if (getContext().getResources().getConfiguration().fontScale >= 2.0f) {
                this.T = getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.material_font_2_0_box_collapsed_padding_top);
            } else if (a.X(getContext())) {
                this.T = getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.material_font_1_3_box_collapsed_padding_top);
            }
        }
        if (this.f5293j != null && this.S == 1) {
            if (getContext().getResources().getConfiguration().fontScale >= 2.0f) {
                EditText editText = this.f5293j;
                WeakHashMap weakHashMap = y0.f25901a;
                l0.k(editText, l0.f(editText), getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.material_filled_edittext_font_2_0_padding_top), l0.e(this.f5293j), getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.material_filled_edittext_font_2_0_padding_bottom));
            } else if (a.X(getContext())) {
                EditText editText2 = this.f5293j;
                WeakHashMap weakHashMap2 = y0.f25901a;
                l0.k(editText2, l0.f(editText2), getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.material_filled_edittext_font_1_3_padding_top), l0.e(this.f5293j), getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.material_filled_edittext_font_1_3_padding_bottom));
            }
        }
        if (this.S != 0) {
            r();
        }
        EditText editText3 = this.f5293j;
        if (editText3 instanceof AutoCompleteTextView) {
            AutoCompleteTextView autoCompleteTextView = (AutoCompleteTextView) editText3;
            if (autoCompleteTextView.getDropDownBackground() == null) {
                int i10 = this.S;
                if (i10 == 2) {
                    autoCompleteTextView.setDropDownBackgroundDrawable(getOrCreateOutlinedDropDownMenuBackground());
                } else if (i10 == 1) {
                    autoCompleteTextView.setDropDownBackgroundDrawable(getOrCreateFilledDropDownMenuBackground());
                }
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:43:0x008c  */
    public final void i() {
        float f10;
        float f11;
        float f12;
        RectF rectF;
        float f13;
        int i6;
        int i10;
        if (d()) {
            int width = this.f5293j.getWidth();
            int gravity = this.f5293j.getGravity();
            d dVar = this.f5323y0;
            boolean zB = dVar.b(dVar.E);
            dVar.G = zB;
            Rect rect = dVar.f21255f;
            if (gravity != 17 && (gravity & 7) != 1) {
                if ((gravity & 8388613) == 8388613 || (gravity & 5) == 5) {
                    if (zB) {
                        i10 = rect.left;
                        f12 = i10;
                    } else {
                        f10 = rect.right;
                        f11 = dVar.f21259h0;
                    }
                } else if (zB) {
                    f10 = rect.right;
                    f11 = dVar.f21259h0;
                } else {
                    i10 = rect.left;
                    f12 = i10;
                }
                float fMax = Math.max(f12, rect.left);
                rectF = this.f5287e0;
                rectF.left = fMax;
                rectF.top = rect.top;
                if (gravity != 17 || (gravity & 7) == 1) {
                    f13 = (width / 2.0f) + (dVar.f21259h0 / 2.0f);
                } else if ((gravity & 8388613) == 8388613 || (gravity & 5) == 5) {
                    if (dVar.G) {
                        f13 = dVar.f21259h0 + fMax;
                    } else {
                        i6 = rect.right;
                        f13 = i6;
                    }
                } else if (dVar.G) {
                    i6 = rect.right;
                    f13 = i6;
                } else {
                    f13 = dVar.f21259h0 + fMax;
                }
                rectF.right = Math.min(f13, rect.right);
                rectF.bottom = dVar.e() + rect.top;
                if (rectF.width() > 0.0f || rectF.height() <= 0.0f) {
                }
                float f14 = rectF.left;
                float f15 = this.R;
                rectF.left = f14 - f15;
                rectF.right += f15;
                rectF.offset(-getPaddingLeft(), ((-getPaddingTop()) - (rectF.height() / 2.0f)) + this.U);
                f fVar = (f) this.J;
                fVar.getClass();
                fVar.o(rectF.left, rectF.top, rectF.right, rectF.bottom);
                return;
            }
            f10 = width / 2.0f;
            f11 = dVar.f21259h0 / 2.0f;
            f12 = f10 - f11;
            float fMax2 = Math.max(f12, rect.left);
            rectF = this.f5287e0;
            rectF.left = fMax2;
            rectF.top = rect.top;
            if (gravity != 17) {
                f13 = (width / 2.0f) + (dVar.f21259h0 / 2.0f);
            } else {
                f13 = (width / 2.0f) + (dVar.f21259h0 / 2.0f);
            }
            rectF.right = Math.min(f13, rect.right);
            rectF.bottom = dVar.e() + rect.top;
            if (rectF.width() > 0.0f) {
            }
        }
    }

    public final void k(TextView textView, int i6) {
        boolean z2 = true;
        try {
            textView.setTextAppearance(i6);
            if (textView.getTextColors().getDefaultColor() != -65281) {
                z2 = false;
            }
        } catch (Exception unused) {
        }
        if (z2) {
            textView.setTextAppearance(2132017896);
            Context context = getContext();
            Object obj = g.f17990a;
            textView.setTextColor(c.a(context, com.sec.android.app.launcher.R.color.design_error));
        }
    }

    public final boolean l() {
        o oVar = this.f5305p;
        return (oVar.f222i != 1 || oVar.f225l == null || TextUtils.isEmpty(oVar.f223j)) ? false : true;
    }

    public final void m(Editable editable) {
        ((b) this.f5313t).getClass();
        int length = editable != null ? editable.length() : 0;
        boolean z2 = this.f5311s;
        int i6 = this.f5309r;
        String string = null;
        if (i6 == -1) {
            this.f5315u.setText(String.valueOf(length));
            this.f5315u.setContentDescription(null);
            this.f5311s = false;
        } else {
            this.f5311s = length > i6;
            Context context = getContext();
            this.f5315u.setContentDescription(context.getString(this.f5311s ? com.sec.android.app.launcher.R.string.character_counter_overflowed_content_description : com.sec.android.app.launcher.R.string.character_counter_content_description, Integer.valueOf(length), Integer.valueOf(this.f5309r)));
            if (z2 != this.f5311s) {
                n();
            }
            String str = w0.c.f24603d;
            Locale locale = Locale.getDefault();
            int i10 = w0.l.f24621a;
            w0.c cVar = w0.k.a(locale) == 1 ? w0.c.f24606g : w0.c.f24605f;
            AppCompatTextView appCompatTextView = this.f5315u;
            String string2 = getContext().getString(com.sec.android.app.launcher.R.string.character_counter_pattern, Integer.valueOf(length), Integer.valueOf(this.f5309r));
            if (string2 == null) {
                cVar.getClass();
            } else {
                string = cVar.c(string2, cVar.f24609c).toString();
            }
            appCompatTextView.setText(string);
        }
        if (this.f5293j == null || z2 == this.f5311s) {
            return;
        }
        s(false, false);
        v();
        p();
    }

    public final void n() {
        ColorStateList colorStateList;
        ColorStateList colorStateList2;
        AppCompatTextView appCompatTextView = this.f5315u;
        if (appCompatTextView != null) {
            k(appCompatTextView, this.f5311s ? this.f5317v : this.w);
            if (!this.f5311s && (colorStateList2 = this.E) != null) {
                this.f5315u.setTextColor(colorStateList2);
            }
            if (!this.f5311s || (colorStateList = this.F) == null) {
                return;
            }
            this.f5315u.setTextColor(colorStateList);
        }
    }

    /* JADX WARN: Code duplicated, block: B:29:0x007d  */
    /* JADX WARN: Code duplicated, block: B:41:0x0099  */
    /* JADX WARN: Code duplicated, block: B:43:0x009f  */
    /* JADX WARN: Code duplicated, block: B:44:0x00a1  */
    public final boolean o() {
        boolean z2;
        boolean z3;
        if (this.f5293j == null) {
            return false;
        }
        Drawable startIconDrawable = getStartIconDrawable();
        boolean z9 = true;
        s sVar = this.f5289h;
        CheckableImageButton checkableImageButton = null;
        if ((startIconDrawable != null || (getPrefixText() != null && getPrefixTextView().getVisibility() == 0)) && sVar.getMeasuredWidth() > 0) {
            int measuredWidth = sVar.getMeasuredWidth() - this.f5293j.getPaddingLeft();
            if (this.f5288g0 == null || this.f5290h0 != measuredWidth) {
                ColorDrawable colorDrawable = new ColorDrawable();
                this.f5288g0 = colorDrawable;
                this.f5290h0 = measuredWidth;
                colorDrawable.setBounds(0, 0, measuredWidth, 1);
            }
            Drawable[] drawableArrA = c1.q.a(this.f5293j);
            Drawable drawable = drawableArrA[0];
            ColorDrawable colorDrawable2 = this.f5288g0;
            if (drawable != colorDrawable2) {
                c1.q.e(this.f5293j, colorDrawable2, drawableArrA[1], drawableArrA[2], drawableArrA[3]);
                z2 = true;
            } else {
                z2 = false;
            }
        } else if (this.f5288g0 != null) {
            Drawable[] drawableArrA2 = c1.q.a(this.f5293j);
            c1.q.e(this.f5293j, null, drawableArrA2[1], drawableArrA2[2], drawableArrA2[3]);
            this.f5288g0 = null;
            z2 = true;
        } else {
            z2 = false;
        }
        l lVar = this.f5291i;
        if (!lVar.d()) {
            if (!((lVar.f194o != 0) && lVar.c()) && lVar.f199t == null) {
                z3 = false;
            } else if (lVar.getMeasuredWidth() > 0) {
                z3 = true;
            } else {
                z3 = false;
            }
        } else if (lVar.getMeasuredWidth() > 0) {
            z3 = true;
        } else {
            z3 = false;
        }
        if (z3) {
            int measuredWidth2 = lVar.f200u.getMeasuredWidth() - this.f5293j.getPaddingRight();
            if (lVar.d()) {
                checkableImageButton = lVar.f188i;
            } else {
                if ((lVar.f194o != 0) && lVar.c()) {
                    checkableImageButton = lVar.f192m;
                }
            }
            if (checkableImageButton != null) {
                measuredWidth2 = j.c((ViewGroup.MarginLayoutParams) checkableImageButton.getLayoutParams()) + checkableImageButton.getMeasuredWidth() + measuredWidth2;
            }
            Drawable[] drawableArrA3 = c1.q.a(this.f5293j);
            ColorDrawable colorDrawable3 = this.f5294j0;
            if (colorDrawable3 == null || this.f5296k0 == measuredWidth2) {
                if (colorDrawable3 == null) {
                    ColorDrawable colorDrawable4 = new ColorDrawable();
                    this.f5294j0 = colorDrawable4;
                    this.f5296k0 = measuredWidth2;
                    colorDrawable4.setBounds(0, 0, measuredWidth2, 1);
                }
                Drawable drawable2 = drawableArrA3[2];
                ColorDrawable colorDrawable5 = this.f5294j0;
                if (drawable2 != colorDrawable5) {
                    this.f5298l0 = drawable2;
                    c1.q.e(this.f5293j, drawableArrA3[0], drawableArrA3[1], colorDrawable5, drawableArrA3[3]);
                } else {
                    z9 = z2;
                }
            } else {
                this.f5296k0 = measuredWidth2;
                colorDrawable3.setBounds(0, 0, measuredWidth2, 1);
                c1.q.e(this.f5293j, drawableArrA3[0], drawableArrA3[1], this.f5294j0, drawableArrA3[3]);
            }
        } else {
            if (this.f5294j0 == null) {
                return z2;
            }
            Drawable[] drawableArrA4 = c1.q.a(this.f5293j);
            if (drawableArrA4[2] == this.f5294j0) {
                c1.q.e(this.f5293j, drawableArrA4[0], drawableArrA4[1], this.f5298l0, drawableArrA4[3]);
            } else {
                z9 = z2;
            }
            this.f5294j0 = null;
        }
        return z9;
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        this.f5323y0.h(configuration);
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        super.onLayout(z2, i6, i10, i11, i12);
        EditText editText = this.f5293j;
        if (editText != null) {
            Rect rect = this.f5284c0;
            e.a(this, editText, rect);
            h hVar = this.N;
            if (hVar != null) {
                int i13 = rect.bottom;
                hVar.setBounds(rect.left, i13 - this.V, rect.right, i13);
            }
            h hVar2 = this.O;
            if (hVar2 != null) {
                int i14 = rect.bottom;
                hVar2.setBounds(rect.left, i14 - this.W, rect.right, i14);
            }
            if (this.G) {
                float textSize = this.f5293j.getTextSize();
                d dVar = this.f5323y0;
                if (dVar.f21262j != textSize) {
                    dVar.f21262j = textSize;
                    dVar.i(false);
                }
                int gravity = this.f5293j.getGravity();
                dVar.l((gravity & (-113)) | 48);
                if (dVar.f21258h != gravity) {
                    dVar.f21258h = gravity;
                    dVar.i(false);
                }
                if (this.f5293j == null) {
                    throw new IllegalStateException();
                }
                boolean zY = a.Y(this);
                int i15 = rect.bottom;
                Rect rect2 = this.f5285d0;
                rect2.bottom = i15;
                int i16 = this.S;
                if (i16 == 1) {
                    rect2.left = f(rect.left, zY);
                    rect2.top = rect.top + this.T;
                    rect2.right = g(rect.right, zY);
                } else if (i16 != 2) {
                    rect2.left = f(rect.left, zY);
                    rect2.top = getPaddingTop();
                    rect2.right = g(rect.right, zY);
                } else {
                    rect2.left = this.f5293j.getPaddingLeft() + rect.left;
                    rect2.top = rect.top - c();
                    rect2.right = rect.right - this.f5293j.getPaddingRight();
                }
                int i17 = rect2.left;
                int i18 = rect2.top;
                int i19 = rect2.right;
                int i20 = rect2.bottom;
                Rect rect3 = dVar.f21255f;
                if (!(rect3.left == i17 && rect3.top == i18 && rect3.right == i19 && rect3.bottom == i20)) {
                    rect3.set(i17, i18, i19, i20);
                    dVar.Q = true;
                }
                if (this.f5293j == null) {
                    throw new IllegalStateException();
                }
                TextPaint textPaint = dVar.S;
                textPaint.setTextSize(dVar.f21262j);
                textPaint.setTypeface(dVar.f21281x);
                textPaint.setLetterSpacing(dVar.f21254e0);
                float f10 = -textPaint.ascent();
                rect2.left = this.f5293j.getCompoundPaddingLeft() + rect.left;
                rect2.top = this.S == 1 && this.f5293j.getMinLines() <= 1 ? (int) (rect.centerY() - (f10 / 2.0f)) : rect.top + this.f5293j.getCompoundPaddingTop();
                rect2.right = rect.right - this.f5293j.getCompoundPaddingRight();
                int compoundPaddingBottom = this.S == 1 && this.f5293j.getMinLines() <= 1 ? (int) (rect2.top + f10) : rect.bottom - this.f5293j.getCompoundPaddingBottom();
                rect2.bottom = compoundPaddingBottom;
                int i21 = rect2.left;
                int i22 = rect2.top;
                int i23 = rect2.right;
                Rect rect4 = dVar.f21253e;
                if (!(rect4.left == i21 && rect4.top == i22 && rect4.right == i23 && rect4.bottom == compoundPaddingBottom)) {
                    rect4.set(i21, i22, i23, compoundPaddingBottom);
                    dVar.Q = true;
                }
                dVar.i(false);
                if (!d() || this.f5321x0) {
                    return;
                }
                i();
            }
        }
    }

    @Override // android.widget.LinearLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        boolean z2;
        EditText editText;
        int iMax;
        super.onMeasure(i6, i10);
        EditText editText2 = this.f5293j;
        int i11 = 1;
        l lVar = this.f5291i;
        if (editText2 != null && this.f5293j.getMeasuredHeight() < (iMax = Math.max(lVar.getMeasuredHeight(), this.f5289h.getMeasuredHeight()))) {
            this.f5293j.setMinimumHeight(iMax);
            z2 = true;
        } else {
            z2 = false;
        }
        boolean zO = o();
        if (z2 || zO) {
            this.f5293j.post(new t(this, i11));
        }
        if (this.f5324z != null && (editText = this.f5293j) != null) {
            this.f5324z.setGravity(editText.getGravity());
            this.f5324z.setPadding(this.f5293j.getCompoundPaddingLeft(), this.f5293j.getCompoundPaddingTop(), this.f5293j.getCompoundPaddingRight(), this.f5293j.getCompoundPaddingBottom());
        }
        lVar.l();
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof w)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        w wVar = (w) parcelable;
        super.onRestoreInstanceState(wVar.f10140e);
        setError(wVar.f259i);
        if (wVar.f260j) {
            post(new t(this, 0));
        }
        requestLayout();
    }

    @Override // android.widget.LinearLayout, android.view.View
    public final void onRtlPropertiesChanged(int i6) {
        super.onRtlPropertiesChanged(i6);
        boolean z2 = false;
        boolean z3 = i6 == 1;
        boolean z9 = this.Q;
        if (z3 != z9) {
            if (z3 && !z9) {
                z2 = true;
            }
            w6.c cVar = this.P.f24730e;
            RectF rectF = this.f5287e0;
            float fA = cVar.a(rectF);
            float fA2 = this.P.f24731f.a(rectF);
            float fA3 = this.P.f24733h.a(rectF);
            float fA4 = this.P.f24732g.a(rectF);
            float f10 = z2 ? fA : fA2;
            if (z2) {
                fA = fA2;
            }
            float f11 = z2 ? fA3 : fA4;
            if (z2) {
                fA3 = fA4;
            }
            boolean zY = a.Y(this);
            this.Q = zY;
            float f12 = zY ? fA : f10;
            if (!zY) {
                f10 = fA;
            }
            float f13 = zY ? fA3 : f11;
            if (!zY) {
                f11 = fA3;
            }
            h hVar = this.J;
            if (hVar != null && hVar.f24705e.f24684a.f24730e.a(hVar.h()) == f12) {
                h hVar2 = this.J;
                if (hVar2.f24705e.f24684a.f24731f.a(hVar2.h()) == f10) {
                    h hVar3 = this.J;
                    if (hVar3.f24705e.f24684a.f24733h.a(hVar3.h()) == f13) {
                        h hVar4 = this.J;
                        if (hVar4.f24705e.f24684a.f24732g.a(hVar4.h()) == f11) {
                            return;
                        }
                    }
                }
            }
            k kVar = this.P;
            kVar.getClass();
            w8.d dVar = new w8.d(kVar);
            dVar.f24830e = new w6.a(f12);
            dVar.f24831f = new w6.a(f10);
            dVar.f24833h = new w6.a(f13);
            dVar.f24832g = new w6.a(f11);
            this.P = new k(dVar);
            b();
        }
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        w wVar = new w(super.onSaveInstanceState());
        if (l()) {
            wVar.f259i = getError();
        }
        l lVar = this.f5291i;
        wVar.f260j = (lVar.f194o != 0) && lVar.f192m.isChecked();
        return wVar;
    }

    public final void p() {
        Drawable background;
        AppCompatTextView appCompatTextView;
        PorterDuffColorFilter porterDuffColorFilterE;
        PorterDuffColorFilter porterDuffColorFilterE2;
        EditText editText = this.f5293j;
        if (editText == null || this.S != 0 || (background = editText.getBackground()) == null) {
            return;
        }
        Rect rect = h1.f1054a;
        Drawable drawableMutate = background.mutate();
        if (l()) {
            int errorCurrentTextColors = getErrorCurrentTextColors();
            PorterDuff.Mode mode = PorterDuff.Mode.SRC_IN;
            androidx.appcompat.widget.v vVar = androidx.appcompat.widget.v.f1319b;
            synchronized (androidx.appcompat.widget.v.class) {
                porterDuffColorFilterE2 = h2.e(errorCurrentTextColors, mode);
            }
            drawableMutate.setColorFilter(porterDuffColorFilterE2);
            return;
        }
        if (!this.f5311s || (appCompatTextView = this.f5315u) == null) {
            drawableMutate.clearColorFilter();
            this.f5293j.refreshDrawableState();
            return;
        }
        int currentTextColor = appCompatTextView.getCurrentTextColor();
        PorterDuff.Mode mode2 = PorterDuff.Mode.SRC_IN;
        androidx.appcompat.widget.v vVar2 = androidx.appcompat.widget.v.f1319b;
        synchronized (androidx.appcompat.widget.v.class) {
            porterDuffColorFilterE = h2.e(currentTextColor, mode2);
        }
        drawableMutate.setColorFilter(porterDuffColorFilterE);
    }

    public final void q() {
        EditText editText = this.f5293j;
        if (editText == null || this.J == null) {
            return;
        }
        if ((this.M || editText.getBackground() == null) && this.S != 0) {
            EditText editText2 = this.f5293j;
            Drawable editTextBoxBackground = getEditTextBoxBackground();
            WeakHashMap weakHashMap = y0.f25901a;
            k0.q(editText2, editTextBoxBackground);
            this.M = true;
        }
    }

    public final void r() {
        if (this.S != 1) {
            FrameLayout frameLayout = this.f5286e;
            LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) frameLayout.getLayoutParams();
            int iC = c();
            if (iC != layoutParams.topMargin) {
                layoutParams.topMargin = iC;
                frameLayout.requestLayout();
            }
        }
    }

    public final void s(boolean z2, boolean z3) {
        ColorStateList colorStateList;
        AppCompatTextView appCompatTextView;
        boolean zIsEnabled = isEnabled();
        EditText editText = this.f5293j;
        boolean z9 = (editText == null || TextUtils.isEmpty(editText.getText())) ? false : true;
        EditText editText2 = this.f5293j;
        boolean z10 = editText2 != null && editText2.hasFocus();
        ColorStateList colorStateList2 = this.f5300m0;
        d dVar = this.f5323y0;
        if (colorStateList2 != null) {
            dVar.k(colorStateList2);
            ColorStateList colorStateList3 = this.f5300m0;
            if (dVar.f21266l != colorStateList3) {
                dVar.f21266l = colorStateList3;
                dVar.i(false);
            }
        }
        if (!zIsEnabled) {
            ColorStateList colorStateList4 = this.f5300m0;
            int colorForState = colorStateList4 != null ? colorStateList4.getColorForState(new int[]{-16842910}, this.f5319w0) : this.f5319w0;
            dVar.k(ColorStateList.valueOf(colorForState));
            ColorStateList colorStateListValueOf = ColorStateList.valueOf(colorForState);
            if (dVar.f21266l != colorStateListValueOf) {
                dVar.f21266l = colorStateListValueOf;
                dVar.i(false);
            }
        } else if (l()) {
            AppCompatTextView appCompatTextView2 = this.f5305p.f225l;
            dVar.k(appCompatTextView2 != null ? appCompatTextView2.getTextColors() : null);
        } else if (this.f5311s && (appCompatTextView = this.f5315u) != null) {
            dVar.k(appCompatTextView.getTextColors());
        } else if (z10 && (colorStateList = this.f5302n0) != null) {
            dVar.k(colorStateList);
        }
        l lVar = this.f5291i;
        s sVar = this.f5289h;
        if (z9 || !this.f5325z0 || (isEnabled() && z10)) {
            if (z3 || this.f5321x0) {
                ValueAnimator valueAnimator = this.B0;
                if (valueAnimator != null && valueAnimator.isRunning()) {
                    this.B0.cancel();
                }
                if (z2 && this.A0) {
                    a(1.0f);
                } else {
                    dVar.p(1.0f);
                }
                this.f5321x0 = false;
                if (d()) {
                    i();
                }
                EditText editText3 = this.f5293j;
                t(editText3 != null ? editText3.getText() : null);
                sVar.f255n = false;
                sVar.d();
                lVar.f201v = false;
                lVar.m();
                return;
            }
            return;
        }
        if (z3 || !this.f5321x0) {
            ValueAnimator valueAnimator2 = this.B0;
            if (valueAnimator2 != null && valueAnimator2.isRunning()) {
                this.B0.cancel();
            }
            if (z2 && this.A0) {
                a(0.0f);
            } else {
                dVar.p(0.0f);
            }
            if (d() && (!((f) this.J).D.isEmpty()) && d()) {
                ((f) this.J).o(0.0f, 0.0f, 0.0f, 0.0f);
            }
            this.f5321x0 = true;
            AppCompatTextView appCompatTextView3 = this.f5324z;
            if (appCompatTextView3 != null && this.f5322y) {
                appCompatTextView3.setText((CharSequence) null);
                r3.u.a(this.f5286e, this.D);
                this.f5324z.setVisibility(4);
            }
            sVar.f255n = true;
            sVar.d();
            lVar.f201v = true;
            lVar.m();
        }
    }

    public void setBoxBackgroundColor(int i6) {
        if (this.f5283b0 != i6) {
            this.f5283b0 = i6;
            this.f5312s0 = i6;
            this.f5316u0 = i6;
            this.f5318v0 = i6;
            b();
        }
    }

    public void setBoxBackgroundColorResource(int i6) {
        Context context = getContext();
        Object obj = g.f17990a;
        setBoxBackgroundColor(c.a(context, i6));
    }

    public void setBoxBackgroundColorStateList(ColorStateList colorStateList) {
        int defaultColor = colorStateList.getDefaultColor();
        this.f5312s0 = defaultColor;
        this.f5283b0 = defaultColor;
        this.f5314t0 = colorStateList.getColorForState(new int[]{-16842910}, -1);
        this.f5316u0 = colorStateList.getColorForState(new int[]{R.attr.state_focused, R.attr.state_enabled}, -1);
        this.f5318v0 = colorStateList.getColorForState(new int[]{R.attr.state_hovered, R.attr.state_enabled}, -1);
        b();
    }

    public void setBoxBackgroundMode(int i6) {
        if (i6 == this.S) {
            return;
        }
        this.S = i6;
        if (this.f5293j != null) {
            h();
        }
    }

    public void setBoxCollapsedPaddingTop(int i6) {
        this.T = i6;
    }

    public void setBoxStrokeColor(int i6) {
        if (this.f5308q0 != i6) {
            this.f5308q0 = i6;
            v();
        }
    }

    public void setBoxStrokeColorStateList(ColorStateList colorStateList) {
        if (colorStateList.isStateful()) {
            this.f5304o0 = colorStateList.getDefaultColor();
            this.f5319w0 = colorStateList.getColorForState(new int[]{-16842910}, -1);
            this.f5306p0 = colorStateList.getColorForState(new int[]{R.attr.state_hovered, R.attr.state_enabled}, -1);
            this.f5308q0 = colorStateList.getColorForState(new int[]{R.attr.state_focused, R.attr.state_enabled}, -1);
        } else if (this.f5308q0 != colorStateList.getDefaultColor()) {
            this.f5308q0 = colorStateList.getDefaultColor();
        }
        v();
    }

    public void setBoxStrokeErrorColor(ColorStateList colorStateList) {
        if (this.f5310r0 != colorStateList) {
            this.f5310r0 = colorStateList;
            v();
        }
    }

    public void setBoxStrokeWidth(int i6) {
        this.V = i6;
        v();
    }

    public void setBoxStrokeWidthFocused(int i6) {
        this.W = i6;
        v();
    }

    public void setBoxStrokeWidthFocusedResource(int i6) {
        setBoxStrokeWidthFocused(getResources().getDimensionPixelSize(i6));
    }

    public void setBoxStrokeWidthResource(int i6) {
        setBoxStrokeWidth(getResources().getDimensionPixelSize(i6));
    }

    public void setCounterEnabled(boolean z2) {
        if (this.f5307q != z2) {
            o oVar = this.f5305p;
            if (z2) {
                AppCompatTextView appCompatTextView = new AppCompatTextView(getContext(), null);
                this.f5315u = appCompatTextView;
                appCompatTextView.setId(com.sec.android.app.launcher.R.id.textinput_counter);
                Typeface typeface = this.f0;
                if (typeface != null) {
                    this.f5315u.setTypeface(typeface);
                }
                this.f5315u.setMaxLines(1);
                oVar.a(this.f5315u, 2);
                j.h((ViewGroup.MarginLayoutParams) this.f5315u.getLayoutParams(), getResources().getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.mtrl_textinput_counter_margin_start));
                n();
                if (this.f5315u != null) {
                    EditText editText = this.f5293j;
                    m(editText != null ? editText.getText() : null);
                }
            } else {
                oVar.g(this.f5315u, 2);
                this.f5315u = null;
            }
            this.f5307q = z2;
        }
    }

    public void setCounterMaxLength(int i6) {
        if (this.f5309r != i6) {
            if (i6 > 0) {
                this.f5309r = i6;
            } else {
                this.f5309r = -1;
            }
            if (!this.f5307q || this.f5315u == null) {
                return;
            }
            EditText editText = this.f5293j;
            m(editText == null ? null : editText.getText());
        }
    }

    public void setCounterOverflowTextAppearance(int i6) {
        if (this.f5317v != i6) {
            this.f5317v = i6;
            n();
        }
    }

    public void setCounterOverflowTextColor(ColorStateList colorStateList) {
        if (this.F != colorStateList) {
            this.F = colorStateList;
            n();
        }
    }

    public void setCounterTextAppearance(int i6) {
        if (this.w != i6) {
            this.w = i6;
            n();
        }
    }

    public void setCounterTextColor(ColorStateList colorStateList) {
        if (this.E != colorStateList) {
            this.E = colorStateList;
            n();
        }
    }

    public void setDefaultHintTextColor(ColorStateList colorStateList) {
        this.f5300m0 = colorStateList;
        this.f5302n0 = colorStateList;
        if (this.f5293j != null) {
            s(false, false);
        }
    }

    @Override // android.view.View
    public void setEnabled(boolean z2) {
        j(this, z2);
        super.setEnabled(z2);
    }

    public void setEndIconActivated(boolean z2) {
        this.f5291i.f192m.setActivated(z2);
    }

    public void setEndIconCheckable(boolean z2) {
        this.f5291i.f192m.setCheckable(z2);
    }

    public void setEndIconContentDescription(int i6) {
        l lVar = this.f5291i;
        CharSequence text = i6 != 0 ? lVar.getResources().getText(i6) : null;
        CheckableImageButton checkableImageButton = lVar.f192m;
        if (checkableImageButton.getContentDescription() != text) {
            checkableImageButton.setContentDescription(text);
        }
    }

    public void setEndIconDrawable(int i6) {
        l lVar = this.f5291i;
        Drawable drawableE = i6 != 0 ? k9.c.E(lVar.getContext(), i6) : null;
        CheckableImageButton checkableImageButton = lVar.f192m;
        checkableImageButton.setImageDrawable(drawableE);
        if (drawableE != null) {
            ColorStateList colorStateList = lVar.f196q;
            PorterDuff.Mode mode = lVar.f197r;
            TextInputLayout textInputLayout = lVar.f186e;
            xn.s.b(textInputLayout, checkableImageButton, colorStateList, mode);
            xn.s.Y(textInputLayout, checkableImageButton, lVar.f196q);
        }
    }

    public void setEndIconMode(int i6) {
        this.f5291i.f(i6);
    }

    public void setEndIconOnClickListener(View.OnClickListener onClickListener) {
        l lVar = this.f5291i;
        View.OnLongClickListener onLongClickListener = lVar.f198s;
        CheckableImageButton checkableImageButton = lVar.f192m;
        checkableImageButton.setOnClickListener(onClickListener);
        xn.s.d0(checkableImageButton, onLongClickListener);
    }

    public void setEndIconOnLongClickListener(View.OnLongClickListener onLongClickListener) {
        l lVar = this.f5291i;
        lVar.f198s = onLongClickListener;
        CheckableImageButton checkableImageButton = lVar.f192m;
        checkableImageButton.setOnLongClickListener(onLongClickListener);
        xn.s.d0(checkableImageButton, onLongClickListener);
    }

    public void setEndIconTintList(ColorStateList colorStateList) {
        l lVar = this.f5291i;
        if (lVar.f196q != colorStateList) {
            lVar.f196q = colorStateList;
            xn.s.b(lVar.f186e, lVar.f192m, colorStateList, lVar.f197r);
        }
    }

    public void setEndIconTintMode(PorterDuff.Mode mode) {
        l lVar = this.f5291i;
        if (lVar.f197r != mode) {
            lVar.f197r = mode;
            xn.s.b(lVar.f186e, lVar.f192m, lVar.f196q, mode);
        }
    }

    public void setEndIconVisible(boolean z2) {
        this.f5291i.g(z2);
    }

    public void setError(CharSequence charSequence) {
        o oVar = this.f5305p;
        if (!oVar.f224k) {
            if (TextUtils.isEmpty(charSequence)) {
                return;
            } else {
                setErrorEnabled(true);
            }
        }
        if (TextUtils.isEmpty(charSequence)) {
            oVar.f();
            return;
        }
        oVar.c();
        oVar.f223j = charSequence;
        oVar.f225l.setText(charSequence);
        int i6 = oVar.f221h;
        if (i6 != 1) {
            oVar.f222i = 1;
        }
        oVar.i(i6, oVar.f222i, oVar.h(oVar.f225l, charSequence));
    }

    public void setErrorContentDescription(CharSequence charSequence) {
        o oVar = this.f5305p;
        oVar.f226m = charSequence;
        AppCompatTextView appCompatTextView = oVar.f225l;
        if (appCompatTextView != null) {
            appCompatTextView.setContentDescription(charSequence);
        }
    }

    public void setErrorEnabled(boolean z2) {
        o oVar = this.f5305p;
        if (oVar.f224k == z2) {
            return;
        }
        oVar.c();
        TextInputLayout textInputLayout = oVar.f215b;
        if (z2) {
            AppCompatTextView appCompatTextView = new AppCompatTextView(oVar.f214a, null);
            oVar.f225l = appCompatTextView;
            appCompatTextView.setId(com.sec.android.app.launcher.R.id.textinput_error);
            oVar.f225l.setTextAlignment(5);
            Typeface typeface = oVar.f234u;
            if (typeface != null) {
                oVar.f225l.setTypeface(typeface);
            }
            int i6 = oVar.f227n;
            oVar.f227n = i6;
            AppCompatTextView appCompatTextView2 = oVar.f225l;
            if (appCompatTextView2 != null) {
                textInputLayout.k(appCompatTextView2, i6);
            }
            ColorStateList colorStateList = oVar.f228o;
            oVar.f228o = colorStateList;
            AppCompatTextView appCompatTextView3 = oVar.f225l;
            if (appCompatTextView3 != null && colorStateList != null) {
                appCompatTextView3.setTextColor(colorStateList);
            }
            CharSequence charSequence = oVar.f226m;
            oVar.f226m = charSequence;
            AppCompatTextView appCompatTextView4 = oVar.f225l;
            if (appCompatTextView4 != null) {
                appCompatTextView4.setContentDescription(charSequence);
            }
            oVar.f225l.setVisibility(4);
            AppCompatTextView appCompatTextView5 = oVar.f225l;
            WeakHashMap weakHashMap = y0.f25901a;
            n0.f(appCompatTextView5, 1);
            oVar.a(oVar.f225l, 0);
        } else {
            oVar.f();
            oVar.g(oVar.f225l, 0);
            oVar.f225l = null;
            textInputLayout.p();
            textInputLayout.v();
        }
        oVar.f224k = z2;
    }

    public void setErrorIconDrawable(int i6) {
        l lVar = this.f5291i;
        lVar.h(i6 != 0 ? k9.c.E(lVar.getContext(), i6) : null);
        xn.s.Y(lVar.f186e, lVar.f188i, lVar.f189j);
    }

    public void setErrorIconOnClickListener(View.OnClickListener onClickListener) {
        l lVar = this.f5291i;
        CheckableImageButton checkableImageButton = lVar.f188i;
        View.OnLongClickListener onLongClickListener = lVar.f191l;
        checkableImageButton.setOnClickListener(onClickListener);
        xn.s.d0(checkableImageButton, onLongClickListener);
    }

    public void setErrorIconOnLongClickListener(View.OnLongClickListener onLongClickListener) {
        l lVar = this.f5291i;
        lVar.f191l = onLongClickListener;
        CheckableImageButton checkableImageButton = lVar.f188i;
        checkableImageButton.setOnLongClickListener(onLongClickListener);
        xn.s.d0(checkableImageButton, onLongClickListener);
    }

    public void setErrorIconTintList(ColorStateList colorStateList) {
        l lVar = this.f5291i;
        if (lVar.f189j != colorStateList) {
            lVar.f189j = colorStateList;
            xn.s.b(lVar.f186e, lVar.f188i, colorStateList, lVar.f190k);
        }
    }

    public void setErrorIconTintMode(PorterDuff.Mode mode) {
        l lVar = this.f5291i;
        if (lVar.f190k != mode) {
            lVar.f190k = mode;
            xn.s.b(lVar.f186e, lVar.f188i, lVar.f189j, mode);
        }
    }

    public void setErrorTextAppearance(int i6) {
        o oVar = this.f5305p;
        oVar.f227n = i6;
        AppCompatTextView appCompatTextView = oVar.f225l;
        if (appCompatTextView != null) {
            oVar.f215b.k(appCompatTextView, i6);
        }
    }

    public void setErrorTextColor(ColorStateList colorStateList) {
        o oVar = this.f5305p;
        oVar.f228o = colorStateList;
        AppCompatTextView appCompatTextView = oVar.f225l;
        if (appCompatTextView == null || colorStateList == null) {
            return;
        }
        appCompatTextView.setTextColor(colorStateList);
    }

    public void setExpandedHintEnabled(boolean z2) {
        if (this.f5325z0 != z2) {
            this.f5325z0 = z2;
            s(false, false);
        }
    }

    public void setHelperText(CharSequence charSequence) {
        boolean zIsEmpty = TextUtils.isEmpty(charSequence);
        o oVar = this.f5305p;
        if (zIsEmpty) {
            if (oVar.f230q) {
                setHelperTextEnabled(false);
                return;
            }
            return;
        }
        if (!oVar.f230q) {
            setHelperTextEnabled(true);
        }
        oVar.c();
        oVar.f229p = charSequence;
        oVar.f231r.setText(charSequence);
        int i6 = oVar.f221h;
        if (i6 != 2) {
            oVar.f222i = 2;
        }
        oVar.i(i6, oVar.f222i, oVar.h(oVar.f231r, charSequence));
    }

    public void setHelperTextColor(ColorStateList colorStateList) {
        o oVar = this.f5305p;
        oVar.f233t = colorStateList;
        AppCompatTextView appCompatTextView = oVar.f231r;
        if (appCompatTextView == null || colorStateList == null) {
            return;
        }
        appCompatTextView.setTextColor(colorStateList);
    }

    public void setHelperTextEnabled(boolean z2) {
        o oVar = this.f5305p;
        if (oVar.f230q == z2) {
            return;
        }
        oVar.c();
        int i6 = 1;
        if (z2) {
            AppCompatTextView appCompatTextView = new AppCompatTextView(oVar.f214a, null);
            oVar.f231r = appCompatTextView;
            appCompatTextView.setId(com.sec.android.app.launcher.R.id.textinput_helper_text);
            oVar.f231r.setTextAlignment(5);
            Typeface typeface = oVar.f234u;
            if (typeface != null) {
                oVar.f231r.setTypeface(typeface);
            }
            oVar.f231r.setVisibility(4);
            AppCompatTextView appCompatTextView2 = oVar.f231r;
            WeakHashMap weakHashMap = y0.f25901a;
            n0.f(appCompatTextView2, 1);
            int i10 = oVar.f232s;
            oVar.f232s = i10;
            AppCompatTextView appCompatTextView3 = oVar.f231r;
            if (appCompatTextView3 != null) {
                appCompatTextView3.setTextAppearance(i10);
            }
            ColorStateList colorStateList = oVar.f233t;
            oVar.f233t = colorStateList;
            AppCompatTextView appCompatTextView4 = oVar.f231r;
            if (appCompatTextView4 != null && colorStateList != null) {
                appCompatTextView4.setTextColor(colorStateList);
            }
            oVar.a(oVar.f231r, 1);
            oVar.f231r.setAccessibilityDelegate(new x0(i6, oVar));
        } else {
            oVar.c();
            int i11 = oVar.f221h;
            if (i11 == 2) {
                oVar.f222i = 0;
            }
            oVar.i(i11, oVar.f222i, oVar.h(oVar.f231r, ""));
            oVar.g(oVar.f231r, 1);
            oVar.f231r = null;
            TextInputLayout textInputLayout = oVar.f215b;
            textInputLayout.p();
            textInputLayout.v();
        }
        oVar.f230q = z2;
    }

    public void setHelperTextTextAppearance(int i6) {
        o oVar = this.f5305p;
        oVar.f232s = i6;
        AppCompatTextView appCompatTextView = oVar.f231r;
        if (appCompatTextView != null) {
            appCompatTextView.setTextAppearance(i6);
        }
    }

    public void setHint(CharSequence charSequence) {
        if (this.G) {
            setHintInternal(charSequence);
            sendAccessibilityEvent(ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION);
        }
    }

    public void setHintAnimationEnabled(boolean z2) {
        this.A0 = z2;
    }

    public void setHintEnabled(boolean z2) {
        if (z2 != this.G) {
            this.G = z2;
            if (z2) {
                CharSequence hint = this.f5293j.getHint();
                if (!TextUtils.isEmpty(hint)) {
                    if (TextUtils.isEmpty(this.H)) {
                        setHint(hint);
                    }
                    this.f5293j.setHint((CharSequence) null);
                }
                this.I = true;
            } else {
                this.I = false;
                if (!TextUtils.isEmpty(this.H) && TextUtils.isEmpty(this.f5293j.getHint())) {
                    this.f5293j.setHint(this.H);
                }
                setHintInternal(null);
            }
            if (this.f5293j != null) {
                r();
            }
        }
    }

    public void setHintTextAppearance(int i6) {
        d dVar = this.f5323y0;
        dVar.j(i6);
        this.f5302n0 = dVar.f21268m;
        if (this.f5293j != null) {
            s(false, false);
            r();
        }
    }

    public void setHintTextColor(ColorStateList colorStateList) {
        if (this.f5302n0 != colorStateList) {
            if (this.f5300m0 == null) {
                this.f5323y0.k(colorStateList);
            }
            this.f5302n0 = colorStateList;
            if (this.f5293j != null) {
                s(false, false);
            }
        }
    }

    public void setLengthCounter(v vVar) {
        this.f5313t = vVar;
    }

    public void setMaxEms(int i6) {
        this.f5299m = i6;
        EditText editText = this.f5293j;
        if (editText == null || i6 == -1) {
            return;
        }
        editText.setMaxEms(i6);
    }

    public void setMaxWidth(int i6) {
        this.f5303o = i6;
        EditText editText = this.f5293j;
        if (editText == null || i6 == -1) {
            return;
        }
        editText.setMaxWidth(i6);
    }

    public void setMaxWidthResource(int i6) {
        setMaxWidth(getContext().getResources().getDimensionPixelSize(i6));
    }

    public void setMinEms(int i6) {
        this.f5297l = i6;
        EditText editText = this.f5293j;
        if (editText == null || i6 == -1) {
            return;
        }
        editText.setMinEms(i6);
    }

    public void setMinWidth(int i6) {
        this.f5301n = i6;
        EditText editText = this.f5293j;
        if (editText == null || i6 == -1) {
            return;
        }
        editText.setMinWidth(i6);
    }

    public void setMinWidthResource(int i6) {
        setMinWidth(getContext().getResources().getDimensionPixelSize(i6));
    }

    @Deprecated
    public void setPasswordVisibilityToggleContentDescription(int i6) {
        l lVar = this.f5291i;
        lVar.f192m.setContentDescription(i6 != 0 ? lVar.getResources().getText(i6) : null);
    }

    @Deprecated
    public void setPasswordVisibilityToggleDrawable(int i6) {
        l lVar = this.f5291i;
        lVar.f192m.setImageDrawable(i6 != 0 ? k9.c.E(lVar.getContext(), i6) : null);
    }

    @Deprecated
    public void setPasswordVisibilityToggleEnabled(boolean z2) {
        l lVar = this.f5291i;
        if (z2 && lVar.f194o != 1) {
            lVar.f(1);
        } else if (z2) {
            lVar.getClass();
        } else {
            lVar.f(0);
        }
    }

    @Deprecated
    public void setPasswordVisibilityToggleTintList(ColorStateList colorStateList) {
        l lVar = this.f5291i;
        lVar.f196q = colorStateList;
        xn.s.b(lVar.f186e, lVar.f192m, colorStateList, lVar.f197r);
    }

    @Deprecated
    public void setPasswordVisibilityToggleTintMode(PorterDuff.Mode mode) {
        l lVar = this.f5291i;
        lVar.f197r = mode;
        xn.s.b(lVar.f186e, lVar.f192m, lVar.f196q, mode);
    }

    public void setPlaceholderText(CharSequence charSequence) {
        if (this.f5324z == null) {
            AppCompatTextView appCompatTextView = new AppCompatTextView(getContext(), null);
            this.f5324z = appCompatTextView;
            appCompatTextView.setId(com.sec.android.app.launcher.R.id.textinput_placeholder);
            AppCompatTextView appCompatTextView2 = this.f5324z;
            WeakHashMap weakHashMap = y0.f25901a;
            k0.s(appCompatTextView2, 2);
            i iVar = new i();
            iVar.f21160i = 87L;
            LinearInterpolator linearInterpolator = e6.a.f9219a;
            iVar.f21161j = linearInterpolator;
            this.C = iVar;
            iVar.f21159h = 67L;
            i iVar2 = new i();
            iVar2.f21160i = 87L;
            iVar2.f21161j = linearInterpolator;
            this.D = iVar2;
            setPlaceholderTextAppearance(this.B);
            setPlaceholderTextColor(this.A);
        }
        if (TextUtils.isEmpty(charSequence)) {
            setPlaceholderTextEnabled(false);
        } else {
            if (!this.f5322y) {
                setPlaceholderTextEnabled(true);
            }
            this.f5320x = charSequence;
        }
        EditText editText = this.f5293j;
        t(editText != null ? editText.getText() : null);
    }

    public void setPlaceholderTextAppearance(int i6) {
        this.B = i6;
        AppCompatTextView appCompatTextView = this.f5324z;
        if (appCompatTextView != null) {
            appCompatTextView.setTextAppearance(i6);
        }
    }

    public void setPlaceholderTextColor(ColorStateList colorStateList) {
        if (this.A != colorStateList) {
            this.A = colorStateList;
            AppCompatTextView appCompatTextView = this.f5324z;
            if (appCompatTextView == null || colorStateList == null) {
                return;
            }
            appCompatTextView.setTextColor(colorStateList);
        }
    }

    public void setPrefixText(CharSequence charSequence) {
        s sVar = this.f5289h;
        sVar.getClass();
        sVar.f250i = TextUtils.isEmpty(charSequence) ? null : charSequence;
        sVar.f249h.setText(charSequence);
        sVar.d();
    }

    public void setPrefixTextAppearance(int i6) {
        this.f5289h.f249h.setTextAppearance(i6);
    }

    public void setPrefixTextColor(ColorStateList colorStateList) {
        this.f5289h.f249h.setTextColor(colorStateList);
    }

    public void setStartIconCheckable(boolean z2) {
        this.f5289h.f251j.setCheckable(z2);
    }

    public void setStartIconContentDescription(CharSequence charSequence) {
        CheckableImageButton checkableImageButton = this.f5289h.f251j;
        if (checkableImageButton.getContentDescription() != charSequence) {
            checkableImageButton.setContentDescription(charSequence);
        }
    }

    public void setStartIconDrawable(int i6) {
        setStartIconDrawable(i6 != 0 ? k9.c.E(getContext(), i6) : null);
    }

    public void setStartIconOnClickListener(View.OnClickListener onClickListener) {
        s sVar = this.f5289h;
        View.OnLongClickListener onLongClickListener = sVar.f254m;
        CheckableImageButton checkableImageButton = sVar.f251j;
        checkableImageButton.setOnClickListener(onClickListener);
        xn.s.d0(checkableImageButton, onLongClickListener);
    }

    public void setStartIconOnLongClickListener(View.OnLongClickListener onLongClickListener) {
        s sVar = this.f5289h;
        sVar.f254m = onLongClickListener;
        CheckableImageButton checkableImageButton = sVar.f251j;
        checkableImageButton.setOnLongClickListener(onLongClickListener);
        xn.s.d0(checkableImageButton, onLongClickListener);
    }

    public void setStartIconTintList(ColorStateList colorStateList) {
        s sVar = this.f5289h;
        if (sVar.f252k != colorStateList) {
            sVar.f252k = colorStateList;
            xn.s.b(sVar.f248e, sVar.f251j, colorStateList, sVar.f253l);
        }
    }

    public void setStartIconTintMode(PorterDuff.Mode mode) {
        s sVar = this.f5289h;
        if (sVar.f253l != mode) {
            sVar.f253l = mode;
            xn.s.b(sVar.f248e, sVar.f251j, sVar.f252k, mode);
        }
    }

    public void setStartIconVisible(boolean z2) {
        this.f5289h.b(z2);
    }

    public void setSuffixText(CharSequence charSequence) {
        l lVar = this.f5291i;
        lVar.getClass();
        lVar.f199t = TextUtils.isEmpty(charSequence) ? null : charSequence;
        lVar.f200u.setText(charSequence);
        lVar.m();
    }

    public void setSuffixTextAppearance(int i6) {
        this.f5291i.f200u.setTextAppearance(i6);
    }

    public void setSuffixTextColor(ColorStateList colorStateList) {
        this.f5291i.f200u.setTextColor(colorStateList);
    }

    public void setTextInputAccessibilityDelegate(u uVar) {
        EditText editText = this.f5293j;
        if (editText != null) {
            y0.j(editText, uVar);
        }
    }

    public void setTypeface(Typeface typeface) {
        if (typeface != this.f0) {
            this.f0 = typeface;
            d dVar = this.f5323y0;
            boolean zM = dVar.m(typeface);
            boolean zO = dVar.o(typeface);
            if (zM || zO) {
                dVar.i(false);
            }
            o oVar = this.f5305p;
            if (typeface != oVar.f234u) {
                oVar.f234u = typeface;
                AppCompatTextView appCompatTextView = oVar.f225l;
                if (appCompatTextView != null) {
                    appCompatTextView.setTypeface(typeface);
                }
                AppCompatTextView appCompatTextView2 = oVar.f231r;
                if (appCompatTextView2 != null) {
                    appCompatTextView2.setTypeface(typeface);
                }
            }
            AppCompatTextView appCompatTextView3 = this.f5315u;
            if (appCompatTextView3 != null) {
                appCompatTextView3.setTypeface(typeface);
            }
        }
    }

    public final void t(Editable editable) {
        ((b) this.f5313t).getClass();
        int length = editable != null ? editable.length() : 0;
        FrameLayout frameLayout = this.f5286e;
        if (length != 0 || this.f5321x0) {
            AppCompatTextView appCompatTextView = this.f5324z;
            if (appCompatTextView == null || !this.f5322y) {
                return;
            }
            appCompatTextView.setText((CharSequence) null);
            r3.u.a(frameLayout, this.D);
            this.f5324z.setVisibility(4);
            return;
        }
        if (this.f5324z == null || !this.f5322y || TextUtils.isEmpty(this.f5320x)) {
            return;
        }
        this.f5324z.setText(this.f5320x);
        r3.u.a(frameLayout, this.C);
        this.f5324z.setVisibility(0);
        this.f5324z.bringToFront();
        announceForAccessibility(this.f5320x);
    }

    public final void u(boolean z2, boolean z3) {
        int defaultColor = this.f5310r0.getDefaultColor();
        int colorForState = this.f5310r0.getColorForState(new int[]{R.attr.state_hovered, R.attr.state_enabled}, defaultColor);
        int colorForState2 = this.f5310r0.getColorForState(new int[]{R.attr.state_activated, R.attr.state_enabled}, defaultColor);
        if (z2) {
            this.f5282a0 = colorForState2;
        } else if (z3) {
            this.f5282a0 = colorForState;
        } else {
            this.f5282a0 = defaultColor;
        }
    }

    public final void v() {
        AppCompatTextView appCompatTextView;
        EditText editText;
        EditText editText2;
        if (this.J == null || this.S == 0) {
            return;
        }
        boolean z2 = false;
        boolean z3 = isFocused() || ((editText2 = this.f5293j) != null && editText2.hasFocus());
        if (isHovered() || ((editText = this.f5293j) != null && editText.isHovered())) {
            z2 = true;
        }
        if (!isEnabled()) {
            this.f5282a0 = this.f5319w0;
        } else if (l()) {
            if (this.f5310r0 != null) {
                u(z3, z2);
            } else {
                this.f5282a0 = getErrorCurrentTextColors();
            }
        } else if (!this.f5311s || (appCompatTextView = this.f5315u) == null) {
            if (z3) {
                this.f5282a0 = this.f5308q0;
            } else if (z2) {
                this.f5282a0 = this.f5306p0;
            } else {
                this.f5282a0 = this.f5304o0;
            }
        } else if (this.f5310r0 != null) {
            u(z3, z2);
        } else {
            this.f5282a0 = appCompatTextView.getCurrentTextColor();
        }
        l lVar = this.f5291i;
        lVar.k();
        CheckableImageButton checkableImageButton = lVar.f188i;
        ColorStateList colorStateList = lVar.f189j;
        TextInputLayout textInputLayout = lVar.f186e;
        xn.s.Y(textInputLayout, checkableImageButton, colorStateList);
        ColorStateList colorStateList2 = lVar.f196q;
        CheckableImageButton checkableImageButton2 = lVar.f192m;
        xn.s.Y(textInputLayout, checkableImageButton2, colorStateList2);
        if (lVar.b() instanceof a7.i) {
            if (!textInputLayout.l() || checkableImageButton2.getDrawable() == null) {
                xn.s.b(textInputLayout, checkableImageButton2, lVar.f196q, lVar.f197r);
            } else {
                Drawable drawableMutate = checkableImageButton2.getDrawable().mutate();
                s0.b.g(drawableMutate, textInputLayout.getErrorCurrentTextColors());
                checkableImageButton2.setImageDrawable(drawableMutate);
            }
        }
        s sVar = this.f5289h;
        xn.s.Y(sVar.f248e, sVar.f251j, sVar.f252k);
        if (this.S == 2) {
            int i6 = this.U;
            if (z3 && isEnabled()) {
                this.U = this.W;
            } else {
                this.U = this.V;
            }
            if (this.U != i6 && d() && !this.f5321x0) {
                if (d()) {
                    ((f) this.J).o(0.0f, 0.0f, 0.0f, 0.0f);
                }
                i();
            }
        }
        if (this.S == 1) {
            if (!isEnabled()) {
                this.f5283b0 = this.f5314t0;
            } else if (z2 && !z3) {
                this.f5283b0 = this.f5318v0;
            } else if (z3) {
                this.f5283b0 = this.f5316u0;
            } else {
                this.f5283b0 = this.f5312s0;
            }
        }
        b();
    }

    public void setStartIconDrawable(Drawable drawable) {
        this.f5289h.a(drawable);
    }

    public void setHint(int i6) {
        setHint(i6 != 0 ? getResources().getText(i6) : null);
    }

    public void setStartIconContentDescription(int i6) {
        setStartIconContentDescription(i6 != 0 ? getResources().getText(i6) : null);
    }

    @Deprecated
    public void setPasswordVisibilityToggleContentDescription(CharSequence charSequence) {
        this.f5291i.f192m.setContentDescription(charSequence);
    }

    @Deprecated
    public void setPasswordVisibilityToggleDrawable(Drawable drawable) {
        this.f5291i.f192m.setImageDrawable(drawable);
    }

    public void setErrorIconDrawable(Drawable drawable) {
        this.f5291i.h(drawable);
    }

    public void setEndIconContentDescription(CharSequence charSequence) {
        CheckableImageButton checkableImageButton = this.f5291i.f192m;
        if (checkableImageButton.getContentDescription() != charSequence) {
            checkableImageButton.setContentDescription(charSequence);
        }
    }

    public void setEndIconDrawable(Drawable drawable) {
        l lVar = this.f5291i;
        CheckableImageButton checkableImageButton = lVar.f192m;
        checkableImageButton.setImageDrawable(drawable);
        if (drawable != null) {
            ColorStateList colorStateList = lVar.f196q;
            PorterDuff.Mode mode = lVar.f197r;
            TextInputLayout textInputLayout = lVar.f186e;
            xn.s.b(textInputLayout, checkableImageButton, colorStateList, mode);
            xn.s.Y(textInputLayout, checkableImageButton, lVar.f196q);
        }
    }
}
