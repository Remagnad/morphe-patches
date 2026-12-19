package androidx.appcompat.widget;

import android.R;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.Shader;
import android.graphics.drawable.Animatable;
import android.graphics.drawable.AnimatedVectorDrawable;
import android.graphics.drawable.AnimationDrawable;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ClipDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewDebug;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityManager;
import android.view.accessibility.AccessibilityNodeInfo;
import android.view.animation.AlphaAnimation;
import android.view.animation.AnimationUtils;
import android.view.animation.DecelerateInterpolator;
import android.view.animation.Interpolator;
import android.view.animation.LinearInterpolator;
import android.view.animation.Transformation;
import android.widget.ProgressBar;
import android.widget.RemoteViews;
import java.lang.reflect.Field;
import java.text.NumberFormat;
import java.util.ArrayList;
import java.util.Locale;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
@RemoteViews.RemoteView
public class SeslProgressBar extends View {

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public static final DecelerateInterpolator f850g0 = new DecelerateInterpolator();
    public boolean A;
    public int B;
    public int C;
    public boolean D;
    public boolean E;
    public Transformation F;
    public AlphaAnimation G;
    public boolean H;
    public Drawable I;
    public Drawable J;
    public Drawable K;
    public r3 L;
    public int M;
    public final boolean N;
    public Interpolator O;
    public n3 P;
    public final long Q;
    public boolean R;
    public boolean S;
    public boolean T;
    public boolean U;
    public float V;
    public final boolean W;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public boolean f851a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public final ArrayList f852b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public n3 f853c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public NumberFormat f854d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f855e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public Locale f856e0;
    public final m3 f0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final float f857h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f858i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f859j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f860k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final Drawable f861l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Drawable f862m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final Drawable f863n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final Drawable f864o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final Drawable f865p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public q3 f866q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f867r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f868s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f869t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f870u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f871v;
    public int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f872x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f873y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f874z;

