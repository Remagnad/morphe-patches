package m6;

import android.R;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PointF;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.RippleDrawable;
import android.graphics.drawable.ShapeDrawable;
import android.graphics.drawable.shapes.OvalShape;
import android.text.SpannableStringBuilder;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.AttributeSet;
import com.google.android.material.chip.Chip;
import com.samsung.android.sdk.cover.ScoverState;
import java.lang.ref.WeakReference;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class e extends w6.h implements Drawable.Callback, r6.l {
    public static final int[] M0 = {R.attr.state_enabled};
    public static final ShapeDrawable N0 = new ShapeDrawable(new OvalShape());
    public ColorFilter A0;
    public PorterDuffColorFilter B0;
    public ColorStateList C0;
    public ColorStateList D;
    public PorterDuff.Mode D0;
    public ColorStateList E;
    public int[] E0;
    public float F;
    public boolean F0;
    public float G;
    public ColorStateList G0;
    public ColorStateList H;
    public WeakReference H0;
    public float I;
    public TextUtils.TruncateAt I0;
    public ColorStateList J;
    public boolean J0;
    public CharSequence K;
    public int K0;
    public boolean L;
    public boolean L0;
    public Drawable M;
    public ColorStateList N;
    public float O;
    public boolean P;
    public boolean Q;
    public Drawable R;
    public RippleDrawable S;
    public ColorStateList T;
    public float U;
    public SpannableStringBuilder V;
    public boolean W;
    public boolean X;
    public Drawable Y;
    public ColorStateList Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public e6.c f17489a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public e6.c f17490b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public float f17491c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public float f17492d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public float f17493e0;
    public float f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public float f17494g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public float f17495h0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public float f17496i0;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public float f17497j0;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public final Context f17498k0;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public final Paint f17499l0;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public final Paint.FontMetrics f17500m0;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public final RectF f17501n0;

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public final PointF f17502o0;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public final Path f17503p0;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public final r6.m f17504q0;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public int f17505r0;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public int f17506s0;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public int f17507t0;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public int f17508u0;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public int f17509v0;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public int f17510w0;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public boolean f17511x0;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public int f17512y0;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public int f17513z0;

    public e(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, com.sec.android.app.launcher.R.attr.chipStyle, 2132018616);
        this.G = -1.0f;
        this.f17499l0 = new Paint(1);
        this.f17500m0 = new Paint.FontMetrics();
        this.f17501n0 = new RectF();
        this.f17502o0 = new PointF();
        this.f17503p0 = new Path();
        this.f17513z0 = ScoverState.TYPE_NFC_SMART_COVER;
        this.D0 = PorterDuff.Mode.SRC_IN;
        this.H0 = new WeakReference(null);
        i(context);
        this.f17498k0 = context;
        r6.m mVar = new r6.m(this);
        this.f17504q0 = mVar;
        this.K = "";
        mVar.f21306a.density = context.getResources().getDisplayMetrics().density;
        int[] iArr = M0;
        setState(iArr);
        if (!Arrays.equals(this.E0, iArr)) {
            this.E0 = iArr;
            if (T()) {
                w(getState(), iArr);
            }
        }
        this.J0 = true;
        N0.setTint(-1);
    }

    public static void U(Drawable drawable) {
        if (drawable != null) {
            drawable.setCallback(null);
        }
    }

    public static boolean t(ColorStateList colorStateList) {
        return colorStateList != null && colorStateList.isStateful();
    }

    public static boolean u(Drawable drawable) {
        return drawable != null && drawable.isStateful();
    }

    public final void A(boolean z2) {
        if (this.X != z2) {
            boolean zR = R();
            this.X = z2;
            boolean zR2 = R();
            if (zR != zR2) {
                if (zR2) {
                    o(this.Y);
                } else {
                    U(this.Y);
                }
                invalidateSelf();
                v();
            }
        }
    }

    public final void B(float f10) {
        if (this.G != f10) {
            this.G = f10;
            setShapeAppearanceModel(this.f24705e.f24684a.e(f10));
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v1 */
    /* JADX WARN: Type inference failed for: r0v2, types: [android.graphics.drawable.Drawable] */
    /* JADX WARN: Type inference failed for: r0v7 */
    /* JADX WARN: Type inference failed for: r0v8 */
    public final void C(Drawable drawable) {
        ?? r10;
        Object obj = this.M;
        if (obj != null) {
            boolean z2 = obj instanceof s0.e;
            r10 = obj;
            if (z2) {
                ((s0.f) ((s0.e) obj)).getClass();
                r10 = 0;
            }
        } else {
            r10 = 0;
        }
        if (r10 != drawable) {
            float fQ = q();
            this.M = drawable != null ? drawable.mutate() : null;
            float fQ2 = q();
            U(r10);
            if (S()) {
                o(this.M);
            }
            invalidateSelf();
            if (fQ != fQ2) {
                v();
            }
        }
    }

    public final void D(float f10) {
        if (this.O != f10) {
            float fQ = q();
            this.O = f10;
            float fQ2 = q();
            invalidateSelf();
            if (fQ != fQ2) {
                v();
            }
        }
    }

    public final void E(ColorStateList colorStateList) {
        this.P = true;
        if (this.N != colorStateList) {
            this.N = colorStateList;
            if (S()) {
                s0.b.h(this.M, colorStateList);
            }
            onStateChange(getState());
        }
    }

    public final void F(boolean z2) {
        if (this.L != z2) {
            boolean zS = S();
            this.L = z2;
            boolean zS2 = S();
            if (zS != zS2) {
                if (zS2) {
                    o(this.M);
                } else {
                    U(this.M);
                }
                invalidateSelf();
                v();
            }
        }
    }

    public final void G(ColorStateList colorStateList) {
        if (this.H != colorStateList) {
            this.H = colorStateList;
            if (this.L0) {
                w6.g gVar = this.f24705e;
                if (gVar.f24687d != colorStateList) {
                    gVar.f24687d = colorStateList;
                    onStateChange(getState());
                }
            }
            onStateChange(getState());
        }
    }

    public final void H(float f10) {
        if (this.I != f10) {
            this.I = f10;
            this.f17499l0.setStrokeWidth(f10);
            if (this.L0) {
                this.f24705e.f24694k = f10;
                invalidateSelf();
            }
            invalidateSelf();
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v1 */
    /* JADX WARN: Type inference failed for: r0v2, types: [android.graphics.drawable.Drawable] */
    /* JADX WARN: Type inference failed for: r0v7 */
    /* JADX WARN: Type inference failed for: r0v8 */
    public final void I(Drawable drawable) {
        ?? r10;
        Object obj = this.R;
        if (obj != null) {
            boolean z2 = obj instanceof s0.e;
            r10 = obj;
            if (z2) {
                ((s0.f) ((s0.e) obj)).getClass();
                r10 = 0;
            }
        } else {
            r10 = 0;
        }
        if (r10 != drawable) {
            float fR = r();
            this.R = drawable != null ? drawable.mutate() : null;
            this.S = new RippleDrawable(zn.a.V(this.J), this.R, N0);
            float fR2 = r();
            U(r10);
            if (T()) {
                o(this.R);
            }
            invalidateSelf();
            if (fR != fR2) {
                v();
            }
        }
    }

    public final void J(float f10) {
        if (this.f17496i0 != f10) {
            this.f17496i0 = f10;
            invalidateSelf();
            if (T()) {
                v();
            }
        }
    }

    public final void K(float f10) {
        if (this.U != f10) {
            this.U = f10;
            invalidateSelf();
            if (T()) {
                v();
            }
        }
    }

    public final void L(float f10) {
        if (this.f17495h0 != f10) {
            this.f17495h0 = f10;
            invalidateSelf();
            if (T()) {
                v();
            }
        }
    }

    public final void M(ColorStateList colorStateList) {
        if (this.T != colorStateList) {
            this.T = colorStateList;
            if (T()) {
                s0.b.h(this.R, colorStateList);
            }
            onStateChange(getState());
        }
    }

    public final void N(boolean z2) {
        if (this.Q != z2) {
            boolean zT = T();
            this.Q = z2;
            boolean zT2 = T();
            if (zT != zT2) {
                if (zT2) {
                    o(this.R);
                } else {
                    U(this.R);
                }
                invalidateSelf();
                v();
            }
        }
    }

    public final void O(float f10) {
        if (this.f17493e0 != f10) {
            float fQ = q();
            this.f17493e0 = f10;
            float fQ2 = q();
            invalidateSelf();
            if (fQ != fQ2) {
                v();
            }
        }
    }

    public final void P(float f10) {
        if (this.f17492d0 != f10) {
            float fQ = q();
            this.f17492d0 = f10;
            float fQ2 = q();
            invalidateSelf();
            if (fQ != fQ2) {
                v();
            }
        }
    }

    public final void Q(ColorStateList colorStateList) {
        if (this.J != colorStateList) {
            this.J = colorStateList;
            this.G0 = this.F0 ? zn.a.V(colorStateList) : null;
            onStateChange(getState());
        }
    }

    public final boolean R() {
        return this.X && this.Y != null && this.f17511x0;
    }

    public final boolean S() {
        return this.L && this.M != null;
    }

    public final boolean T() {
        return this.Q && this.R != null;
    }

    @Override // r6.l
    public final void a() {
        v();
        invalidateSelf();
    }

    @Override // w6.h, android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        int i6;
        RectF rectF;
        int i10;
        int i11;
        int i12;
        RectF rectF2;
        int iSave;
        Rect bounds = getBounds();
        if (bounds.isEmpty() || (i6 = this.f17513z0) == 0) {
            return;
        }
        int iSaveLayerAlpha = i6 < 255 ? canvas.saveLayerAlpha(bounds.left, bounds.top, bounds.right, bounds.bottom, i6) : 0;
        boolean z2 = this.L0;
        Paint paint = this.f17499l0;
        RectF rectF3 = this.f17501n0;
        if (!z2) {
            paint.setColor(this.f17505r0);
            paint.setStyle(Paint.Style.FILL);
            rectF3.set(bounds);
            canvas.drawRoundRect(rectF3, s(), s(), paint);
        }
        if (!this.L0) {
            paint.setColor(this.f17506s0);
            paint.setStyle(Paint.Style.FILL);
            ColorFilter colorFilter = this.A0;
            if (colorFilter == null) {
                colorFilter = this.B0;
            }
            paint.setColorFilter(colorFilter);
            rectF3.set(bounds);
            canvas.drawRoundRect(rectF3, s(), s(), paint);
        }
        if (this.L0) {
            super.draw(canvas);
        }
        if (this.I > 0.0f && !this.L0) {
            paint.setColor(this.f17508u0);
            paint.setStyle(Paint.Style.STROKE);
            if (!this.L0) {
                ColorFilter colorFilter2 = this.A0;
                if (colorFilter2 == null) {
                    colorFilter2 = this.B0;
                }
                paint.setColorFilter(colorFilter2);
            }
            float f10 = bounds.left;
            float f11 = this.I / 2.0f;
            rectF3.set(f10 + f11, bounds.top + f11, bounds.right - f11, bounds.bottom - f11);
            float f12 = this.G - (this.I / 2.0f);
            canvas.drawRoundRect(rectF3, f12, f12, paint);
        }
        paint.setColor(this.f17509v0);
        paint.setStyle(Paint.Style.FILL);
        rectF3.set(bounds);
        if (this.L0) {
            RectF rectF4 = new RectF(bounds);
            Path path = this.f17503p0;
            w6.m mVar = this.f24721x;
            w6.g gVar = this.f24705e;
            mVar.a(gVar.f24684a, gVar.f24693j, rectF4, this.w, path);
            f(canvas, paint, path, this.f24705e.f24684a, h());
        } else {
            canvas.drawRoundRect(rectF3, s(), s(), paint);
        }
        if (S()) {
            p(bounds, rectF3);
            float f13 = rectF3.left;
            float f14 = rectF3.top;
            canvas.translate(f13, f14);
            this.M.setBounds(0, 0, (int) rectF3.width(), (int) rectF3.height());
            this.M.draw(canvas);
            canvas.translate(-f13, -f14);
        }
        if (R()) {
            p(bounds, rectF3);
            float f15 = rectF3.left;
            float f16 = rectF3.top;
            canvas.translate(f15, f16);
            this.Y.setBounds(0, 0, (int) rectF3.width(), (int) rectF3.height());
            this.Y.draw(canvas);
            canvas.translate(-f15, -f16);
        }
        if (!this.J0 || this.K == null) {
            rectF = rectF3;
            i10 = iSaveLayerAlpha;
            i11 = 0;
            i12 = 255;
        } else {
            PointF pointF = this.f17502o0;
            pointF.set(0.0f, 0.0f);
            Paint.Align align = Paint.Align.LEFT;
            CharSequence charSequence = this.K;
            r6.m mVar2 = this.f17504q0;
            if (charSequence != null) {
                float fQ = this.f17491c0 + q() + this.f0;
                if (s0.c.a(this) == 0) {
                    pointF.x = bounds.left + fQ;
                    align = Paint.Align.LEFT;
                } else {
                    pointF.x = bounds.right - fQ;
                    align = Paint.Align.RIGHT;
                }
                float fCenterY = bounds.centerY();
                TextPaint textPaint = mVar2.f21306a;
                Paint.FontMetrics fontMetrics = this.f17500m0;
                textPaint.getFontMetrics(fontMetrics);
                pointF.y = fCenterY - ((fontMetrics.descent + fontMetrics.ascent) / 2.0f);
            }
            rectF3.setEmpty();
            if (this.K != null) {
                float fQ2 = q();
                float fR = r();
                float f17 = this.f17491c0 + fQ2 + this.f0;
                float f18 = this.f17497j0 + fR + this.f17494g0;
                if (s0.c.a(this) == 0) {
                    rectF3.left = bounds.left + f17;
                    rectF3.right = bounds.right - f18;
                } else {
                    rectF3.left = bounds.left + f18;
                    rectF3.right = bounds.right - f17;
                }
                rectF3.top = bounds.top;
                rectF3.bottom = bounds.bottom;
            }
            t6.e eVar = mVar2.f21311f;
            TextPaint textPaint2 = mVar2.f21306a;
            if (eVar != null) {
                textPaint2.drawableState = getState();
                mVar2.f21311f.e(this.f17498k0, textPaint2, mVar2.f21307b);
            }
            textPaint2.setTextAlign(align);
            boolean z3 = Math.round(mVar2.a(this.K.toString())) > Math.round(rectF3.width());
            if (z3) {
                iSave = canvas.save();
                canvas.clipRect(rectF3);
            } else {
                iSave = 0;
            }
            CharSequence charSequenceEllipsize = this.K;
            if (z3 && this.I0 != null) {
                charSequenceEllipsize = TextUtils.ellipsize(charSequenceEllipsize, textPaint2, rectF3.width(), this.I0);
            }
            CharSequence charSequence2 = charSequenceEllipsize;
            int length = charSequence2.length();
            float f19 = pointF.x;
            float f20 = pointF.y;
            rectF = rectF3;
            i10 = iSaveLayerAlpha;
            i11 = 0;
            i12 = 255;
            canvas.drawText(charSequence2, 0, length, f19, f20, textPaint2);
            if (z3) {
                canvas.restoreToCount(iSave);
            }
        }
        if (T()) {
            rectF.setEmpty();
            if (T()) {
                float f21 = this.f17497j0 + this.f17496i0;
                if (s0.c.a(this) == 0) {
                    float f22 = bounds.right - f21;
                    rectF2 = rectF;
                    rectF2.right = f22;
                    rectF2.left = f22 - this.U;
                } else {
                    rectF2 = rectF;
                    float f23 = bounds.left + f21;
                    rectF2.left = f23;
                    rectF2.right = f23 + this.U;
                }
                float fExactCenterY = bounds.exactCenterY();
                float f24 = this.U;
                float f25 = fExactCenterY - (f24 / 2.0f);
                rectF2.top = f25;
                rectF2.bottom = f25 + f24;
            } else {
                rectF2 = rectF;
            }
            float f26 = rectF2.left;
            float f27 = rectF2.top;
            canvas.translate(f26, f27);
            this.R.setBounds(i11, i11, (int) rectF2.width(), (int) rectF2.height());
            this.S.setBounds(this.R.getBounds());
            this.S.jumpToCurrentState();
            this.S.draw(canvas);
            canvas.translate(-f26, -f27);
        }
        if (this.f17513z0 < i12) {
            canvas.restoreToCount(i10);
        }
    }

    @Override // w6.h, android.graphics.drawable.Drawable
    public final int getAlpha() {
        return this.f17513z0;
    }

    @Override // android.graphics.drawable.Drawable
    public final ColorFilter getColorFilter() {
        return this.A0;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicHeight() {
        return (int) this.F;
    }

    @Override // android.graphics.drawable.Drawable
    public final int getIntrinsicWidth() {
        return Math.min(Math.round(r() + this.f17504q0.a(this.K.toString()) + q() + this.f17491c0 + this.f0 + this.f17494g0 + this.f17497j0), this.K0);
    }

    @Override // w6.h, android.graphics.drawable.Drawable
    public final int getOpacity() {
        return -3;
    }

    @Override // w6.h, android.graphics.drawable.Drawable
    public final void getOutline(Outline outline) {
        if (this.L0) {
            super.getOutline(outline);
            return;
        }
        Rect bounds = getBounds();
        if (bounds.isEmpty()) {
            outline.setRoundRect(0, 0, getIntrinsicWidth(), (int) this.F, this.G);
        } else {
            outline.setRoundRect(bounds, this.G);
        }
        outline.setAlpha(this.f17513z0 / 255.0f);
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public final void invalidateDrawable(Drawable drawable) {
        Drawable.Callback callback = getCallback();
        if (callback != null) {
            callback.invalidateDrawable(this);
        }
    }

    @Override // w6.h, android.graphics.drawable.Drawable
    public final boolean isStateful() {
        ColorStateList colorStateList;
        if (t(this.D) || t(this.E) || t(this.H)) {
            return true;
        }
        if (this.F0 && t(this.G0)) {
            return true;
        }
        t6.e eVar = this.f17504q0.f21311f;
        if ((eVar == null || (colorStateList = eVar.f22795j) == null || !colorStateList.isStateful()) ? false : true) {
            return true;
        }
        return (this.X && this.Y != null && this.W) || u(this.M) || u(this.Y) || t(this.C0);
    }

    public final void o(Drawable drawable) {
        if (drawable == null) {
            return;
        }
        drawable.setCallback(this);
        s0.c.b(drawable, s0.c.a(this));
        drawable.setLevel(getLevel());
        drawable.setVisible(isVisible(), false);
        if (drawable == this.R) {
            if (drawable.isStateful()) {
                drawable.setState(this.E0);
            }
            s0.b.h(drawable, this.T);
            return;
        }
        Drawable drawable2 = this.M;
        if (drawable == drawable2 && this.P) {
            s0.b.h(drawable2, this.N);
        }
        if (drawable.isStateful()) {
            drawable.setState(getState());
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean onLayoutDirectionChanged(int i6) {
        boolean zOnLayoutDirectionChanged = super.onLayoutDirectionChanged(i6);
        if (S()) {
            zOnLayoutDirectionChanged |= s0.c.b(this.M, i6);
        }
        if (R()) {
            zOnLayoutDirectionChanged |= s0.c.b(this.Y, i6);
        }
        if (T()) {
            zOnLayoutDirectionChanged |= s0.c.b(this.R, i6);
        }
        if (!zOnLayoutDirectionChanged) {
            return true;
        }
        invalidateSelf();
        return true;
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean onLevelChange(int i6) {
        boolean zOnLevelChange = super.onLevelChange(i6);
        if (S()) {
            zOnLevelChange |= this.M.setLevel(i6);
        }
        if (R()) {
            zOnLevelChange |= this.Y.setLevel(i6);
        }
        if (T()) {
            zOnLevelChange |= this.R.setLevel(i6);
        }
        if (zOnLevelChange) {
            invalidateSelf();
        }
        return zOnLevelChange;
    }

    @Override // w6.h, android.graphics.drawable.Drawable, r6.l
    public final boolean onStateChange(int[] iArr) {
        if (this.L0) {
            super.onStateChange(iArr);
        }
        return w(iArr, this.E0);
    }

    public final void p(Rect rect, RectF rectF) {
        rectF.setEmpty();
        if (S() || R()) {
            float f10 = this.f17491c0 + this.f17492d0;
            Drawable drawable = this.f17511x0 ? this.Y : this.M;
            float intrinsicWidth = this.O;
            if (intrinsicWidth <= 0.0f && drawable != null) {
                intrinsicWidth = drawable.getIntrinsicWidth();
            }
            if (s0.c.a(this) == 0) {
                float f11 = rect.left + f10;
                rectF.left = f11;
                rectF.right = f11 + intrinsicWidth;
            } else {
                float f12 = rect.right - f10;
                rectF.right = f12;
                rectF.left = f12 - intrinsicWidth;
            }
            Drawable drawable2 = this.f17511x0 ? this.Y : this.M;
            float f13 = this.O;
            if (f13 <= 0.0f && drawable2 != null) {
                float fCeil = (float) Math.ceil(k9.a.v(this.f17498k0, 24));
                if (drawable2.getIntrinsicHeight() <= fCeil) {
                    fCeil = drawable2.getIntrinsicHeight();
                }
                f13 = fCeil;
            }
            float fExactCenterY = rect.exactCenterY() - (f13 / 2.0f);
            rectF.top = fExactCenterY;
            rectF.bottom = fExactCenterY + f13;
        }
    }

    public final float q() {
        if (!S() && !R()) {
            return 0.0f;
        }
        float f10 = this.f17492d0;
        Drawable drawable = this.f17511x0 ? this.Y : this.M;
        float intrinsicWidth = this.O;
        if (intrinsicWidth <= 0.0f && drawable != null) {
            intrinsicWidth = drawable.getIntrinsicWidth();
        }
        return intrinsicWidth + f10 + this.f17493e0;
    }

    public final float r() {
        if (T()) {
            return this.f17495h0 + this.U + this.f17496i0;
        }
        return 0.0f;
    }

    public final float s() {
        return this.L0 ? this.f24705e.f24684a.f24730e.a(h()) : this.G;
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public final void scheduleDrawable(Drawable drawable, Runnable runnable, long j10) {
        Drawable.Callback callback = getCallback();
        if (callback != null) {
            callback.scheduleDrawable(this, runnable, j10);
        }
    }

    @Override // w6.h, android.graphics.drawable.Drawable
    public final void setAlpha(int i6) {
        if (this.f17513z0 != i6) {
            this.f17513z0 = i6;
            invalidateSelf();
        }
    }

    @Override // w6.h, android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
        if (this.A0 != colorFilter) {
            this.A0 = colorFilter;
            invalidateSelf();
        }
    }

    @Override // w6.h, android.graphics.drawable.Drawable
    public final void setTintList(ColorStateList colorStateList) {
        if (this.C0 != colorStateList) {
            this.C0 = colorStateList;
            onStateChange(getState());
        }
    }

    @Override // w6.h, android.graphics.drawable.Drawable
    public final void setTintMode(PorterDuff.Mode mode) {
        if (this.D0 != mode) {
            this.D0 = mode;
            ColorStateList colorStateList = this.C0;
            this.B0 = (colorStateList == null || mode == null) ? null : new PorterDuffColorFilter(colorStateList.getColorForState(getState(), 0), mode);
            invalidateSelf();
        }
    }

    @Override // android.graphics.drawable.Drawable
    public final boolean setVisible(boolean z2, boolean z3) {
        boolean visible = super.setVisible(z2, z3);
        if (S()) {
            visible |= this.M.setVisible(z2, z3);
        }
        if (R()) {
            visible |= this.Y.setVisible(z2, z3);
        }
        if (T()) {
            visible |= this.R.setVisible(z2, z3);
        }
        if (visible) {
            invalidateSelf();
        }
        return visible;
    }

    @Override // android.graphics.drawable.Drawable.Callback
    public final void unscheduleDrawable(Drawable drawable, Runnable runnable) {
        Drawable.Callback callback = getCallback();
        if (callback != null) {
            callback.unscheduleDrawable(this, runnable);
        }
    }

    public final void v() {
        d dVar = (d) this.H0.get();
        if (dVar != null) {
            Chip chip = (Chip) dVar;
            chip.c(chip.w);
            chip.requestLayout();
            chip.invalidateOutline();
        }
    }

    public final boolean w(int[] iArr, int[] iArr2) {
        boolean z2;
        boolean z3;
        ColorStateList colorStateList;
        boolean zOnStateChange = super.onStateChange(iArr);
        ColorStateList colorStateList2 = this.D;
        int iD = d(colorStateList2 != null ? colorStateList2.getColorForState(iArr, this.f17505r0) : 0);
        boolean state = true;
        if (this.f17505r0 != iD) {
            this.f17505r0 = iD;
            zOnStateChange = true;
        }
        ColorStateList colorStateList3 = this.E;
        int iD2 = d(colorStateList3 != null ? colorStateList3.getColorForState(iArr, this.f17506s0) : 0);
        if (this.f17506s0 != iD2) {
            this.f17506s0 = iD2;
            zOnStateChange = true;
        }
        int iH = r0.a.h(iD2, iD);
        if ((this.f17507t0 != iH) | (this.f24705e.f24686c == null)) {
            this.f17507t0 = iH;
            k(ColorStateList.valueOf(iH));
            zOnStateChange = true;
        }
        ColorStateList colorStateList4 = this.H;
        int colorForState = colorStateList4 != null ? colorStateList4.getColorForState(iArr, this.f17508u0) : 0;
        if (this.f17508u0 != colorForState) {
            this.f17508u0 = colorForState;
            zOnStateChange = true;
        }
        int colorForState2 = (this.G0 == null || !zn.a.k0(iArr)) ? 0 : this.G0.getColorForState(iArr, this.f17509v0);
        if (this.f17509v0 != colorForState2) {
            this.f17509v0 = colorForState2;
            if (this.F0) {
                zOnStateChange = true;
            }
        }
        t6.e eVar = this.f17504q0.f21311f;
        int colorForState3 = (eVar == null || (colorStateList = eVar.f22795j) == null) ? 0 : colorStateList.getColorForState(iArr, this.f17510w0);
        if (this.f17510w0 != colorForState3) {
            this.f17510w0 = colorForState3;
            zOnStateChange = true;
        }
        int[] state2 = getState();
        if (state2 != null) {
            int length = state2.length;
            int i6 = 0;
            while (true) {
                if (i6 >= length) {
                    z2 = false;
                    break;
                }
                if (state2[i6] == 16842912) {
                    z2 = true;
                    break;
                }
                i6++;
            }
        } else {
            z2 = false;
            break;
        }
        boolean z9 = z2 && this.W;
        if (this.f17511x0 == z9 || this.Y == null) {
            z3 = false;
        } else {
            float fQ = q();
            this.f17511x0 = z9;
            if (fQ != q()) {
                zOnStateChange = true;
                z3 = true;
            } else {
                z3 = false;
                zOnStateChange = true;
            }
        }
        ColorStateList colorStateList5 = this.C0;
        int colorForState4 = colorStateList5 != null ? colorStateList5.getColorForState(iArr, this.f17512y0) : 0;
        if (this.f17512y0 != colorForState4) {
            this.f17512y0 = colorForState4;
            ColorStateList colorStateList6 = this.C0;
            PorterDuff.Mode mode = this.D0;
            this.B0 = (colorStateList6 == null || mode == null) ? null : new PorterDuffColorFilter(colorStateList6.getColorForState(getState(), 0), mode);
        } else {
            state = zOnStateChange;
        }
        if (u(this.M)) {
            state |= this.M.setState(iArr);
        }
        if (u(this.Y)) {
            state |= this.Y.setState(iArr);
        }
        if (u(this.R)) {
            int[] iArr3 = new int[iArr.length + iArr2.length];
            System.arraycopy(iArr, 0, iArr3, 0, iArr.length);
            System.arraycopy(iArr2, 0, iArr3, iArr.length, iArr2.length);
            state |= this.R.setState(iArr3);
        }
        if (u(this.S)) {
            state |= this.S.setState(iArr2);
        }
        if (state) {
            invalidateSelf();
        }
        if (z3) {
            v();
        }
        return state;
    }

    public final void x(boolean z2) {
        if (this.W != z2) {
            this.W = z2;
            float fQ = q();
            if (!z2 && this.f17511x0) {
                this.f17511x0 = false;
            }
            float fQ2 = q();
            invalidateSelf();
            if (fQ != fQ2) {
                v();
            }
        }
    }

    public final void y(Drawable drawable) {
        if (this.Y != drawable) {
            float fQ = q();
            this.Y = drawable;
            float fQ2 = q();
            U(this.Y);
            o(this.Y);
            invalidateSelf();
            if (fQ != fQ2) {
                v();
            }
        }
    }

    public final void z(ColorStateList colorStateList) {
        if (this.Z != colorStateList) {
            this.Z = colorStateList;
            if (this.X && this.Y != null && this.W) {
                s0.b.h(this.Y, colorStateList);
            }
            onStateChange(getState());
        }
    }
}
