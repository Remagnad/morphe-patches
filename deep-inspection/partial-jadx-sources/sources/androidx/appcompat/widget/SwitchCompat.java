package androidx.appcompat.widget;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.Region;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.provider.Settings;
import android.text.InputFilter;
import android.text.Layout;
import android.text.StaticLayout;
import android.text.TextPaint;
import android.text.TextUtils;
import android.text.method.TransformationMethod;
import android.util.AttributeSet;
import android.view.ActionMode;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.animation.PathInterpolator;
import android.widget.CompoundButton;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public class SwitchCompat extends CompoundButton {

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public static final int[] f890e0;
    public final int A;
    public float B;
    public float C;
    public final VelocityTracker D;
    public float E;
    public int F;
    public int G;
    public int H;
    public int I;
    public int J;
    public int K;
    public int L;
    public final TextPaint M;
    public ColorStateList N;
    public StaticLayout O;
    public StaticLayout P;
    public h.a Q;
    public g4 R;
    public y S;
    public f4 T;
    public final Rect U;
    public Drawable V;
    public Drawable W;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public String f891a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public String f892b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public final PathInterpolator f893c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public int f894d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public Drawable f895e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ColorStateList f896h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public PorterDuff.Mode f897i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f898j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f899k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Drawable f900l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public ColorStateList f901m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public PorterDuff.Mode f902n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f903o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f904p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f905q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f906r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f907s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f908t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public CharSequence f909u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public CharSequence f910v;
    public CharSequence w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public CharSequence f911x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f912y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f913z;

    static {
        new d4(Float.class, "thumbPos", 0);
        f890e0 = new int[]{R.attr.state_checked};
    }

    public SwitchCompat(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, com.sec.android.app.launcher.R.attr.switchStyle);
        this.f896h = null;
        this.f897i = null;
        this.f898j = false;
        this.f899k = false;
        this.f901m = null;
        this.f902n = null;
        this.f903o = false;
        this.f904p = false;
        this.D = VelocityTracker.obtain();
        this.U = new Rect();
        this.f894d0 = 0;
        h4.a(getContext(), this);
        TextPaint textPaint = new TextPaint(1);
        this.M = textPaint;
        textPaint.density = getResources().getDisplayMetrics().density;
        int i6 = Settings.System.getString(context.getContentResolver(), "current_sec_active_themepackage") != null ? com.sec.android.app.launcher.R.attr.themeSwitchStyle : com.sec.android.app.launcher.R.attr.switchStyle;
        int[] iArr = d.a.f8228y;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, iArr, i6, 0);
        x2 x2Var = new x2(context, typedArrayObtainStyledAttributes);
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y0.v0.c(this, context, iArr, attributeSet, typedArrayObtainStyledAttributes, i6, 0);
        Drawable drawableE = x2Var.e(2);
        this.f895e = drawableE;
        if (drawableE != null) {
            drawableE.setCallback(this);
        }
        Drawable drawableE2 = x2Var.e(12);
        this.f900l = drawableE2;
        if (drawableE2 != null) {
            drawableE2.setCallback(this);
            Drawable.ConstantState constantState = this.f900l.getConstantState();
            if (constantState != null) {
                this.V = constantState.newDrawable();
                this.W = constantState.newDrawable();
            } else {
                Drawable drawable = this.f900l;
                this.V = drawable;
                this.W = drawable;
            }
            this.V.setState(new int[]{R.attr.state_enabled, R.attr.state_checked});
            this.W.setState(new int[]{R.attr.state_enabled, -16842912});
        }
        setTextOnInternal(x2Var.k(0));
        setTextOffInternal(x2Var.k(1));
        this.f912y = x2Var.a(3, true);
        this.f905q = x2Var.d(9, 0);
        this.f906r = x2Var.d(5, 0);
        this.f907s = x2Var.d(7, 0);
        this.f908t = x2Var.a(4, false);
        ColorStateList colorStateListB = x2Var.b(10);
        if (colorStateListB != null) {
            this.f896h = colorStateListB;
            this.f898j = true;
        }
        PorterDuff.Mode modeB = h1.b(x2Var.h(11, -1), null);
        if (this.f897i != modeB) {
            this.f897i = modeB;
            this.f899k = true;
        }
        if (this.f898j || this.f899k) {
            a();
        }
        ColorStateList colorStateListB2 = x2Var.b(13);
        if (colorStateListB2 != null) {
            this.f901m = colorStateListB2;
            this.f903o = true;
        }
        PorterDuff.Mode modeB2 = h1.b(x2Var.h(14, -1), null);
        if (this.f902n != modeB2) {
            this.f902n = modeB2;
            this.f904p = true;
        }
        if (this.f903o || this.f904p) {
            b();
        }
        int i10 = x2Var.i(8, 0);
        if (i10 != 0) {
            h(context, i10);
        }
        new v0(this).f(attributeSet, com.sec.android.app.launcher.R.attr.switchStyle);
        x2Var.n();
        ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
        this.A = viewConfiguration.getScaledTouchSlop();
        viewConfiguration.getScaledMinimumFlingVelocity();
        getEmojiTextViewHelper().b(attributeSet, com.sec.android.app.launcher.R.attr.switchStyle);
        this.F = getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_switch_width);
        this.f891a0 = getResources().getString(com.sec.android.app.launcher.R.string.sesl_switch_on);
        this.f892b0 = getResources().getString(com.sec.android.app.launcher.R.string.sesl_switch_off);
        this.f893c0 = new PathInterpolator(0.22f, 0.25f, 0.0f, 1.0f);
        refreshDrawableState();
        setChecked(isChecked());
    }

    private y getEmojiTextViewHelper() {
        if (this.S == null) {
            this.S = new y(this);
        }
        return this.S;
    }

    private boolean getTargetCheckedState() {
        return this.E > 0.5f;
    }

    private int getThumbOffset() {
        return (int) (((y4.a(this) ? 1.0f - this.E : this.E) * getThumbScrollRange()) + 0.5f);
    }

    private int getThumbScrollRange() {
        Drawable drawable = this.f900l;
        if (drawable == null) {
            return 0;
        }
        Rect rect = this.U;
        drawable.getPadding(rect);
        Drawable drawable2 = this.f895e;
        Rect rectA = drawable2 != null ? h1.a(drawable2) : h1.f1054a;
        return (((((this.F + this.f894d0) - this.H) - rect.left) - rect.right) - rectA.left) - rectA.right;
    }

    private void setTextOffInternal(CharSequence charSequence) {
        this.w = charSequence;
        y emojiTextViewHelper = getEmojiTextViewHelper();
        TransformationMethod transformationMethodO = ((w6.e) emojiTextViewHelper.f1360b.f10108h).o(this.Q);
        if (transformationMethodO != null) {
            charSequence = transformationMethodO.getTransformation(charSequence, this);
        }
        this.f911x = charSequence;
        this.P = null;
        if (this.f912y) {
            i();
        }
    }

    private void setTextOnInternal(CharSequence charSequence) {
        this.f909u = charSequence;
        y emojiTextViewHelper = getEmojiTextViewHelper();
        TransformationMethod transformationMethodO = ((w6.e) emojiTextViewHelper.f1360b.f10108h).o(this.Q);
        if (transformationMethodO != null) {
            charSequence = transformationMethodO.getTransformation(charSequence, this);
        }
        this.f910v = charSequence;
        this.O = null;
        if (this.f912y) {
            i();
        }
    }

    public final void a() {
        Drawable drawable = this.f895e;
        if (drawable != null) {
            if (this.f898j || this.f899k) {
                Drawable drawableMutate = drawable.mutate();
                this.f895e = drawableMutate;
                if (this.f898j) {
                    s0.b.h(drawableMutate, this.f896h);
                }
                if (this.f899k) {
                    s0.b.i(this.f895e, this.f897i);
                }
                if (this.f895e.isStateful()) {
                    this.f895e.setState(getDrawableState());
                }
            }
        }
    }

    public final void b() {
        Drawable drawable = this.f900l;
        if (drawable != null) {
            if (this.f903o || this.f904p) {
                Drawable drawableMutate = drawable.mutate();
                this.f900l = drawableMutate;
                if (this.f903o) {
                    s0.b.h(drawableMutate, this.f901m);
                }
                if (this.f904p) {
                    s0.b.i(this.f900l, this.f902n);
                }
                if (this.f900l.isStateful()) {
                    this.f900l.setState(getDrawableState());
                }
            }
        }
    }

    public final boolean c(boolean z2) {
        return z2 != isChecked() && hasWindowFocus() && zn.a.N(null, this) && !isTemporarilyDetached();
    }

    public final StaticLayout d(CharSequence charSequence) {
        TextPaint textPaint = this.M;
        return new StaticLayout(charSequence, textPaint, charSequence != null ? (int) Math.ceil(Layout.getDesiredWidth(charSequence, textPaint)) : 0, Layout.Alignment.ALIGN_NORMAL, 1.0f, 0.0f, true);
    }

    @Override // android.view.View
    public final void draw(Canvas canvas) {
        int i6;
        int i10;
        int i11 = this.I;
        int i12 = this.J;
        int i13 = this.K;
        int i14 = this.L;
        int thumbOffset = getThumbOffset() + i11;
        Drawable drawable = this.f895e;
        Rect rectA = drawable != null ? h1.a(drawable) : h1.f1054a;
        Drawable drawable2 = this.f900l;
        Rect rect = this.U;
        if (drawable2 != null) {
            drawable2.getPadding(rect);
            int i15 = rect.left;
            thumbOffset += i15;
            int i16 = this.f894d0;
            int i17 = (i16 / 2) + i11;
            int i18 = i13 - (i16 / 2);
            if (rectA != null) {
                int i19 = rectA.left;
                if (i19 > i15) {
                    i17 += i19 - i15;
                }
                int i20 = rectA.top;
                int i21 = rect.top;
                i6 = i20 > i21 ? (i20 - i21) + i12 : i12;
                int i22 = rectA.right;
                int i23 = rect.right;
                if (i22 > i23) {
                    i18 -= i22 - i23;
                }
                int i24 = rectA.bottom;
                int i25 = rect.bottom;
                if (i24 > i25) {
                    i10 = i14 - (i24 - i25);
                }
                this.f900l.setBounds(i17, i6, i18, i10);
            } else {
                i6 = i12;
            }
            i10 = i14;
            this.f900l.setBounds(i17, i6, i18, i10);
        }
        Drawable drawable3 = this.f895e;
        if (drawable3 != null) {
            drawable3.getPadding(rect);
            int i26 = thumbOffset - rect.left;
            int i27 = thumbOffset + this.H + rect.right;
            this.f895e.setBounds(i26, i12, i27, i14);
            Drawable background = getBackground();
            if (background != null) {
                s0.b.f(background, i26, i12, i27, i14);
            }
        }
        super.draw(canvas);
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final void drawableHotspotChanged(float f10, float f11) {
        super.drawableHotspotChanged(f10, f11);
        Drawable drawable = this.f895e;
        if (drawable != null) {
            s0.b.e(drawable, f10, f11);
        }
        Drawable drawable2 = this.f900l;
        if (drawable2 != null) {
            s0.b.e(drawable2, f10, f11);
        }
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        int[] drawableState = getDrawableState();
        Drawable drawable = this.f895e;
        boolean state = false;
        if (drawable != null && drawable.isStateful()) {
            state = false | drawable.setState(drawableState);
        }
        Drawable drawable2 = this.f900l;
        if (drawable2 != null && drawable2.isStateful()) {
            state |= drawable2.setState(drawableState);
        }
        if (state) {
            invalidate();
        }
    }

    public final void e() {
        setTextOnInternal(this.f909u);
        setTextOffInternal(this.w);
        requestLayout();
    }

    public final void f() {
        String string = this.f892b0;
        if (string == null) {
            string = getResources().getString(com.sec.android.app.launcher.R.string.abc_capital_off);
        }
        WeakHashMap weakHashMap = y0.y0.f25901a;
        new y0.g0(com.sec.android.app.launcher.R.id.tag_state_description, 64, 30, 2).c(this, string);
    }

    public final void g() {
        String string = this.f891a0;
        if (string == null) {
            string = getResources().getString(com.sec.android.app.launcher.R.string.abc_capital_on);
        }
        WeakHashMap weakHashMap = y0.y0.f25901a;
        new y0.g0(com.sec.android.app.launcher.R.id.tag_state_description, 64, 30, 2).c(this, string);
    }

    @Override // android.widget.CompoundButton, android.widget.TextView
    public int getCompoundPaddingLeft() {
        if (!y4.a(this)) {
            return super.getCompoundPaddingLeft();
        }
        int compoundPaddingLeft = super.getCompoundPaddingLeft() + this.F + this.f894d0;
        return !TextUtils.isEmpty(getText()) ? compoundPaddingLeft + this.f907s : compoundPaddingLeft;
    }

    @Override // android.widget.CompoundButton, android.widget.TextView
    public int getCompoundPaddingRight() {
        if (y4.a(this)) {
            return super.getCompoundPaddingRight();
        }
        int compoundPaddingRight = super.getCompoundPaddingRight() + this.F + this.f894d0;
        return !TextUtils.isEmpty(getText()) ? compoundPaddingRight + this.f907s : compoundPaddingRight;
    }

    @Override // android.widget.TextView
    public ActionMode.Callback getCustomSelectionActionModeCallback() {
        return super.getCustomSelectionActionModeCallback();
    }

    public boolean getShowText() {
        return this.f912y;
    }

    public boolean getSplitTrack() {
        return this.f908t;
    }

    public int getSwitchMinWidth() {
        return this.f906r;
    }

    public int getSwitchPadding() {
        return this.f907s;
    }

    public CharSequence getTextOff() {
        return this.w;
    }

    public CharSequence getTextOn() {
        return this.f909u;
    }

    public Drawable getThumbDrawable() {
        return this.f895e;
    }

    public final float getThumbPosition() {
        return this.E;
    }

    public int getThumbTextPadding() {
        return this.f905q;
    }

    public ColorStateList getThumbTintList() {
        return this.f896h;
    }

    public PorterDuff.Mode getThumbTintMode() {
        return this.f897i;
    }

    public Drawable getTrackDrawable() {
        return this.f900l;
    }

    public ColorStateList getTrackTintList() {
        return this.f901m;
    }

    public PorterDuff.Mode getTrackTintMode() {
        return this.f902n;
    }

    public final void h(Context context, int i6) {
        ColorStateList colorStateList;
        Typeface typeface;
        int resourceId;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(i6, d.a.f8229z);
        if (!typedArrayObtainStyledAttributes.hasValue(3) || (resourceId = typedArrayObtainStyledAttributes.getResourceId(3, 0)) == 0 || (colorStateList = n0.g.c(context, resourceId)) == null) {
            colorStateList = typedArrayObtainStyledAttributes.getColorStateList(3);
        }
        if (colorStateList != null) {
            this.N = colorStateList;
        } else {
            this.N = getTextColors();
        }
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, 0);
        TextPaint textPaint = this.M;
        if (dimensionPixelSize != 0) {
            float f10 = dimensionPixelSize;
            if (f10 != textPaint.getTextSize()) {
                textPaint.setTextSize(f10);
                requestLayout();
            }
        }
        int i10 = typedArrayObtainStyledAttributes.getInt(1, -1);
        int i11 = typedArrayObtainStyledAttributes.getInt(2, -1);
        if (i10 == 1) {
            typeface = Typeface.SANS_SERIF;
        } else if (i10 != 2) {
            typeface = i10 != 3 ? null : Typeface.MONOSPACE;
        } else {
            typeface = Typeface.SERIF;
        }
        if (i11 > 0) {
            Typeface typefaceDefaultFromStyle = typeface == null ? Typeface.defaultFromStyle(i11) : Typeface.create(typeface, i11);
            setSwitchTypeface(typefaceDefaultFromStyle);
            int i12 = (~(typefaceDefaultFromStyle != null ? typefaceDefaultFromStyle.getStyle() : 0)) & i11;
            textPaint.setFakeBoldText((i12 & 1) != 0);
            textPaint.setTextSkewX((i12 & 2) != 0 ? -0.25f : 0.0f);
        } else {
            textPaint.setFakeBoldText(false);
            textPaint.setTextSkewX(0.0f);
            setSwitchTypeface(typeface);
        }
        if (typedArrayObtainStyledAttributes.getBoolean(14, false)) {
            this.Q = new h.a(getContext());
        } else {
            this.Q = null;
        }
        setTextOnInternal(this.f909u);
        setTextOffInternal(this.w);
        typedArrayObtainStyledAttributes.recycle();
    }

    public final void i() {
        if (this.T == null && ((w6.e) this.S.f1360b.f10108h).h()) {
            if (androidx.emoji2.text.j.f1969j != null) {
                androidx.emoji2.text.j jVarA = androidx.emoji2.text.j.a();
                int iB = jVarA.b();
                if (iB == 3 || iB == 0) {
                    f4 f4Var = new f4(this);
                    this.T = f4Var;
                    jVarA.g(f4Var);
                }
            }
        }
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final void jumpDrawablesToCurrentState() {
        super.jumpDrawablesToCurrentState();
        Drawable drawable = this.f895e;
        if (drawable != null) {
            drawable.jumpToCurrentState();
        }
        Drawable drawable2 = this.f900l;
        if (drawable2 != null) {
            drawable2.jumpToCurrentState();
        }
        if (this.R != null) {
            clearAnimation();
            this.R = null;
        }
        setThumbPosition(isChecked() ? 1.0f : 0.0f);
    }

    @Override // android.widget.TextView, android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        this.F = getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_switch_width);
        this.f891a0 = getResources().getString(com.sec.android.app.launcher.R.string.sesl_switch_on);
        this.f892b0 = getResources().getString(com.sec.android.app.launcher.R.string.sesl_switch_off);
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final int[] onCreateDrawableState(int i6) {
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i6 + 1);
        if (isChecked()) {
            View.mergeDrawableStates(iArrOnCreateDrawableState, f890e0);
        }
        return iArrOnCreateDrawableState;
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final void onDraw(Canvas canvas) {
        int width;
        super.onDraw(canvas);
        Drawable drawable = this.f900l;
        Rect rect = this.U;
        if (drawable != null) {
            drawable.getPadding(rect);
        } else {
            rect.setEmpty();
        }
        int i6 = this.J;
        int i10 = this.L;
        int i11 = i6 + rect.top;
        int i12 = i10 - rect.bottom;
        Drawable drawable2 = this.f895e;
        if (drawable != null) {
            if (!this.f908t || drawable2 == null) {
                Drawable drawable3 = isChecked() ? this.W : this.V;
                drawable3.setBounds(drawable.getBounds());
                int i13 = (int) (this.E * 255.0f);
                if (i13 > 255) {
                    i13 = 255;
                } else if (i13 < 0) {
                    i13 = 0;
                }
                int i14 = 255 - i13;
                if (isChecked()) {
                    drawable.setAlpha(i13);
                    drawable3.setAlpha(i14);
                } else {
                    drawable.setAlpha(i14);
                    drawable3.setAlpha(i13);
                }
                drawable.draw(canvas);
                drawable3.draw(canvas);
            } else {
                Rect rectA = h1.a(drawable2);
                drawable2.copyBounds(rect);
                rect.left += rectA.left;
                rect.right -= rectA.right;
                int iSave = canvas.save();
                canvas.clipRect(rect, Region.Op.DIFFERENCE);
                drawable.draw(canvas);
                canvas.restoreToCount(iSave);
            }
        }
        int iSave2 = canvas.save();
        if (drawable2 != null) {
            drawable2.draw(canvas);
        }
        StaticLayout staticLayout = getTargetCheckedState() ? this.O : this.P;
        if (staticLayout != null) {
            int[] drawableState = getDrawableState();
            ColorStateList colorStateList = this.N;
            TextPaint textPaint = this.M;
            if (colorStateList != null) {
                textPaint.setColor(colorStateList.getColorForState(drawableState, 0));
            }
            textPaint.drawableState = drawableState;
            if (drawable2 != null) {
                Rect bounds = drawable2.getBounds();
                width = bounds.left + bounds.right;
            } else {
                width = getWidth();
            }
            canvas.translate((width / 2) - (staticLayout.getWidth() / 2), ((i11 + i12) / 2) - (staticLayout.getHeight() / 2));
            staticLayout.draw(canvas);
        }
        canvas.restoreToCount(iSave2);
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(accessibilityEvent);
        accessibilityEvent.setClassName("android.widget.Switch");
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setClassName("android.widget.Switch");
    }

    @Override // android.widget.TextView, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        int iMax;
        int width;
        int paddingLeft;
        int height;
        int paddingTop;
        super.onLayout(z2, i6, i10, i11, i12);
        int iMax2 = 0;
        if (this.f895e != null) {
            Drawable drawable = this.f900l;
            Rect rect = this.U;
            if (drawable != null) {
                drawable.getPadding(rect);
            } else {
                rect.setEmpty();
            }
            Rect rectA = h1.a(this.f895e);
            iMax = Math.max(0, rectA.left - rect.left);
            iMax2 = Math.max(0, rectA.right - rect.right);
        } else {
            iMax = 0;
        }
        if (y4.a(this)) {
            paddingLeft = getPaddingLeft() + iMax;
            width = (((this.F + paddingLeft) + this.f894d0) - iMax) - iMax2;
        } else {
            width = (getWidth() - getPaddingRight()) - iMax2;
            paddingLeft = ((width - this.F) - this.f894d0) + iMax + iMax2;
        }
        int gravity = getGravity() & 112;
        if (gravity == 16) {
            int height2 = ((getHeight() + getPaddingTop()) - getPaddingBottom()) / 2;
            int i13 = this.G;
            int i14 = height2 - (i13 / 2);
            height = i13 + i14;
            paddingTop = i14;
        } else if (gravity != 80) {
            paddingTop = getPaddingTop();
            height = this.G + paddingTop;
        } else {
            height = getHeight() - getPaddingBottom();
            paddingTop = height - this.G;
        }
        this.I = paddingLeft;
        this.J = paddingTop;
        this.L = height;
        this.K = width;
    }

    @Override // android.widget.TextView, android.view.View
    public final void onMeasure(int i6, int i10) {
        int intrinsicWidth;
        int intrinsicHeight;
        int iMax;
        int intrinsicHeight2;
        if (this.f912y) {
            if (this.O == null) {
                this.O = d(this.f910v);
            }
            if (this.P == null) {
                this.P = d(this.f911x);
            }
        }
        Drawable drawable = this.f895e;
        Rect rect = this.U;
        if (drawable != null) {
            drawable.getPadding(rect);
            intrinsicWidth = (this.f895e.getIntrinsicWidth() - rect.left) - rect.right;
            intrinsicHeight = this.f895e.getIntrinsicHeight();
        } else {
            intrinsicWidth = 0;
            intrinsicHeight = 0;
        }
        if (this.f912y) {
            iMax = (this.f905q * 2) + Math.max(this.O.getWidth(), this.P.getWidth());
        } else {
            iMax = 0;
        }
        this.H = Math.max(iMax, intrinsicWidth);
        Drawable drawable2 = this.f900l;
        if (drawable2 != null) {
            drawable2.getPadding(rect);
            intrinsicHeight2 = this.f900l.getIntrinsicHeight();
        } else {
            rect.setEmpty();
            intrinsicHeight2 = 0;
        }
        int i11 = rect.left;
        int i12 = rect.right;
        Drawable drawable3 = this.f895e;
        if (drawable3 != null) {
            Rect rectA = h1.a(drawable3);
            Math.max(i11, rectA.left);
            Math.max(i12, rectA.right);
        }
        int iMax2 = Math.max(intrinsicHeight2, intrinsicHeight);
        this.G = iMax2;
        float f10 = this.H;
        float f11 = this.F;
        this.f894d0 = f10 / f11 > 0.5714286f ? (int) Math.ceil(f10 - (f11 * 0.5714286f)) : 0;
        super.onMeasure(i6, i10);
        if (getMeasuredHeight() < iMax2) {
            setMeasuredDimension(getMeasuredWidthAndState(), iMax2);
        }
    }

    @Override // android.view.View
    public final void onPopulateAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onPopulateAccessibilityEvent(accessibilityEvent);
        String str = isChecked() ? this.f891a0 : this.f892b0;
        if (str != null) {
            accessibilityEvent.getText().add(str);
        }
    }

    /* JADX WARN: Code duplicated, block: B:40:0x008e  */
    /* JADX WARN: Code duplicated, block: B:42:0x0092  */
    /* JADX WARN: Code duplicated, block: B:47:0x00a2  */
    /* JADX WARN: Code duplicated, block: B:50:0x00a9  */
    /* JADX WARN: Code duplicated, block: B:60:0x00d6  */
    /* JADX WARN: Code duplicated, block: B:62:0x00dc  */
    /* JADX WARN: Code duplicated, block: B:65:0x00e1  */
    /* JADX WARN: Code duplicated, block: B:69:0x00e9  */
    /* JADX WARN: Code duplicated, block: B:71:0x00ec  */
    /* JADX WARN: Code duplicated, block: B:74:0x0103  */
    @Override // android.widget.TextView, android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        boolean z2;
        boolean zIsChecked;
        boolean targetCheckedState;
        float xVelocity;
        float f10;
        VelocityTracker velocityTracker = this.D;
        velocityTracker.addMovement(motionEvent);
        int actionMasked = motionEvent.getActionMasked();
        int i6 = this.A;
        boolean z3 = false;
        if (actionMasked != 0) {
            float f11 = 1.0f;
            if (actionMasked == 1) {
                if (this.f913z == 2) {
                    this.f913z = 0;
                    if (motionEvent.getAction() == 1 || !isEnabled()) {
                        z2 = false;
                    } else {
                        z2 = true;
                    }
                    zIsChecked = isChecked();
                    if (z2) {
                        velocityTracker.computeCurrentVelocity(1000);
                        xVelocity = velocityTracker.getXVelocity();
                        if (Math.abs(xVelocity) <= 2000.0f || Math.abs(xVelocity) > 500.0f) {
                            targetCheckedState = y4.a(this) ? xVelocity > 0.0f : xVelocity < 0.0f;
                        } else {
                            float f12 = this.E;
                            if (f12 == 0.0f || f12 == 1.0f) {
                                targetCheckedState = getTargetCheckedState();
                            } else if (y4.a(this)) {
                            }
                        }
                    } else {
                        targetCheckedState = zIsChecked;
                    }
                    if (targetCheckedState != zIsChecked) {
                        playSoundEffect(0);
                    }
                    setChecked(targetCheckedState);
                    MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
                    motionEventObtain.setAction(3);
                    super.onTouchEvent(motionEventObtain);
                    motionEventObtain.recycle();
                    super.onTouchEvent(motionEvent);
                    return true;
                }
                this.f913z = 0;
                velocityTracker.clear();
            } else if (actionMasked == 2) {
                int i10 = this.f913z;
                if (i10 == 1) {
                    float x2 = motionEvent.getX();
                    float y2 = motionEvent.getY();
                    if (Math.abs(x2 - this.B) > i6 || Math.abs(y2 - this.C) > i6) {
                        this.f913z = 2;
                        getParent().requestDisallowInterceptTouchEvent(true);
                        this.B = x2;
                        this.C = y2;
                        return true;
                    }
                } else if (i10 == 2) {
                    float x10 = motionEvent.getX();
                    int thumbScrollRange = getThumbScrollRange();
                    float f13 = x10 - this.B;
                    if (thumbScrollRange != 0) {
                        f10 = f13 / thumbScrollRange;
                    } else {
                        f10 = f13 > 0.0f ? 1.0f : -1.0f;
                    }
                    if (y4.a(this)) {
                        f10 = -f10;
                    }
                    float f14 = this.E;
                    float f15 = f10 + f14;
                    if (f15 < 0.0f) {
                        f11 = 0.0f;
                    } else if (f15 <= 1.0f) {
                        f11 = f15;
                    }
                    if (f11 != f14) {
                        this.B = x10;
                        setThumbPosition(f11);
                    }
                    return true;
                }
            } else if (actionMasked == 3) {
                if (this.f913z == 2) {
                    this.f913z = 0;
                    if (motionEvent.getAction() == 1) {
                        z2 = false;
                    } else {
                        z2 = false;
                    }
                    zIsChecked = isChecked();
                    if (z2) {
                        velocityTracker.computeCurrentVelocity(1000);
                        xVelocity = velocityTracker.getXVelocity();
                        if (Math.abs(xVelocity) <= 2000.0f) {
                            if (y4.a(this)) {
                            }
                        } else if (y4.a(this)) {
                        }
                    } else {
                        targetCheckedState = zIsChecked;
                    }
                    if (targetCheckedState != zIsChecked) {
                        playSoundEffect(0);
                    }
                    setChecked(targetCheckedState);
                    MotionEvent motionEventObtain2 = MotionEvent.obtain(motionEvent);
                    motionEventObtain2.setAction(3);
                    super.onTouchEvent(motionEventObtain2);
                    motionEventObtain2.recycle();
                    super.onTouchEvent(motionEvent);
                    return true;
                }
                this.f913z = 0;
                velocityTracker.clear();
            }
        } else {
            float x11 = motionEvent.getX();
            float y10 = motionEvent.getY();
            if (isEnabled()) {
                if (this.f895e != null) {
                    int thumbOffset = getThumbOffset();
                    Drawable drawable = this.f895e;
                    Rect rect = this.U;
                    drawable.getPadding(rect);
                    int i11 = this.J - i6;
                    int i12 = (this.I + thumbOffset) - i6;
                    int i13 = this.H + i12 + rect.left + rect.right + i6;
                    int i14 = this.L + i6;
                    if (x11 > i12 && x11 < i13 && y10 > i11 && y10 < i14) {
                        z3 = true;
                    }
                }
                if (z3) {
                    this.f913z = 1;
                    this.B = x11;
                    this.C = y10;
                }
            }
        }
        return super.onTouchEvent(motionEvent);
    }

    @Override // android.widget.TextView
    public void setAllCaps(boolean z2) {
        super.setAllCaps(z2);
        getEmojiTextViewHelper().c(z2);
    }

    @Override // android.widget.CompoundButton, android.widget.Checkable
    public void setChecked(boolean z2) {
        if (c(z2)) {
            performHapticFeedback(tm.a.n0(27));
        }
        super.setChecked(z2);
        boolean zIsChecked = isChecked();
        if (zIsChecked) {
            g();
        } else {
            f();
        }
        if (getWindowToken() != null) {
            WeakHashMap weakHashMap = y0.y0.f25901a;
            if (y0.n0.c(this)) {
                g4 g4Var = this.R;
                if (g4Var != null && g4Var != null) {
                    clearAnimation();
                    this.R = null;
                }
                g4 g4Var2 = new g4(this, this.E, zIsChecked ? 1.0f : 0.0f);
                this.R = g4Var2;
                g4Var2.setDuration(150L);
                this.R.setDuration(300L);
                this.R.setInterpolator(this.f893c0);
                this.R.setAnimationListener(new e4(this, zIsChecked));
                startAnimation(this.R);
                return;
            }
        }
        if (this.R != null) {
            clearAnimation();
            this.R = null;
        }
        setThumbPosition(zIsChecked ? 1.0f : 0.0f);
    }

    public void setCheckedWithoutAnimation(boolean z2) {
        super.setChecked(z2);
        boolean zIsChecked = isChecked();
        if (zIsChecked) {
            g();
        } else {
            f();
        }
        if (this.R != null) {
            clearAnimation();
            this.R = null;
        }
        setThumbPosition(zIsChecked ? 1.0f : 0.0f);
    }

    @Override // android.widget.TextView
    public void setCustomSelectionActionModeCallback(ActionMode.Callback callback) {
        super.setCustomSelectionActionModeCallback(callback);
    }

    public void setEmojiCompatEnabled(boolean z2) {
        getEmojiTextViewHelper().d(z2);
        setTextOnInternal(this.f909u);
        setTextOffInternal(this.w);
        requestLayout();
    }

    public final void setEnforceSwitchWidth(boolean z2) {
        invalidate();
    }

    @Override // android.widget.TextView
    public void setFilters(InputFilter[] inputFilterArr) {
        super.setFilters(getEmojiTextViewHelper().a(inputFilterArr));
    }

    public void setShowText(boolean z2) {
        if (this.f912y != z2) {
            this.f912y = z2;
            requestLayout();
            if (z2) {
                i();
            }
        }
    }

    public void setSplitTrack(boolean z2) {
        this.f908t = z2;
        invalidate();
    }

    public void setSwitchMinWidth(int i6) {
        this.f906r = i6;
        requestLayout();
    }

    public void setSwitchPadding(int i6) {
        this.f907s = i6;
        requestLayout();
    }

    public void setSwitchTypeface(Typeface typeface) {
        TextPaint textPaint = this.M;
        if ((textPaint.getTypeface() == null || textPaint.getTypeface().equals(typeface)) && (textPaint.getTypeface() != null || typeface == null)) {
            return;
        }
        textPaint.setTypeface(typeface);
        requestLayout();
        invalidate();
    }

    public void setTextOff(CharSequence charSequence) {
        setTextOffInternal(charSequence);
        requestLayout();
        if (isChecked()) {
            return;
        }
        f();
    }

    public void setTextOn(CharSequence charSequence) {
        setTextOnInternal(charSequence);
        requestLayout();
        if (isChecked()) {
            g();
        }
    }

    public void setThumbDrawable(Drawable drawable) {
        Drawable drawable2 = this.f895e;
        if (drawable2 != null) {
            drawable2.setCallback(null);
        }
        this.f895e = drawable;
        if (drawable != null) {
            drawable.setCallback(this);
        }
        requestLayout();
    }

    public void setThumbPosition(float f10) {
        this.E = f10;
        invalidate();
    }

    public void setThumbResource(int i6) {
        setThumbDrawable(k9.c.E(getContext(), i6));
    }

    public void setThumbTextPadding(int i6) {
        this.f905q = i6;
        requestLayout();
    }

    public void setThumbTintList(ColorStateList colorStateList) {
        this.f896h = colorStateList;
        this.f898j = true;
        a();
    }

    public void setThumbTintMode(PorterDuff.Mode mode) {
        this.f897i = mode;
        this.f899k = true;
        a();
    }

    public void setTrackDrawable(Drawable drawable) {
        Drawable drawable2 = this.f900l;
        if (drawable2 != null) {
            drawable2.setCallback(null);
        }
        this.f900l = drawable;
        if (drawable != null) {
            Drawable.ConstantState constantState = drawable.getConstantState();
            if (constantState != null) {
                this.V = constantState.newDrawable();
                this.W = constantState.newDrawable();
            } else {
                this.V = drawable;
                this.W = drawable;
            }
            this.V.setState(new int[]{R.attr.state_enabled, R.attr.state_checked});
            this.W.setState(new int[]{R.attr.state_enabled, -16842912});
            drawable.setCallback(this);
        }
        requestLayout();
    }

    public void setTrackResource(int i6) {
        setTrackDrawable(k9.c.E(getContext(), i6));
    }

    public void setTrackTintList(ColorStateList colorStateList) {
        this.f901m = colorStateList;
        this.f903o = true;
        b();
    }

    public void setTrackTintMode(PorterDuff.Mode mode) {
        this.f902n = mode;
        this.f904p = true;
        b();
    }

    @Override // android.widget.CompoundButton, android.widget.Checkable
    public final void toggle() {
        setChecked(!isChecked());
    }

    @Override // android.widget.CompoundButton, android.widget.TextView, android.view.View
    public final boolean verifyDrawable(Drawable drawable) {
        return super.verifyDrawable(drawable) || drawable == this.f895e || drawable == this.f900l;
    }
}