    public SeslProgressBar(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, R.attr.progressBarStyle);
    }

    public static boolean i(Drawable drawable) {
        if (!(drawable instanceof LayerDrawable)) {
            if (!(drawable instanceof StateListDrawable)) {
                return drawable instanceof BitmapDrawable;
            }
            return false;
        }
        LayerDrawable layerDrawable = (LayerDrawable) drawable;
        int numberOfLayers = layerDrawable.getNumberOfLayers();
        for (int i6 = 0; i6 < numberOfLayers; i6++) {
            if (i(layerDrawable.getDrawable(i6))) {
                return true;
            }
        }
        return false;
    }

    public final void a() {
        r3 r3Var;
        Drawable drawable = this.I;
        if (drawable == null || (r3Var = this.L) == null) {
            return;
        }
        if (r3Var.f1260c || r3Var.f1261d) {
            Drawable drawableMutate = drawable.mutate();
            this.I = drawableMutate;
            if (r3Var.f1260c) {
                s0.b.h(drawableMutate, r3Var.f1258a);
            }
            if (r3Var.f1261d) {
                s0.b.i(this.I, r3Var.f1259b);
            }
            if (this.I.isStateful()) {
                this.I.setState(getDrawableState());
            }
        }
    }

    public final void b() {
        Drawable drawableG;
        r3 r3Var = this.L;
        if ((r3Var.f1264g || r3Var.f1265h) && (drawableG = g(R.id.progress, true)) != null) {
            r3 r3Var2 = this.L;
            if (r3Var2.f1264g) {
                s0.b.h(drawableG, r3Var2.f1262e);
            }
            r3 r3Var3 = this.L;
            if (r3Var3.f1265h) {
                s0.b.i(drawableG, r3Var3.f1263f);
            }
            if (drawableG.isStateful()) {
                drawableG.setState(getDrawableState());
            }
        }
    }

    public final void c() {
        Drawable drawableG;
        r3 r3Var = this.L;
        if ((r3Var.f1268k || r3Var.f1269l) && (drawableG = g(R.id.background, false)) != null) {
            r3 r3Var2 = this.L;
            if (r3Var2.f1268k) {
                s0.b.h(drawableG, r3Var2.f1266i);
            }
            r3 r3Var3 = this.L;
            if (r3Var3.f1269l) {
                s0.b.i(drawableG, r3Var3.f1267j);
            }
            if (drawableG.isStateful()) {
                drawableG.setState(getDrawableState());
            }
        }
    }

    public final void d() {
        Drawable drawableG;
        r3 r3Var = this.L;
        if ((r3Var.f1272o || r3Var.f1273p) && (drawableG = g(R.id.secondaryProgress, false)) != null) {
            r3 r3Var2 = this.L;
            if (r3Var2.f1272o) {
                s0.b.h(drawableG, r3Var2.f1270m);
            }
            r3 r3Var3 = this.L;
            if (r3Var3.f1273p) {
                s0.b.i(drawableG, r3Var3.f1271n);
            }
            if (drawableG.isStateful()) {
                drawableG.setState(getDrawableState());
            }
        }
    }

    @Override // android.view.View
    public void drawableHotspotChanged(float f10, float f11) {
        super.drawableHotspotChanged(f10, f11);
        Drawable drawable = this.J;
        if (drawable != null) {
            s0.b.e(drawable, f10, f11);
        }
        Drawable drawable2 = this.I;
        if (drawable2 != null) {
            s0.b.e(drawable2, f10, f11);
        }
    }

    @Override // android.view.View
    public void drawableStateChanged() {
        super.drawableStateChanged();
        u();
    }

    public final synchronized void e(int i6, int i10, boolean z2, boolean z3, boolean z9) {
        int i11 = this.f874z;
        int i12 = this.f872x;
        int i13 = i11 - i12;
        float f10 = i13 > 0 ? (i10 - i12) / i13 : 0.0f;
        boolean z10 = i6 == 16908301;
        Drawable drawable = this.K;
        if (drawable != null) {
            int i14 = (int) (10000.0f * f10);
            if (drawable instanceof LayerDrawable) {
                Drawable drawableFindDrawableByLayerId = ((LayerDrawable) drawable).findDrawableByLayerId(i6);
                if (drawableFindDrawableByLayerId != null && canResolveLayoutDirection()) {
                    WeakHashMap weakHashMap = y0.y0.f25901a;
                    s0.c.b(drawableFindDrawableByLayerId, y0.l0.d(this));
                }
                if (drawableFindDrawableByLayerId != null) {
                    drawable = drawableFindDrawableByLayerId;
                }
                drawable.setLevel(i14);
            } else if (drawable instanceof StateListDrawable) {
            } else {
                drawable.setLevel(i14);
            }
        } else {
            invalidate();
        }
        if (z10 && z9) {
            ObjectAnimator objectAnimatorOfFloat = ObjectAnimator.ofFloat(this, this.f0, f10);
            objectAnimatorOfFloat.setAutoCancel(true);
            objectAnimatorOfFloat.setDuration(80L);
            objectAnimatorOfFloat.setInterpolator(f850g0);
            objectAnimatorOfFloat.start();
        } else {
            o(f10, i6);
        }
        if (z10 && z3) {
            j(f10, i10, z2);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public void f(Canvas canvas) {
        Drawable drawable = this.K;
        if (drawable != 0) {
            int iSave = canvas.save();
            if (this.f855e != 3 && this.W && y4.a(this)) {
                canvas.translate(getWidth() - getPaddingRight(), getPaddingTop());
                canvas.scale(-1.0f, 1.0f);
            } else {
                canvas.translate(getPaddingLeft(), getPaddingTop());
            }
            long drawingTime = getDrawingTime();
            if (this.H) {
                this.G.getTransformation(drawingTime, this.F);
                float alpha = this.F.getAlpha();
                try {
                    this.S = true;
                    drawable.setLevel((int) (alpha * 10000.0f));
                    this.S = false;
                    WeakHashMap weakHashMap = y0.y0.f25901a;
                    y0.k0.k(this);
                } catch (Throwable th2) {
                    this.S = false;
                    throw th2;
                }
            }
            drawable.draw(canvas);
            canvas.restoreToCount(iSave);
            if (this.R && (drawable instanceof Animatable)) {
                ((Animatable) drawable).start();
                this.R = false;
            }
        }
    }

    public final Drawable g(int i6, boolean z2) {
        Drawable drawable = this.J;
        Drawable drawableFindDrawableByLayerId = null;
        if (drawable != null) {
            this.J = drawable.mutate();
            drawableFindDrawableByLayerId = drawable instanceof LayerDrawable ? ((LayerDrawable) drawable).findDrawableByLayerId(i6) : null;
            if (z2 && drawableFindDrawableByLayerId == null) {
                return drawable;
            }
        }
        return drawableFindDrawableByLayerId;
    }

    @Override // android.view.View
    public CharSequence getAccessibilityClassName() {
        return ProgressBar.class.getName();
    }

    public Drawable getCurrentDrawable() {
        return this.K;
    }

    public Drawable getIndeterminateDrawable() {
        return this.I;
    }

    public ColorStateList getIndeterminateTintList() {
        r3 r3Var = this.L;
        if (r3Var != null) {
            return r3Var.f1258a;
        }
        return null;
    }

    public PorterDuff.Mode getIndeterminateTintMode() {
        r3 r3Var = this.L;
        if (r3Var != null) {
            return r3Var.f1259b;
        }
        return null;
    }

    public Interpolator getInterpolator() {
        return this.O;
    }

    @ViewDebug.ExportedProperty(category = "progress")
    public synchronized int getMax() {
        return this.f874z;
    }

    public int getMaxHeight() {
        return this.f870u;
    }

    public int getMaxWidth() {
        return this.f868s;
    }

    @ViewDebug.ExportedProperty(category = "progress")
    public synchronized int getMin() {
        return this.f872x;
    }

    public int getMinHeight() {
        return this.f869t;
    }

    public int getMinWidth() {
        return this.f867r;
    }

    public boolean getMirrorForRtl() {
        return this.W;
    }

    @Override // android.view.View
    public int getPaddingLeft() {
        Field fieldB = k9.c.B(View.class, "mPaddingLeft");
        if (fieldB != null) {
            Object objU = k9.c.u(this, fieldB);
            if (objU instanceof Integer) {
                return ((Integer) objU).intValue();
            }
        }
        return 0;
    }

    @Override // android.view.View
    public int getPaddingRight() {
        Field fieldB = k9.c.B(View.class, "mPaddingRight");
        if (fieldB != null) {
            Object objU = k9.c.u(this, fieldB);
            if (objU instanceof Integer) {
                return ((Integer) objU).intValue();
            }
        }
        return 0;
    }

    @ViewDebug.ExportedProperty(category = "progress")
    public synchronized int getProgress() {
        return this.D ? 0 : this.f871v;
    }

    public ColorStateList getProgressBackgroundTintList() {
        r3 r3Var = this.L;
        if (r3Var != null) {
            return r3Var.f1266i;
        }
        return null;
    }

    public PorterDuff.Mode getProgressBackgroundTintMode() {
        r3 r3Var = this.L;
        if (r3Var != null) {
            return r3Var.f1267j;
        }
        return null;
    }

    public Drawable getProgressDrawable() {
        return this.J;
    }

    public ColorStateList getProgressTintList() {
        r3 r3Var = this.L;
        if (r3Var != null) {
            return r3Var.f1262e;
        }
        return null;
    }

    public PorterDuff.Mode getProgressTintMode() {
        r3 r3Var = this.L;
        if (r3Var != null) {
            return r3Var.f1263f;
        }
        return null;
    }

    @ViewDebug.ExportedProperty(category = "progress")
    public synchronized int getSecondaryProgress() {
        return this.D ? 0 : this.w;
    }

    public ColorStateList getSecondaryProgressTintList() {
        r3 r3Var = this.L;
        if (r3Var != null) {
            return r3Var.f1270m;
        }
        return null;
    }

    public PorterDuff.Mode getSecondaryProgressTintMode() {
        r3 r3Var = this.L;
        if (r3Var != null) {
            return r3Var.f1271n;
        }
        return null;
    }

    public final void h(int i6) {
        if (getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_progress_bar_size_small) == i6) {
            this.f858i = getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_progress_circle_size_small_width);
            this.f859j = getResources().getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_progress_circle_size_small_padding);
            return;
        }
        if (getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_progress_bar_size_small_title) == i6) {
            this.f858i = getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_progress_circle_size_small_title_width);
            this.f859j = getResources().getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_progress_circle_size_small_title_padding);
        } else if (getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_progress_bar_size_large) == i6) {
            this.f858i = getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_progress_circle_size_large_width);
            this.f859j = getResources().getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_progress_circle_size_large_padding);
        } else if (getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_progress_bar_size_xlarge) == i6) {
            this.f858i = getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_progress_circle_size_xlarge_width);
            this.f859j = getResources().getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_progress_circle_size_xlarge_padding);
        } else {
            this.f858i = (getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_progress_circle_size_small_width) * i6) / getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_progress_bar_size_small);
            this.f859j = (getResources().getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_progress_circle_size_small_padding) * i6) / getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_progress_bar_size_small);
        }
    }

    @Override // android.view.View, android.graphics.drawable.Drawable.Callback
    public final void invalidateDrawable(Drawable drawable) {
        if (this.S) {
            return;
        }
        if (!verifyDrawable(drawable)) {
            super.invalidateDrawable(drawable);
            return;
        }
        Rect bounds = drawable.getBounds();
        int paddingLeft = getPaddingLeft() + getScrollX();
        int paddingTop = getPaddingTop() + getScrollY();
        invalidate(bounds.left + paddingLeft, bounds.top + paddingTop, bounds.right + paddingLeft, bounds.bottom + paddingTop);
    }

    public void j(float f10, int i6, boolean z2) {
        if (((AccessibilityManager) getContext().getSystemService("accessibility")).isEnabled()) {
            n3 n3Var = this.f853c0;
            if (n3Var == null) {
                this.f853c0 = new n3(this, 0, 0);
            } else {
                removeCallbacks(n3Var);
            }
            postDelayed(this.f853c0, 200L);
        }
        int i10 = this.w;
        if (i10 <= this.f871v || z2) {
            return;
        }
        l(R.id.secondaryProgress, i10, false, false);
    }

    @Override // android.view.View
    public void jumpDrawablesToCurrentState() {
        super.jumpDrawablesToCurrentState();
        Drawable drawable = this.J;
        if (drawable != null) {
            drawable.jumpToCurrentState();
        }
        Drawable drawable2 = this.I;
        if (drawable2 != null) {
            drawable2.jumpToCurrentState();
        }
    }

    public void k(float f10, int i6) {
    }

    public final synchronized void l(int i6, int i10, boolean z2, boolean z3) {
        if (this.Q == Thread.currentThread().getId()) {
            e(i6, i10, z2, true, z3);
        } else {
            if (this.P == null) {
                this.P = new n3(this, 1, 0);
            }
            s3 s3Var = (s3) s3.f1286e.a();
            if (s3Var == null) {
                s3Var = new s3();
            }
            s3Var.f1287a = i6;
            s3Var.f1288b = i10;
            s3Var.f1289c = z2;
            s3Var.f1290d = z3;
            this.f852b0.add(s3Var);
            if (this.T && !this.U) {
                post(this.P);
                this.U = true;
            }
        }
    }

    public final void m(int i6) {
        if (getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_progress_bar_indeterminate_xsmall) >= i6) {
            setIndeterminateDrawable(this.f861l);
            return;
        }
        if (getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_progress_bar_indeterminate_small) >= i6) {
            setIndeterminateDrawable(this.f862m);
            return;
        }
        if (getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_progress_bar_indeterminate_medium) >= i6) {
            setIndeterminateDrawable(this.f863n);
        } else if (getResources().getDimensionPixelSize(com.sec.android.app.launcher.R.dimen.sesl_progress_bar_indeterminate_large) >= i6) {
            setIndeterminateDrawable(this.f864o);
        } else {
            setIndeterminateDrawable(this.f865p);
        }
    }

    public synchronized boolean n(int i6, boolean z2, boolean z3) {
        Drawable drawableFindDrawableByLayerId;
        if (this.D) {
            return false;
        }
        int iK = k9.c.k(i6, this.f872x, this.f874z);
        if (iK == this.f871v) {
            return false;
        }
        this.f871v = iK;
        if (this.f855e == 7 && (getProgressDrawable() instanceof LayerDrawable) && (drawableFindDrawableByLayerId = ((LayerDrawable) getProgressDrawable()).findDrawableByLayerId(R.id.progress)) != null && (drawableFindDrawableByLayerId instanceof p3)) {
            p3 p3Var = (p3) drawableFindDrawableByLayerId;
            if (z3) {
                ObjectAnimator objectAnimatorOfInt = ObjectAnimator.ofInt(p3Var, p3Var.f1226i, iK);
                objectAnimatorOfInt.setAutoCancel(true);
                objectAnimatorOfInt.setDuration(80L);
                objectAnimatorOfInt.setInterpolator(f850g0);
                objectAnimatorOfInt.start();
            } else {
                p3Var.f1222e = iK;
                p3Var.f1227j.invalidate();
            }
        }
        l(R.id.progress, this.f871v, z2, z3);
        return true;
    }

    public final void o(float f10, int i6) {
        this.V = f10;
        Drawable drawableFindDrawableByLayerId = this.K;
        if ((drawableFindDrawableByLayerId instanceof LayerDrawable) && (drawableFindDrawableByLayerId = ((LayerDrawable) drawableFindDrawableByLayerId).findDrawableByLayerId(i6)) == null) {
            drawableFindDrawableByLayerId = this.K;
        }
        if (drawableFindDrawableByLayerId != null) {
            drawableFindDrawableByLayerId.setLevel((int) (10000.0f * f10));
        } else {
            invalidate();
        }
        k(f10, i6);
    }

    @Override // android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        if (this.D) {
            p();
        }
        synchronized (this) {
            try {
                int size = this.f852b0.size();
                for (int i6 = 0; i6 < size; i6++) {
                    s3 s3Var = (s3) this.f852b0.get(i6);
                    e(s3Var.f1287a, s3Var.f1288b, s3Var.f1289c, true, s3Var.f1290d);
                    s3.f1286e.b(s3Var);
                }
                this.f852b0.clear();
            } catch (Throwable th2) {
                throw th2;
            }
        }
        this.T = true;
    }

    @Override // android.view.View
    public final void onDetachedFromWindow() {
        if (this.D) {
            q();
        } else {
            this.f866q = null;
        }
        n3 n3Var = this.P;
        if (n3Var != null) {
            removeCallbacks(n3Var);
            this.U = false;
        }
        n3 n3Var2 = this.f853c0;
        if (n3Var2 != null) {
            removeCallbacks(n3Var2);
        }
        super.onDetachedFromWindow();
        this.T = false;
    }

    @Override // android.view.View
    public synchronized void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        f(canvas);
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        super.onInitializeAccessibilityEvent(accessibilityEvent);
        accessibilityEvent.setItemCount(this.f874z - this.f872x);
        accessibilityEvent.setCurrentItemIndex(this.f871v);
    }

    @Override // android.view.View
    public void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        boolean z2;
        boolean z3;
        String string;
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        synchronized (this) {
            z2 = this.D;
        }
        if (!z2) {
            accessibilityNodeInfo.setRangeInfo(AccessibilityNodeInfo.RangeInfo.obtain(0, getMin(), getMax(), getProgress()));
        }
        if (getStateDescription() == null) {
            synchronized (this) {
                z3 = this.D;
            }
            if (z3) {
                Context context = getContext();
                int identifier = context.getResources().getIdentifier("in_progress", "string", "android");
                if (identifier > 0) {
                    try {
                        string = context.getResources().getString(identifier);
                    } catch (Resources.NotFoundException unused) {
                        string = "";
                    } catch (Exception e3) {
                        e3.printStackTrace();
                        string = "";
                    }
                } else {
                    string = "";
                }
                accessibilityNodeInfo.setStateDescription(string);
                return;
            }
            int i6 = this.f871v;
            Locale locale = getResources().getConfiguration().locale;
            if (!locale.equals(this.f856e0) || this.f854d0 == null) {
                this.f856e0 = locale;
                this.f854d0 = NumberFormat.getPercentInstance(locale);
            }
            NumberFormat numberFormat = this.f854d0;
            float max = getMax();
            float min = getMin();
            float f10 = max - min;
            accessibilityNodeInfo.setStateDescription(numberFormat.format(f10 > 0.0f ? k9.c.j((i6 - min) / f10, 0.0f, 1.0f) : 0.0f));
        }
    }

    @Override // android.view.View
    public synchronized void onMeasure(int i6, int i10) {
        int iMax;
        int iMax2;
        Drawable drawable = this.K;
        if (drawable != null) {
            iMax2 = Math.max(this.f867r, Math.min(this.f868s, drawable.getIntrinsicWidth()));
            iMax = Math.max(this.f869t, Math.min(this.f870u, drawable.getIntrinsicHeight()));
        } else {
            iMax = 0;
            iMax2 = 0;
        }
        u();
        int paddingLeft = getPaddingLeft() + getPaddingRight() + iMax2;
        int paddingTop = getPaddingTop() + getPaddingBottom() + iMax;
        int iResolveSizeAndState = View.resolveSizeAndState(paddingLeft, i6, 0);
        int iResolveSizeAndState2 = View.resolveSizeAndState(paddingTop, i10, 0);
        h((iResolveSizeAndState - getPaddingLeft()) - getPaddingRight());
        if (this.f860k && this.D) {
            m((iResolveSizeAndState - getPaddingLeft()) - getPaddingRight());
        }
        setMeasuredDimension(iResolveSizeAndState, iResolveSizeAndState2);
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        t3 t3Var = (t3) parcelable;
        super.onRestoreInstanceState(t3Var.getSuperState());
        setProgress(t3Var.f1310e);
        setSecondaryProgress(t3Var.f1311h);
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        t3 t3Var = new t3(super.onSaveInstanceState());
        t3Var.f1310e = this.f871v;
        t3Var.f1311h = this.w;
        return t3Var;
    }

    @Override // android.view.View
    public void onSizeChanged(int i6, int i10, int i11, int i12) {
        t(i6, i10);
    }

    @Override // android.view.View
    public final void onVisibilityAggregated(boolean z2) {
        super.onVisibilityAggregated(z2);
        if (z2 != this.f851a0) {
            this.f851a0 = z2;
            if (this.D) {
                if (z2) {
                    p();
                } else {
                    q();
                }
            }
            Drawable drawable = this.K;
            if (drawable != null) {
                drawable.setVisible(z2, false);
            }
        }
    }

    public final void p() {
        if (getVisibility() == 0) {
            Drawable drawable = this.I;
            if (drawable instanceof Animatable) {
                this.R = true;
                this.H = false;
                if (drawable instanceof AnimatedVectorDrawable) {
                    ((AnimatedVectorDrawable) drawable).registerAnimationCallback(this.f866q);
                }
            } else {
                this.H = true;
                if (this.O == null) {
                    this.O = new LinearInterpolator();
                }
                Transformation transformation = this.F;
                if (transformation == null) {
                    this.F = new Transformation();
                } else {
                    transformation.clear();
                }
                AlphaAnimation alphaAnimation = this.G;
                if (alphaAnimation == null) {
                    this.G = new AlphaAnimation(0.0f, 1.0f);
                } else {
                    alphaAnimation.reset();
                }
                this.G.setRepeatMode(this.B);
                this.G.setRepeatCount(-1);
                this.G.setDuration(this.C);
                this.G.setInterpolator(this.O);
                this.G.setStartTime(-1L);
            }
            postInvalidate();
        }
    }

    @Override // android.view.View
    public final void postInvalidate() {
        if (this.N) {
            return;
        }
        super.postInvalidate();
    }

    public final void q() {
        this.H = false;
        Object obj = this.I;
        if (obj instanceof Animatable) {
            ((Animatable) obj).stop();
            Drawable drawable = this.I;
            if (drawable instanceof AnimatedVectorDrawable) {
                ((AnimatedVectorDrawable) drawable).unregisterAnimationCallback(this.f866q);
            }
            this.R = false;
        }
        postInvalidate();
    }

    public final void r(Drawable drawable) {
        Drawable drawable2 = this.K;
        this.K = drawable;
        if (drawable2 != drawable) {
            if (drawable2 != null) {
                drawable2.setVisible(false, false);
            }
            Drawable drawable3 = this.K;
            if (drawable3 != null) {
                drawable3.setVisible(getWindowVisibility() == 0 && isShown(), false);
            }
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r8v0, types: [android.graphics.drawable.Drawable] */
    /* JADX WARN: Type inference failed for: r8v1, types: [android.graphics.drawable.Drawable] */
    /* JADX WARN: Type inference failed for: r8v4, types: [android.graphics.drawable.BitmapDrawable, android.graphics.drawable.Drawable] */
    public final Drawable s(Drawable drawable, boolean z2) {
        if (!(drawable instanceof LayerDrawable)) {
            if (drawable instanceof StateListDrawable) {
                return new StateListDrawable();
            }
            if (drawable instanceof BitmapDrawable) {
                drawable = (BitmapDrawable) drawable.getConstantState().newDrawable(getResources());
                drawable.setTileModeXY(Shader.TileMode.REPEAT, Shader.TileMode.CLAMP);
                if (this.M <= 0) {
                    this.M = drawable.getIntrinsicWidth();
                }
                if (z2) {
                    return new ClipDrawable(drawable, 3, 1);
                }
            }
            return drawable;
        }
        LayerDrawable layerDrawable = (LayerDrawable) drawable;
        int numberOfLayers = layerDrawable.getNumberOfLayers();
        Drawable[] drawableArr = new Drawable[numberOfLayers];
        for (int i6 = 0; i6 < numberOfLayers; i6++) {
            int id2 = layerDrawable.getId(i6);
            drawableArr[i6] = s(layerDrawable.getDrawable(i6), id2 == 16908301 || id2 == 16908303);
        }
        LayerDrawable layerDrawable2 = new LayerDrawable(drawableArr);
        for (int i10 = 0; i10 < numberOfLayers; i10++) {
            layerDrawable2.setId(i10, layerDrawable.getId(i10));
            layerDrawable2.setLayerGravity(i10, layerDrawable.getLayerGravity(i10));
            layerDrawable2.setLayerWidth(i10, layerDrawable.getLayerWidth(i10));
            layerDrawable2.setLayerHeight(i10, layerDrawable.getLayerHeight(i10));
            layerDrawable2.setLayerInsetLeft(i10, layerDrawable.getLayerInsetLeft(i10));
            layerDrawable2.setLayerInsetRight(i10, layerDrawable.getLayerInsetRight(i10));
            layerDrawable2.setLayerInsetTop(i10, layerDrawable.getLayerInsetTop(i10));
            layerDrawable2.setLayerInsetBottom(i10, layerDrawable.getLayerInsetBottom(i10));
            layerDrawable2.setLayerInsetStart(i10, layerDrawable.getLayerInsetStart(i10));
            layerDrawable2.setLayerInsetEnd(i10, layerDrawable.getLayerInsetEnd(i10));
        }
        return layerDrawable2;
    }

    public synchronized void setIndeterminate(boolean z2) {
        if ((!this.E || !this.D) && z2 != this.D) {
            this.D = z2;
            if (z2) {
                r(this.I);
                p();
            } else {
                r(this.J);
                q();
            }
        }
    }

    public void setIndeterminateDrawable(Drawable drawable) {
        Drawable drawable2 = this.I;
        if (drawable2 != drawable) {
            boolean z2 = this.f860k;
            if (drawable2 != null) {
                if (z2) {
                    q();
                }
                this.I.setCallback(null);
                unscheduleDrawable(this.I);
            }
            this.I = drawable;
            if (drawable != null) {
                drawable.setCallback(this);
                WeakHashMap weakHashMap = y0.y0.f25901a;
                s0.c.b(drawable, y0.l0.d(this));
                if (drawable.isStateful()) {
                    drawable.setState(getDrawableState());
                }
                a();
            }
            if (this.D) {
                if (z2) {
                    p();
                }
                r(drawable);
                postInvalidate();
            }
        }
    }

    public void setIndeterminateDrawableTiled(Drawable drawable) {
        if (drawable != null && (drawable instanceof AnimationDrawable)) {
            AnimationDrawable animationDrawable = (AnimationDrawable) drawable;
            int numberOfFrames = animationDrawable.getNumberOfFrames();
            AnimationDrawable animationDrawable2 = new AnimationDrawable();
            animationDrawable2.setOneShot(animationDrawable.isOneShot());
            for (int i6 = 0; i6 < numberOfFrames; i6++) {
                Drawable drawableS = s(animationDrawable.getFrame(i6), true);
                drawableS.setLevel(10000);
                animationDrawable2.addFrame(drawableS, animationDrawable.getDuration(i6));
            }
            animationDrawable2.setLevel(10000);
            drawable = animationDrawable2;
        }
        setIndeterminateDrawable(drawable);
    }

    public void setIndeterminateTintList(ColorStateList colorStateList) {
        if (this.L == null) {
            this.L = new r3();
        }
        r3 r3Var = this.L;
        r3Var.f1258a = colorStateList;
        r3Var.f1260c = true;
        a();
    }

    public void setIndeterminateTintMode(PorterDuff.Mode mode) {
        if (this.L == null) {
            this.L = new r3();
        }
        r3 r3Var = this.L;
        r3Var.f1259b = mode;
        r3Var.f1261d = true;
        a();
    }

    public void setInterpolator(Interpolator interpolator) {
        this.O = interpolator;
    }

    public synchronized void setMax(int i6) {
        int i10;
        boolean z2 = this.f873y;
        if (z2 && i6 < (i10 = this.f872x)) {
            i6 = i10;
        }
        this.A = true;
        if (!z2 || i6 == this.f874z) {
            this.f874z = i6;
        } else {
            this.f874z = i6;
            postInvalidate();
            if (this.f871v > i6) {
                this.f871v = i6;
            }
            l(R.id.progress, this.f871v, false, false);
        }
    }

    public void setMaxHeight(int i6) {
        this.f870u = i6;
        requestLayout();
    }

    public void setMaxWidth(int i6) {
        this.f868s = i6;
        requestLayout();
    }

    public synchronized void setMin(int i6) {
        int i10;
        boolean z2 = this.A;
        if (z2 && i6 > (i10 = this.f874z)) {
            i6 = i10;
        }
        this.f873y = true;
        if (!z2 || i6 == this.f872x) {
            this.f872x = i6;
        } else {
            this.f872x = i6;
            postInvalidate();
            if (this.f871v < i6) {
                this.f871v = i6;
            }
            l(R.id.progress, this.f871v, false, false);
        }
    }

    public void setMinHeight(int i6) {
        this.f869t = i6;
        requestLayout();
    }

    public void setMinWidth(int i6) {
        this.f867r = i6;
        requestLayout();
    }

    public void setMode(int i6) {
        Drawable drawableB;
        this.f855e = i6;
        if (i6 == 3) {
            Context context = getContext();
            Object obj = n0.g.f17990a;
            drawableB = o0.b.b(context, com.sec.android.app.launcher.R.drawable.sesl_scrubber_progress_vertical);
        } else if (i6 != 4) {
            if (i6 == 7) {
                this.E = false;
                setIndeterminate(false);
                LayerDrawable layerDrawable = new LayerDrawable(new Drawable[]{new p3(this, true, new ColorStateList(new int[][]{new int[0]}, new int[]{getResources().getColor(com.sec.android.app.launcher.R.color.sesl_progress_control_color_background)})), new p3(this, false, new ColorStateList(new int[][]{new int[0]}, new int[]{getResources().getColor(com.sec.android.app.launcher.R.color.sesl_progress_control_color_activated_light)}))});
                layerDrawable.setPaddingMode(1);
                layerDrawable.setId(0, R.id.background);
                layerDrawable.setId(1, R.id.progress);
                setProgressDrawable(layerDrawable);
            }
            drawableB = null;
        } else {
            Context context2 = getContext();
            Object obj2 = n0.g.f17990a;
            drawableB = o0.b.b(context2, com.sec.android.app.launcher.R.drawable.sesl_split_seekbar_background_progress);
        }
        if (drawableB != null) {
            setProgressDrawableTiled(drawableB);
        }
    }

    public synchronized void setProgress(int i6) {
        n(i6, false, false);
    }

    public void setProgressBackgroundTintList(ColorStateList colorStateList) {
        if (this.L == null) {
            this.L = new r3();
        }
        r3 r3Var = this.L;
        r3Var.f1266i = colorStateList;
        r3Var.f1268k = true;
        if (this.J != null) {
            c();
        }
    }

    public void setProgressBackgroundTintMode(PorterDuff.Mode mode) {
        if (this.L == null) {
            this.L = new r3();
        }
        r3 r3Var = this.L;
        r3Var.f1267j = mode;
        r3Var.f1269l = true;
        if (this.J != null) {
            c();
        }
    }

    public void setProgressDrawable(Drawable drawable) {
        Drawable drawable2 = this.J;
        if (drawable2 != drawable) {
            if (drawable2 != null) {
                drawable2.setCallback(null);
                unscheduleDrawable(this.J);
            }
            this.J = drawable;
            if (drawable != null) {
                drawable.setCallback(this);
                WeakHashMap weakHashMap = y0.y0.f25901a;
                s0.c.b(drawable, y0.l0.d(this));
                if (drawable.isStateful()) {
                    drawable.setState(getDrawableState());
                }
                if (this.f855e == 3) {
                    int minimumWidth = drawable.getMinimumWidth();
                    if (this.f868s < minimumWidth) {
                        this.f868s = minimumWidth;
                        requestLayout();
                    }
                } else {
                    int minimumHeight = drawable.getMinimumHeight();
                    if (this.f870u < minimumHeight) {
                        this.f870u = minimumHeight;
                        requestLayout();
                    }
                }
                if (this.J != null && this.L != null) {
                    b();
                    c();
                    d();
                }
            }
            if (!this.D) {
                r(drawable);
                postInvalidate();
            }
            t(getWidth(), getHeight());
            u();
            e(R.id.progress, this.f871v, false, false, false);
            e(R.id.secondaryProgress, this.w, false, false, false);
            if (getImportantForAccessibility() == 0) {
                setImportantForAccessibility(1);
            }
        }
    }

    public void setProgressDrawableTiled(Drawable drawable) {
        if (drawable != null) {
            drawable = s(drawable, false);
        }
        setProgressDrawable(drawable);
    }

    public void setProgressTintList(ColorStateList colorStateList) {
        if (this.L == null) {
            this.L = new r3();
        }
        r3 r3Var = this.L;
        r3Var.f1262e = colorStateList;
        r3Var.f1264g = true;
        if (this.J != null) {
            b();
        }
    }

    public void setProgressTintMode(PorterDuff.Mode mode) {
        if (this.L == null) {
            this.L = new r3();
        }
        r3 r3Var = this.L;
        r3Var.f1263f = mode;
        r3Var.f1265h = true;
        if (this.J != null) {
            b();
        }
    }

    public synchronized void setSecondaryProgress(int i6) {
        if (this.D) {
            return;
        }
        int i10 = this.f872x;
        if (i6 < i10) {
            i6 = i10;
        }
        int i11 = this.f874z;
        if (i6 > i11) {
            i6 = i11;
        }
        if (i6 != this.w) {
            this.w = i6;
            l(R.id.secondaryProgress, i6, false, false);
        }
    }

    public void setSecondaryProgressTintList(ColorStateList colorStateList) {
        if (this.L == null) {
            this.L = new r3();
        }
        r3 r3Var = this.L;
        r3Var.f1270m = colorStateList;
        r3Var.f1272o = true;
        if (this.J != null) {
            d();
        }
    }

    public void setSecondaryProgressTintMode(PorterDuff.Mode mode) {
        if (this.L == null) {
            this.L = new r3();
        }
        r3 r3Var = this.L;
        r3Var.f1271n = mode;
        r3Var.f1273p = true;
        if (this.J != null) {
            d();
        }
    }

    /* JADX WARN: Code duplicated, block: B:14:0x0060  */
    public void t(int i6, int i10) {
        int i11;
        int i12;
        int i13;
        int paddingLeft = i6 - (getPaddingLeft() + getPaddingRight());
        int paddingBottom = i10 - (getPaddingBottom() + getPaddingTop());
        Drawable drawable = this.I;
        if (drawable != null) {
            if (!this.E || (drawable instanceof AnimationDrawable)) {
                i11 = paddingLeft;
                i12 = 0;
                i13 = 0;
            } else {
                float intrinsicWidth = drawable.getIntrinsicWidth() / this.I.getIntrinsicHeight();
                float f10 = paddingLeft;
                float f11 = paddingBottom;
                float f12 = f10 / f11;
                if (Math.abs(intrinsicWidth - f12) >= 1.0E-7d) {
                    i11 = paddingLeft;
                    i12 = 0;
                    i13 = 0;
                } else if (f12 > intrinsicWidth) {
                    int i14 = (int) (f11 * intrinsicWidth);
                    int i15 = (paddingLeft - i14) / 2;
                    i13 = i15;
                    i11 = i14 + i15;
                    i12 = 0;
                } else {
                    int i16 = (int) ((1.0f / intrinsicWidth) * f10);
                    int i17 = (paddingBottom - i16) / 2;
                    int i18 = i16 + i17;
                    i11 = paddingLeft;
                    i13 = 0;
                    i12 = i17;
                    paddingBottom = i18;
                }
            }
            if (this.W && y4.a(this)) {
                int i19 = paddingLeft - i11;
                paddingLeft -= i13;
                i13 = i19;
            } else {
                paddingLeft = i11;
            }
            this.I.setBounds(i13, i12, paddingLeft, paddingBottom);
        }
        Drawable drawable2 = this.J;
        if (drawable2 != null) {
            drawable2.setBounds(0, 0, paddingLeft, paddingBottom);
        }
    }

    public final void u() {
        int[] drawableState = getDrawableState();
        Drawable drawable = this.J;
        boolean state = false;
        if (drawable != null && drawable.isStateful()) {
            state = false | drawable.setState(drawableState);
        }
        Drawable drawable2 = this.I;
        if (drawable2 != null && drawable2.isStateful()) {
            state |= drawable2.setState(drawableState);
        }
        if (state) {
            invalidate();
        }
    }

    @Override // android.view.View
    public boolean verifyDrawable(Drawable drawable) {
        return drawable == this.J || drawable == this.I || super.verifyDrawable(drawable);
    }

    public SeslProgressBar(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6, 0);
        this.f855e = 0;
        this.f860k = false;
        this.M = 0;
        this.W = false;
        this.f852b0 = new ArrayList();
        this.f0 = new m3();
        this.Q = Thread.currentThread().getId();
        this.f872x = 0;
        this.f874z = 100;
        this.f871v = 0;
        this.w = 0;
        this.D = false;
        this.E = false;
        this.C = 4000;
        this.B = 1;
        this.f867r = 24;
        this.f868s = 48;
        this.f869t = 24;
        this.f870u = 48;
        int[] iArr = d.a.f8224t;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, iArr, i6, 0);
        try {
            saveAttributeDataForStyleable(context, iArr, attributeSet, typedArrayObtainStyledAttributes, i6, 0);
            this.N = true;
            Drawable drawable = typedArrayObtainStyledAttributes.getDrawable(8);
            if (drawable != null) {
                if (i(drawable)) {
                    setProgressDrawableTiled(drawable);
                } else {
                    setProgressDrawable(drawable);
                }
            }
            this.C = typedArrayObtainStyledAttributes.getInt(9, this.C);
            this.f867r = typedArrayObtainStyledAttributes.getDimensionPixelSize(11, this.f867r);
            this.f868s = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, this.f868s);
            this.f869t = typedArrayObtainStyledAttributes.getDimensionPixelSize(12, this.f869t);
            this.f870u = typedArrayObtainStyledAttributes.getDimensionPixelSize(1, this.f870u);
            this.B = typedArrayObtainStyledAttributes.getInt(10, this.B);
            int resourceId = typedArrayObtainStyledAttributes.getResourceId(13, R.anim.linear_interpolator);
            if (resourceId > 0) {
                setInterpolator(AnimationUtils.loadInterpolator(context, resourceId));
            }
            setMin(typedArrayObtainStyledAttributes.getInt(26, this.f872x));
            setMax(typedArrayObtainStyledAttributes.getInt(2, this.f874z));
            setProgress(typedArrayObtainStyledAttributes.getInt(3, this.f871v));
            setSecondaryProgress(typedArrayObtainStyledAttributes.getInt(4, this.w));
            Drawable drawable2 = typedArrayObtainStyledAttributes.getDrawable(7);
            if (drawable2 != null) {
                if (i(drawable2)) {
                    setIndeterminateDrawableTiled(drawable2);
                } else {
                    setIndeterminateDrawable(drawable2);
                }
            }
            boolean z2 = typedArrayObtainStyledAttributes.getBoolean(6, this.E);
            this.E = z2;
            this.N = false;
            setIndeterminate(z2 || typedArrayObtainStyledAttributes.getBoolean(5, this.D));
            this.W = typedArrayObtainStyledAttributes.getBoolean(15, false);
            if (typedArrayObtainStyledAttributes.hasValue(17)) {
                if (this.L == null) {
                    this.L = new r3();
                }
                this.L.f1263f = h1.b(typedArrayObtainStyledAttributes.getInt(17, -1), null);
                this.L.f1265h = true;
            }
            if (typedArrayObtainStyledAttributes.hasValue(16)) {
                if (this.L == null) {
                    this.L = new r3();
                }
                this.L.f1262e = typedArrayObtainStyledAttributes.getColorStateList(16);
                this.L.f1264g = true;
            }
            if (typedArrayObtainStyledAttributes.hasValue(19)) {
                if (this.L == null) {
                    this.L = new r3();
                }
                this.L.f1267j = h1.b(typedArrayObtainStyledAttributes.getInt(19, -1), null);
                this.L.f1269l = true;
            }
            if (typedArrayObtainStyledAttributes.hasValue(18)) {
                if (this.L == null) {
                    this.L = new r3();
                }
                this.L.f1266i = typedArrayObtainStyledAttributes.getColorStateList(18);
                this.L.f1268k = true;
            }
            if (typedArrayObtainStyledAttributes.hasValue(21)) {
                if (this.L == null) {
                    this.L = new r3();
                }
                this.L.f1271n = h1.b(typedArrayObtainStyledAttributes.getInt(21, -1), null);
                this.L.f1273p = true;
            }
            if (typedArrayObtainStyledAttributes.hasValue(20)) {
                if (this.L == null) {
                    this.L = new r3();
                }
                this.L.f1270m = typedArrayObtainStyledAttributes.getColorStateList(20);
                this.L.f1272o = true;
            }
            if (typedArrayObtainStyledAttributes.hasValue(23)) {
                if (this.L == null) {
                    this.L = new r3();
                }
                this.L.f1259b = h1.b(typedArrayObtainStyledAttributes.getInt(23, -1), null);
                this.L.f1261d = true;
            }
            if (typedArrayObtainStyledAttributes.hasValue(22)) {
                if (this.L == null) {
                    this.L = new r3();
                }
                this.L.f1258a = typedArrayObtainStyledAttributes.getColorStateList(22);
                this.L.f1260c = true;
            }
            this.f860k = typedArrayObtainStyledAttributes.getBoolean(27, false);
            j.f fVar = new j.f(context, 2132017366);
            this.f861l = getResources().getDrawable(com.sec.android.app.launcher.R.drawable.sesl_progress_bar_indeterminate_xsmall_transition, fVar.getTheme());
            this.f862m = getResources().getDrawable(com.sec.android.app.launcher.R.drawable.sesl_progress_bar_indeterminate_small_transition, fVar.getTheme());
            this.f863n = getResources().getDrawable(com.sec.android.app.launcher.R.drawable.sesl_progress_bar_indeterminate_medium_transition, fVar.getTheme());
            this.f864o = getResources().getDrawable(com.sec.android.app.launcher.R.drawable.sesl_progress_bar_indeterminate_large_transition, fVar.getTheme());
            this.f865p = getResources().getDrawable(com.sec.android.app.launcher.R.drawable.sesl_progress_bar_indeterminate_xlarge_transition, fVar.getTheme());
            typedArrayObtainStyledAttributes.recycle();
            if (this.J != null && this.L != null) {
                b();
                c();
                d();
            }
            a();
            WeakHashMap weakHashMap = y0.y0.f25901a;
            if (y0.k0.c(this) == 0) {
                y0.k0.s(this, 1);
            }
            this.f857h = context.getResources().getDisplayMetrics().density;
            this.f866q = new q3(this);
        } catch (Throwable th2) {
            typedArrayObtainStyledAttributes.recycle();
            throw th2;
        }
    }
}
