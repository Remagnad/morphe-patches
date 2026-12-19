package j3;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Parcelable;
import android.provider.Settings;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewGroup;
import androidx.appcompat.widget.Toolbar;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.sec.android.app.launcher.R;
import java.util.ArrayList;
import java.util.WeakHashMap;
import java.util.concurrent.CopyOnWriteArrayList;
import s2.u;
import y0.k0;
import y0.l0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class h extends ViewGroup {
    public int A;
    public float B;
    public boolean C;
    public boolean D;
    public boolean E;
    public boolean F;
    public int G;
    public float H;
    public final int I;
    public VelocityTracker J;
    public int K;
    public final i L;
    public final int M;
    public int N;
    public int O;
    public int P;
    public int Q;
    public int R;
    public int S;
    public View T;
    public final boolean U;
    public final boolean V;
    public final boolean W;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public final TypedValue f14732a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public final TypedValue f14733b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public View f14734c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public boolean f14735d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f14736e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public final g f14737e0;
    public final int f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public final int f14738g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f14739h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public final int f14740h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Drawable f14741i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public final int f14742i0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Drawable f14743j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public int f14744j0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f14745k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f14746l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public View f14747m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public float f14748n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public float f14749o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f14750p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f14751q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f14752r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public float f14753s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public float f14754t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public e f14755u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final androidx.customview.widget.g f14756v;
    public boolean w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f14757x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final Rect f14758y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final ArrayList f14759z;

    public h(Context context) {
        super(context, null, 0);
        this.f14736e = -858993460;
        new CopyOnWriteArrayList();
        this.f14757x = true;
        this.f14758y = new Rect();
        this.f14759z = new ArrayList();
        this.A = -1;
        this.C = false;
        this.D = false;
        this.G = 0;
        this.H = 0.0f;
        this.I = 0;
        this.J = null;
        this.K = 0;
        this.M = -1;
        this.O = 0;
        this.P = 0;
        this.Q = 0;
        this.R = 0;
        this.S = 0;
        this.f14734c0 = null;
        this.f14735d0 = false;
        this.f0 = 0;
        this.f14738g0 = 0;
        this.f14740h0 = -1;
        this.f14742i0 = -1;
        float f10 = context.getResources().getDisplayMetrics().density;
        this.f14745k = (int) ((32.0f * f10) + 0.5f);
        setWillNotDraw(false);
        y0.j(this, new a(this));
        k0.s(this, 1);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(null, i3.a.f14006a, 0, 0);
        this.V = typedArrayObtainStyledAttributes.getBoolean(4, false);
        boolean z2 = typedArrayObtainStyledAttributes.getBoolean(0, true);
        this.W = z2;
        this.M = typedArrayObtainStyledAttributes.getColor(1, k9.a.a0(context) ? getResources().getColor(R.color.sesl_sliding_pane_background_light, null) : getResources().getColor(R.color.sesl_sliding_pane_background_dark, null));
        boolean z3 = typedArrayObtainStyledAttributes.getBoolean(7, false);
        this.U = z3;
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(3, 0);
        this.f0 = dimensionPixelSize;
        int dimensionPixelSize2 = typedArrayObtainStyledAttributes.getDimensionPixelSize(2, 0);
        this.f14738g0 = dimensionPixelSize2;
        if (typedArrayObtainStyledAttributes.hasValue(6)) {
            TypedValue typedValue = new TypedValue();
            this.f14732a0 = typedValue;
            typedArrayObtainStyledAttributes.getValue(6, typedValue);
        }
        if (typedArrayObtainStyledAttributes.hasValue(5)) {
            TypedValue typedValue2 = new TypedValue();
            this.f14733b0 = typedValue2;
            typedArrayObtainStyledAttributes.getValue(5, typedValue2);
        }
        typedArrayObtainStyledAttributes.recycle();
        androidx.customview.widget.g gVar = new androidx.customview.widget.g(getContext(), this, new c(this));
        gVar.f1705b = (int) (gVar.f1705b * 2.0f);
        this.f14756v = gVar;
        gVar.f1717n = f10 * 400.0f;
        gVar.w = z3;
        if (z2) {
            i iVar = new i(context);
            this.L = iVar;
            iVar.f14765f = 0;
            if (iVar.f14761b == null || iVar.f14762c == null || iVar.f14763d == null || iVar.f14764e == null) {
                iVar.a();
            }
            iVar.f14769j = dimensionPixelSize;
            iVar.f14770k = dimensionPixelSize2;
        }
        Resources resources = getResources();
        boolean z9 = resources.getBoolean(R.dimen.sesl_sliding_layout_default_open);
        this.I = resources.getDimensionPixelSize(R.dimen.sesl_sliding_pane_contents_drag_width_default);
        this.N = z9 ? 1 : 2;
        this.Q = resources.getConfiguration().orientation;
        this.f14737e0 = new g(0, 0);
    }

    private int getWindowWidth() {
        return getResources().getDisplayMetrics().widthPixels;
    }

    private void setVelocityTracker(MotionEvent motionEvent) {
        VelocityTracker velocityTracker = this.J;
        if (velocityTracker == null) {
            this.J = VelocityTracker.obtain();
        } else {
            velocityTracker.clear();
        }
        this.J.addMovement(motionEvent);
    }

    public final boolean a(boolean z2) {
        if (this.E) {
            return true;
        }
        if (this.f14747m == null || this.f14735d0) {
            return false;
        }
        if (z2) {
            if (!this.f14757x && !j(0.0f)) {
                return false;
            }
            this.w = false;
            return true;
        }
        f(d() ? this.f14750p : this.K);
        if (this.U) {
            i(0.0f);
            if (d()) {
                this.f14747m.setRight(getWindowWidth() - this.K);
                View view = this.f14747m;
                view.setLeft((view.getRight() - getWindowWidth()) + this.K);
            } else {
                this.f14747m.setLeft(d() ? this.f14750p : this.K);
            }
        } else {
            i(0.0f);
        }
        this.w = false;
        return true;
    }

    public final void b(float f10, int i6, View view) {
        d dVar = (d) view.getLayoutParams();
        if (f10 <= 0.0f || i6 == 0) {
            if (view.getLayerType() != 0) {
                Paint paint = dVar.f14728d;
                if (paint != null) {
                    paint.setColorFilter(null);
                }
                b bVar = new b(this, view);
                this.f14759z.add(bVar);
                WeakHashMap weakHashMap = y0.f25901a;
                k0.m(this, bVar);
                return;
            }
            return;
        }
        int i10 = (((int) ((((-16777216) & i6) >>> 24) * f10)) << 24) | (16777215 & i6);
        if (dVar.f14728d == null) {
            dVar.f14728d = new Paint();
        }
        dVar.f14728d.setColorFilter(new PorterDuffColorFilter(i10, PorterDuff.Mode.SRC_OVER));
        if (view.getLayerType() != 2) {
            view.setLayerType(2, dVar.f14728d);
        }
        Paint paint2 = ((d) view.getLayoutParams()).f14728d;
        WeakHashMap weakHashMap2 = y0.f25901a;
        l0.i(view, paint2);
    }

    public final boolean c(View view) {
        if (view == null) {
            return false;
        }
        return this.f14746l && ((d) view.getLayoutParams()).f14727c && this.f14748n > 0.0f;
    }

    @Override // android.view.ViewGroup
    public final boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return (layoutParams instanceof d) && super.checkLayoutParams(layoutParams);
    }

    @Override // android.view.View
    public final void computeScroll() {
        androidx.customview.widget.g gVar = this.f14756v;
        if (gVar.h()) {
            if (!this.f14746l) {
                gVar.a();
            } else {
                WeakHashMap weakHashMap = y0.f25901a;
                k0.k(this);
            }
        }
    }

    public final boolean d() {
        WeakHashMap weakHashMap = y0.f25901a;
        return l0.d(this) == 1;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void dispatchDraw(Canvas canvas) {
        int left;
        int top;
        super.dispatchDraw(canvas);
        if (!this.W || this.f14747m == null) {
            return;
        }
        i iVar = this.L;
        if (iVar.f14761b == null || iVar.f14762c == null || iVar.f14763d == null || iVar.f14764e == null) {
            iVar.a();
        }
        PorterDuffColorFilter porterDuffColorFilter = new PorterDuffColorFilter(this.M, PorterDuff.Mode.SRC_IN);
        iVar.f14761b.setColorFilter(porterDuffColorFilter);
        iVar.f14763d.setColorFilter(porterDuffColorFilter);
        iVar.f14764e.setColorFilter(porterDuffColorFilter);
        iVar.f14762c.setColorFilter(porterDuffColorFilter);
        View view = this.f14747m;
        iVar.getClass();
        WeakHashMap weakHashMap = y0.f25901a;
        if (l0.d(view) == 1) {
            iVar.f14765f = 1;
        } else {
            iVar.f14765f = 0;
        }
        if (view.getTranslationY() != 0.0f) {
            left = Math.round(view.getX());
            top = Math.round(view.getY());
        } else {
            left = view.getLeft();
            top = view.getTop();
        }
        int i6 = iVar.f14769j + top;
        int width = view.getWidth() + left + iVar.f14760a;
        int height = (view.getHeight() + top) - iVar.f14770k;
        Rect rect = iVar.f14771l;
        canvas.getClipBounds(rect);
        rect.right = Math.max(rect.left, view.getRight() + iVar.f14760a);
        canvas.clipRect(rect);
        Rect rect2 = iVar.f14768i;
        rect2.set(left, i6, width, height);
        int i10 = rect2.left;
        int i11 = rect2.right;
        int i12 = rect2.top;
        int i13 = rect2.bottom;
        if (iVar.f14765f == 0) {
            Drawable drawable = iVar.f14761b;
            int i14 = iVar.f14760a;
            drawable.setBounds(i10 - i14, i12, i10, i14 + i12);
            iVar.f14761b.draw(canvas);
            Drawable drawable2 = iVar.f14762c;
            int i15 = iVar.f14760a;
            drawable2.setBounds(i10 - i15, i13 - i15, i10, i13);
            iVar.f14762c.draw(canvas);
            return;
        }
        Drawable drawable3 = iVar.f14763d;
        int i16 = iVar.f14760a;
        drawable3.setBounds(i11 - i16, i12, i11, i16 + i12);
        iVar.f14763d.draw(canvas);
        Drawable drawable4 = iVar.f14764e;
        int i17 = iVar.f14760a;
        drawable4.setBounds(i11 - i17, i13 - i17, i11, i13);
        iVar.f14764e.draw(canvas);
    }

    @Override // android.view.View
    public final void draw(Canvas canvas) {
        int i6;
        int right;
        super.draw(canvas);
        Drawable drawable = d() ? this.f14743j : this.f14741i;
        View childAt = getChildCount() > 1 ? getChildAt(1) : null;
        if (childAt == null || drawable == null) {
            return;
        }
        int top = childAt.getTop();
        int bottom = childAt.getBottom();
        int intrinsicWidth = drawable.getIntrinsicWidth();
        if (d()) {
            right = childAt.getRight();
            i6 = intrinsicWidth + right;
        } else {
            int left = childAt.getLeft();
            int i10 = left - intrinsicWidth;
            i6 = left;
            right = i10;
        }
        drawable.setBounds(right, top, i6, bottom);
        drawable.draw(canvas);
    }

    @Override // android.view.ViewGroup
    public final boolean drawChild(Canvas canvas, View view, long j10) {
        d dVar = (d) view.getLayoutParams();
        int iSave = canvas.save();
        if (this.f14746l && !dVar.f14726b && this.f14747m != null) {
            Rect rect = this.f14758y;
            canvas.getClipBounds(rect);
            if (d()) {
                rect.left = Math.max(rect.left, this.f14747m.getRight());
            } else {
                rect.right = Math.min(rect.right, this.f14747m.getLeft());
            }
            canvas.clipRect(rect);
        }
        boolean zDrawChild = super.drawChild(canvas, view, j10);
        canvas.restoreToCount(iSave);
        return zDrawChild;
    }

    public final boolean e() {
        return !this.f14746l || this.f14748n == 1.0f;
    }

    public final void f(int i6) {
        if (this.f14735d0) {
            return;
        }
        if (this.f14747m == null) {
            this.f14748n = 0.0f;
            return;
        }
        boolean zD = d();
        d dVar = (d) this.f14747m.getLayoutParams();
        int paddingRight = (zD ? getPaddingRight() : getPaddingLeft()) + (zD ? ((ViewGroup.MarginLayoutParams) dVar).rightMargin : ((ViewGroup.MarginLayoutParams) dVar).leftMargin);
        int width = this.f14747m.getWidth();
        boolean z2 = this.U;
        if (zD && z2) {
            width = getWidth() - paddingRight;
        } else if (this.C) {
            width = Math.max((getWidth() - this.f14750p) - paddingRight, this.G);
        } else if (this.D) {
            int width2 = getWidth() - paddingRight;
            int width3 = this.G;
            if (width3 == 0) {
                width3 = getWidth() - paddingRight;
            }
            width = Math.min(width2, width3);
        }
        if (zD) {
            i6 = (getWidth() - i6) - width;
        }
        float f10 = i6 - paddingRight;
        int i10 = this.f14750p;
        if (i10 == 0) {
            i10 = 1;
        }
        float f11 = f10 / i10;
        this.f14748n = f11;
        this.f14748n = f11 <= 1.0f ? Math.max(f11, 0.0f) : 1.0f;
        VelocityTracker velocityTracker = this.J;
        if (velocityTracker != null && velocityTracker.getXVelocity() != 0.0f) {
            this.S = (int) this.J.getXVelocity();
        }
        l();
        if (this.f14752r != 0) {
            h(this.f14748n);
        }
        if (dVar.f14727c) {
            b(this.f14748n, this.f14736e, this.f14747m);
        }
        e eVar = this.f14755u;
        if (z2) {
            return;
        }
        i(this.f14748n);
    }

    public final boolean g(boolean z2) {
        if (this.E) {
            return true;
        }
        if (this.f14747m == null || this.f14735d0) {
            return false;
        }
        if (z2) {
            if (!this.f14757x && !j(1.0f)) {
                return false;
            }
            this.w = true;
            return true;
        }
        int i6 = this.P + (d() ? -this.f14750p : this.f14750p);
        f(i6);
        if (this.U) {
            i(0.0f);
            if (d()) {
                this.f14747m.setRight((getWindowWidth() - this.K) - this.f14750p);
                this.f14747m.setLeft(this.f14747m.getRight() - (getWindowWidth() - this.K));
            } else {
                this.f14747m.setLeft(i6);
                this.f14747m.setRight((i6 + getWindowWidth()) - this.K);
            }
        } else {
            i(1.0f);
        }
        this.w = true;
        return true;
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return new d();
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof ViewGroup.MarginLayoutParams ? new d((ViewGroup.MarginLayoutParams) layoutParams) : new d(layoutParams);
    }

    public int getCoveredFadeColor() {
        return this.f14739h;
    }

    public final int getLockMode() {
        Log.e("SeslSlidingPaneLayout", "getLockMode not work on SESL5");
        return this.f14744j0;
    }

    public int getParallaxDistance() {
        return this.f14752r;
    }

    public int getSliderFadeColor() {
        return this.f14736e;
    }

    /* JADX WARN: Code duplicated, block: B:9:0x001c  */
    public final void h(float f10) {
        boolean z2;
        boolean zD = d();
        d dVar = (d) this.f14747m.getLayoutParams();
        if (!dVar.f14727c) {
            z2 = false;
        } else if ((zD ? ((ViewGroup.MarginLayoutParams) dVar).rightMargin : ((ViewGroup.MarginLayoutParams) dVar).leftMargin) <= 0) {
            z2 = true;
        } else {
            z2 = false;
        }
        int childCount = getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = getChildAt(i6);
            if (childAt != this.f14747m) {
                float f11 = 1.0f - this.f14749o;
                int i10 = this.f14752r;
                this.f14749o = f10;
                int i11 = ((int) (f11 * i10)) - ((int) ((1.0f - f10) * i10));
                if (zD) {
                    i11 = -i11;
                }
                childAt.offsetLeftAndRight(i11);
                if (z2) {
                    b(zD ? this.f14749o - 1.0f : 1.0f - this.f14749o, this.f14739h, childAt);
                }
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0082  */
    /* JADX WARN: Code duplicated, block: B:25:0x008b  */
    /* JADX WARN: Code duplicated, block: B:30:0x0095  */
    /* JADX WARN: Code duplicated, block: B:32:0x0098  */
    /* JADX WARN: Code duplicated, block: B:34:0x009c  */
    /* JADX WARN: Code duplicated, block: B:36:0x00a0  */
    /* JADX WARN: Code duplicated, block: B:38:0x00aa  */
    /* JADX WARN: Code duplicated, block: B:41:0x00b4  */
    /* JADX WARN: Code duplicated, block: B:42:0x00b6  */
    /* JADX WARN: Code duplicated, block: B:44:0x00bc  */
    /* JADX WARN: Code duplicated, block: B:45:0x00bf  */
    public final void i(float f10) {
        int i6;
        float dimension;
        int i10;
        int iMin;
        boolean z2;
        View view;
        ViewGroup.LayoutParams layoutParams;
        ViewGroup viewGroup;
        int width = (getWidth() - getPaddingLeft()) - getPaddingRight();
        View view2 = this.f14747m;
        if (view2 instanceof ViewGroup) {
            int paddingEnd = this.f14747m.getPaddingEnd() + view2.getPaddingStart();
            ViewGroup viewGroup2 = (ViewGroup) this.f14747m;
            int childCount = viewGroup2.getChildCount();
            for (int i11 = 0; i11 < childCount; i11++) {
                View childAt = viewGroup2.getChildAt(i11);
                ViewGroup.LayoutParams layoutParams2 = childAt.getLayoutParams();
                if (layoutParams2 != null) {
                    int paddingEnd2 = (((width - this.R) - ((int) (this.f14750p * f10))) - paddingEnd) - (childAt.getPaddingEnd() + childAt.getPaddingStart());
                    TypedValue typedValue = this.f14733b0;
                    if (typedValue == null) {
                        typedValue = new TypedValue();
                        getResources().getValue(R.dimen.sesl_sliding_pane_contents_width, typedValue, true);
                    }
                    int i12 = typedValue.type;
                    if (i12 == 4) {
                        dimension = typedValue.getFloat() * width;
                    } else {
                        if (i12 == 5) {
                            dimension = typedValue.getDimension(getResources().getDisplayMetrics());
                        } else {
                            i6 = paddingEnd2;
                        }
                        i10 = this.f14740h0;
                        if (i10 != -1) {
                            i6 = i10;
                        }
                        iMin = Math.min(paddingEnd2, i6);
                        if (this.V) {
                            if (!(childAt instanceof Toolbar) || (childAt instanceof android.widget.Toolbar)) {
                                z2 = true;
                            } else {
                                z2 = false;
                            }
                            if (!z2) {
                                if (childAt instanceof CoordinatorLayout) {
                                    if (childAt instanceof ViewGroup) {
                                        viewGroup = (ViewGroup) childAt;
                                        if (viewGroup.getChildCount() == 2) {
                                            this.f14734c0 = viewGroup.getChildAt(1);
                                        }
                                    }
                                    view = this.f14734c0;
                                    if (view == null) {
                                        layoutParams = null;
                                    } else {
                                        layoutParams = view.getLayoutParams();
                                    }
                                    if (layoutParams != null) {
                                        layoutParams.width = iMin;
                                    }
                                } else {
                                    paddingEnd2 = iMin;
                                }
                            }
                        }
                        layoutParams2.width = paddingEnd2;
                        childAt.requestLayout();
                    }
                    i6 = (int) dimension;
                    i10 = this.f14740h0;
                    if (i10 != -1) {
                        i6 = i10;
                    }
                    iMin = Math.min(paddingEnd2, i6);
                    if (this.V) {
                        if (childAt instanceof Toolbar) {
                            z2 = true;
                        } else {
                            z2 = true;
                        }
                        if (!z2) {
                            if (childAt instanceof CoordinatorLayout) {
                                if (childAt instanceof ViewGroup) {
                                    viewGroup = (ViewGroup) childAt;
                                    if (viewGroup.getChildCount() == 2) {
                                        this.f14734c0 = viewGroup.getChildAt(1);
                                    }
                                }
                                view = this.f14734c0;
                                if (view == null) {
                                    layoutParams = null;
                                } else {
                                    layoutParams = view.getLayoutParams();
                                }
                                if (layoutParams != null) {
                                    layoutParams.width = iMin;
                                }
                            } else {
                                paddingEnd2 = iMin;
                            }
                        }
                    }
                    layoutParams2.width = paddingEnd2;
                    childAt.requestLayout();
                }
            }
        }
    }

    public final boolean j(float f10) {
        int paddingLeft;
        int width;
        this.E = false;
        if (!this.f14746l) {
            return false;
        }
        boolean zD = d();
        d dVar = (d) this.f14747m.getLayoutParams();
        if (zD) {
            int paddingRight = getPaddingRight() + ((ViewGroup.MarginLayoutParams) dVar).rightMargin;
            int width2 = this.f14747m.getWidth();
            if (this.C) {
                width = this.U ? getWidth() : getWidth() - this.f14750p;
            } else {
                if (this.D) {
                    width = getWidth();
                }
                paddingLeft = (int) (getWidth() - (((f10 * this.f14750p) + paddingRight) + width2));
            }
            width2 = width - paddingRight;
            paddingLeft = (int) (getWidth() - (((f10 * this.f14750p) + paddingRight) + width2));
        } else {
            paddingLeft = (int) ((f10 * this.f14750p) + getPaddingLeft() + ((ViewGroup.MarginLayoutParams) dVar).leftMargin);
        }
        View view = this.f14747m;
        int top = view.getTop();
        androidx.customview.widget.g gVar = this.f14756v;
        gVar.f1722s = view;
        gVar.f1706c = -1;
        boolean zJ = gVar.j(paddingLeft, top, 0, 0);
        if (!zJ && gVar.f1704a == 0 && gVar.f1722s != null) {
            gVar.f1722s = null;
        }
        if (!zJ) {
            return false;
        }
        int childCount = getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = getChildAt(i6);
            if (childAt.getVisibility() == 4) {
                childAt.setVisibility(0);
            }
        }
        WeakHashMap weakHashMap = y0.f25901a;
        k0.k(this);
        this.E = true;
        return true;
    }

    public final void k(View view) {
        int left;
        int right;
        int top;
        int bottom;
        View view2 = view;
        boolean zD = d();
        int width = zD ? getWidth() - getPaddingRight() : getPaddingLeft();
        int paddingLeft = zD ? getPaddingLeft() : getWidth() - getPaddingRight();
        int paddingTop = getPaddingTop();
        int height = getHeight() - getPaddingBottom();
        if (view2 == null || !view.isOpaque()) {
            left = 0;
            right = 0;
            top = 0;
            bottom = 0;
        } else {
            left = view.getLeft();
            right = view.getRight();
            top = view.getTop();
            bottom = view.getBottom();
        }
        int childCount = getChildCount();
        int i6 = 0;
        while (i6 < childCount) {
            View childAt = getChildAt(i6);
            if (childAt == view2) {
                return;
            }
            if (childAt.getVisibility() != 8) {
                childAt.setVisibility((Math.max(zD ? paddingLeft : width, childAt.getLeft()) < left || Math.max(paddingTop, childAt.getTop()) < top || Math.min(zD ? width : paddingLeft, childAt.getRight()) > right || Math.min(height, childAt.getBottom()) > bottom) ? 0 : 4);
            }
            i6++;
            view2 = view;
            zD = zD;
        }
    }

    public final void l() {
        g gVar = this.f14737e0;
        if (gVar == null || this.f14747m == null) {
            return;
        }
        float f10 = this.f14748n;
        if (f10 == 0.0f) {
            if (gVar.a() != 0) {
                gVar.b(0);
                View view = this.f14747m;
                this.H = this.f14748n;
                e eVar = this.f14755u;
                if (eVar != null && view != null) {
                    ((u) eVar).b(false);
                }
                sendAccessibilityEvent(32);
                return;
            }
            return;
        }
        if (f10 != 1.0f) {
            if (gVar.a() != 2) {
                gVar.b(2);
            }
        } else if (gVar.a() != 1) {
            gVar.b(1);
            View view2 = this.f14747m;
            this.H = this.f14748n;
            e eVar2 = this.f14755u;
            if (eVar2 != null && view2 != null) {
                ((u) eVar2).b(true);
            }
            sendAccessibilityEvent(32);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.f14757x = true;
    }

    /* JADX WARN: Code duplicated, block: B:29:0x006c  */
    /* JADX WARN: Code duplicated, block: B:32:? A[RETURN, SYNTHETIC] */
    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        int i6;
        float dimension;
        super.onConfigurationChanged(configuration);
        if (!e() || (configuration.orientation == 1 && this.Q == 2)) {
            this.N = 2;
        } else {
            this.N = 1;
        }
        if (this.f14735d0) {
            if (e()) {
                this.N = 1;
            } else {
                this.N = 2;
            }
        }
        this.Q = configuration.orientation;
        if (this.T == null) {
            Log.e("SeslSlidingPaneLayout", "mDrawerPanel is null");
            return;
        }
        TypedValue typedValue = new TypedValue();
        getResources().getValue(R.dimen.sesl_sliding_pane_drawer_width, typedValue, true);
        int i10 = typedValue.type;
        if (i10 != 4) {
            if (i10 == 5) {
                dimension = typedValue.getDimension(getResources().getDisplayMetrics());
            } else {
                i6 = -1;
            }
            if (i6 != -1) {
                ViewGroup.LayoutParams layoutParams = this.T.getLayoutParams();
                layoutParams.width = i6;
                this.T.setLayoutParams(layoutParams);
            }
        }
        dimension = typedValue.getFloat() * getWindowWidth();
        i6 = (int) dimension;
        if (i6 != -1) {
            ViewGroup.LayoutParams layoutParams2 = this.T.getLayoutParams();
            layoutParams2.width = i6;
            this.T.setLayoutParams(layoutParams2);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        this.f14757x = true;
        ArrayList arrayList = this.f14759z;
        int size = arrayList.size();
        for (int i6 = 0; i6 < size; i6++) {
            ((b) arrayList.get(i6)).run();
        }
        arrayList.clear();
    }

    /* JADX WARN: Code duplicated, block: B:32:0x007d  */
    /* JADX WARN: Code duplicated, block: B:34:0x008d A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:35:0x008e  */
    /* JADX WARN: Code duplicated, block: B:37:0x009d  */
    /* JADX WARN: Code duplicated, block: B:43:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:44:0x00bc  */
    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        boolean z2;
        View childAt;
        float f10;
        int actionMasked = motionEvent.getActionMasked();
        boolean z3 = this.f14746l;
        androidx.customview.widget.g gVar = this.f14756v;
        if (!z3 || this.f14735d0 || (this.f14751q && actionMasked != 0)) {
            gVar.b();
            return super.onInterceptTouchEvent(motionEvent);
        }
        if (actionMasked == 0) {
            this.H = this.f14748n;
            this.D = false;
            this.C = false;
            this.f14751q = false;
            float x2 = motionEvent.getX();
            float y2 = motionEvent.getY();
            this.f14753s = x2;
            this.f14754t = y2;
            this.G = 0;
            this.B = x2;
            int right = d() ? this.f14747m.getRight() : this.f14747m.getLeft();
            boolean zD = d();
            int i6 = this.I;
            if (zD) {
                if (x2 < right - i6 || this.f14735d0) {
                    gVar.b();
                    this.f14751q = true;
                }
            } else if (x2 > right + i6 || this.f14735d0) {
                gVar.b();
                this.f14751q = true;
            }
            gVar.getClass();
            boolean zL = androidx.customview.widget.g.l((int) x2, this.f14747m, (int) y2);
            this.F = zL;
            if (zL && c(this.f14747m)) {
                z2 = true;
            }
            if (!this.f14746l && actionMasked == 0 && getChildCount() > 1 && (childAt = getChildAt(1)) != null) {
                int x10 = (int) motionEvent.getX();
                int y10 = (int) motionEvent.getY();
                gVar.getClass();
                this.w = !androidx.customview.widget.g.l(x10, childAt, y10);
            }
            if (actionMasked == 3 && actionMasked != 1) {
                return gVar.t(motionEvent) || z2;
            }
            gVar.b();
            return false;
        }
        if (actionMasked == 1) {
            if (Math.abs(this.H - this.f14748n) < 0.1f) {
                return false;
            }
            this.G = this.f14747m.getWidth();
            this.A = -1;
            if (!this.E) {
                f10 = this.f14748n;
                if (f10 != 0.0f && f10 != 1.0f) {
                    if (f10 >= 0.5f) {
                        this.A = 1;
                        this.S = 0;
                        this.D = true;
                        this.C = false;
                        g(true);
                    } else {
                        this.A = 0;
                        this.S = 0;
                        this.D = false;
                        this.C = true;
                        a(true);
                    }
                    return true;
                }
            }
        } else if (actionMasked == 2) {
            float x11 = motionEvent.getX();
            float y11 = motionEvent.getY();
            float fAbs = Math.abs(x11 - this.f14753s);
            Math.abs(y11 - this.f14754t);
            int i10 = gVar.f1705b;
            float f11 = this.B;
            float fMax = x11 - f11;
            if (f11 != x11) {
                this.B = x11;
            }
            if (!this.f14751q && fAbs > i10) {
                if (!d()) {
                    fMax = Math.max(this.f14747m.getLeft() + fMax, this.K);
                } else if (this.U) {
                    fMax = (this.f14747m.getRight() - getWindowWidth()) + this.K;
                }
                f((int) fMax);
                return true;
            }
        } else if (actionMasked == 3) {
            if (Math.abs(this.H - this.f14748n) < 0.1f) {
                return false;
            }
            this.G = this.f14747m.getWidth();
            this.A = -1;
            if (!this.E) {
                f10 = this.f14748n;
                if (f10 != 0.0f) {
                    if (f10 >= 0.5f) {
                        this.A = 1;
                        this.S = 0;
                        this.D = true;
                        this.C = false;
                        g(true);
                    } else {
                        this.A = 0;
                        this.S = 0;
                        this.D = false;
                        this.C = true;
                        a(true);
                    }
                    return true;
                }
            }
        }
        z2 = false;
        if (!this.f14746l) {
            int x12 = (int) motionEvent.getX();
            int y12 = (int) motionEvent.getY();
            gVar.getClass();
            this.w = !androidx.customview.widget.g.l(x12, childAt, y12);
        }
        if (actionMasked == 3) {
        }
        gVar.b();
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:114:0x01ab A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:115:0x01ad  */
    /* JADX WARN: Code duplicated, block: B:116:0x01b1 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:117:0x01b3  */
    /* JADX WARN: Code duplicated, block: B:124:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:49:0x00b8  */
    /* JADX WARN: Code duplicated, block: B:51:0x00bd  */
    /* JADX WARN: Code duplicated, block: B:53:0x00c1  */
    /* JADX WARN: Code duplicated, block: B:54:0x00c8  */
    /* JADX WARN: Code duplicated, block: B:56:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:57:0x00d2  */
    /* JADX WARN: Code duplicated, block: B:59:0x00d8  */
    /* JADX WARN: Code duplicated, block: B:61:0x00dc  */
    /* JADX WARN: Code duplicated, block: B:63:0x00e0  */
    /* JADX WARN: Code duplicated, block: B:64:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:66:0x00ea  */
    /* JADX WARN: Code duplicated, block: B:68:0x00f0  */
    /* JADX WARN: Code duplicated, block: B:71:0x00f8  */
    /* JADX WARN: Code duplicated, block: B:72:0x00fb  */
    /* JADX WARN: Code duplicated, block: B:75:0x0108  */
    /* JADX WARN: Code duplicated, block: B:76:0x010c  */
    @Override // android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        boolean z3;
        int i13;
        int i14;
        int i15;
        int i16;
        boolean z9;
        int i17;
        int right;
        int i18;
        int i19;
        int measuredHeight;
        boolean zD = d();
        androidx.customview.widget.g gVar = this.f14756v;
        if (zD) {
            gVar.f1719p = 2;
        } else {
            gVar.f1719p = 1;
        }
        int i20 = i11 - i6;
        int paddingRight = zD ? getPaddingRight() : getPaddingLeft();
        int paddingLeft = zD ? getPaddingLeft() : getPaddingRight();
        int paddingTop = getPaddingTop();
        int childCount = getChildCount();
        if (this.f14757x) {
            this.f14748n = (this.f14746l && (this.w || this.N == 1)) ? 1.0f : 0.0f;
        }
        int i21 = paddingRight;
        for (int i22 = 0; i22 < childCount; i22++) {
            View childAt = getChildAt(i22);
            if (childAt.getVisibility() != 8) {
                d dVar = (d) childAt.getLayoutParams();
                int measuredWidth = childAt.getMeasuredWidth();
                if (dVar.f14726b) {
                    int i23 = i20 - paddingLeft;
                    int iMin = (Math.min(paddingRight, i23 - this.f14745k) - i21) - (((ViewGroup.MarginLayoutParams) dVar).leftMargin + ((ViewGroup.MarginLayoutParams) dVar).rightMargin);
                    int i24 = zD ? ((ViewGroup.MarginLayoutParams) dVar).rightMargin : ((ViewGroup.MarginLayoutParams) dVar).leftMargin;
                    this.K = i24;
                    this.f14750p = iMin;
                    dVar.f14727c = (measuredWidth / 2) + ((i21 + i24) + iMin) > i23;
                    float f10 = iMin;
                    int i25 = (int) (this.f14748n * f10);
                    i14 = i24 + i25 + i21;
                    this.f14748n = i25 / f10;
                } else {
                    if (!this.f14746l || (i15 = this.f14752r) == 0) {
                        i14 = paddingRight;
                    } else {
                        i16 = (int) ((1.0f - this.f14748n) * i15);
                        i14 = paddingRight;
                    }
                    z9 = this.U;
                    if (zD) {
                        i18 = (i20 - i14) + i16;
                        if (z9) {
                            if (dVar.f14726b) {
                                i17 = i18 - (i20 - this.K);
                            } else {
                                i17 = i18 - measuredWidth;
                            }
                        } else if (dVar.f14726b) {
                            i17 = -getLeft();
                        } else {
                            i17 = i18 - measuredWidth;
                        }
                        this.P = 0;
                    } else {
                        i17 = i14 - i16;
                        if (z9) {
                            if (dVar.f14726b) {
                                right = (i20 - this.K) + i17;
                                i18 = right;
                            } else {
                                i18 = measuredWidth + i17;
                            }
                        } else if (dVar.f14726b) {
                            right = getRight();
                            i18 = right;
                        } else {
                            i18 = measuredWidth + i17;
                        }
                        this.P = ((ViewGroup.MarginLayoutParams) dVar).leftMargin;
                    }
                    if (zD) {
                        i19 = ((ViewGroup.MarginLayoutParams) dVar).rightMargin;
                    } else {
                        i19 = ((ViewGroup.MarginLayoutParams) dVar).leftMargin;
                    }
                    this.R = i19;
                    measuredHeight = childAt.getMeasuredHeight() + paddingTop;
                    if (dVar.f14726b) {
                        childAt.layout(i17, paddingTop, i18, measuredHeight);
                    } else {
                        int i26 = this.f0;
                        childAt.layout(i17, paddingTop + i26, i18, measuredHeight + i26);
                    }
                    paddingRight = childAt.getWidth() + paddingRight;
                    i21 = i14;
                }
                i16 = 0;
                z9 = this.U;
                if (zD) {
                    i18 = (i20 - i14) + i16;
                    if (z9) {
                        if (dVar.f14726b) {
                            i17 = i18 - (i20 - this.K);
                        } else {
                            i17 = i18 - measuredWidth;
                        }
                    } else if (dVar.f14726b) {
                        i17 = -getLeft();
                    } else {
                        i17 = i18 - measuredWidth;
                    }
                    this.P = 0;
                } else {
                    i17 = i14 - i16;
                    if (z9) {
                        if (dVar.f14726b) {
                            right = (i20 - this.K) + i17;
                            i18 = right;
                        } else {
                            i18 = measuredWidth + i17;
                        }
                    } else if (dVar.f14726b) {
                        right = getRight();
                        i18 = right;
                    } else {
                        i18 = measuredWidth + i17;
                    }
                    this.P = ((ViewGroup.MarginLayoutParams) dVar).leftMargin;
                }
                if (zD) {
                    i19 = ((ViewGroup.MarginLayoutParams) dVar).rightMargin;
                } else {
                    i19 = ((ViewGroup.MarginLayoutParams) dVar).leftMargin;
                }
                this.R = i19;
                measuredHeight = childAt.getMeasuredHeight() + paddingTop;
                if (dVar.f14726b) {
                    childAt.layout(i17, paddingTop, i18, measuredHeight);
                } else {
                    int i27 = this.f0;
                    childAt.layout(i17, paddingTop + i27, i18, measuredHeight + i27);
                }
                paddingRight = childAt.getWidth() + paddingRight;
                i21 = i14;
            }
        }
        if (this.f14757x) {
            if (this.f14746l) {
                if (this.f14752r != 0) {
                    h(this.f14748n);
                }
                if (((d) this.f14747m.getLayoutParams()).f14727c) {
                    b(this.f14748n, this.f14736e, this.f14747m);
                }
            } else {
                for (int i28 = 0; i28 < childCount; i28++) {
                    b(0.0f, this.f14736e, getChildAt(i28));
                }
            }
            k(this.f14747m);
        }
        this.f14757x = false;
        int i29 = this.N;
        if (i29 != 1) {
            if (i29 == 2) {
                if (this.f14735d0) {
                    i(0.0f);
                }
                a(false);
                this.N = 0;
            } else if (i29 == 257) {
                this.f14735d0 = false;
                g(false);
                z3 = true;
                this.f14735d0 = true;
                this.N = 0;
            } else {
                z3 = true;
                if (i29 == 258) {
                    this.f14735d0 = false;
                    a(false);
                    this.f14735d0 = true;
                    this.N = 0;
                }
            }
            l();
            i13 = this.A;
            if (i13 != -1) {
                if (i13 == z3) {
                    g(z3);
                } else if (i13 == 0) {
                    a(z3);
                }
                this.A = -1;
            }
        }
        if (this.f14735d0) {
            i(1.0f);
        }
        g(false);
        this.N = 0;
        z3 = true;
        l();
        i13 = this.A;
        if (i13 != -1) {
            if (i13 == z3) {
                g(z3);
            } else if (i13 == 0) {
                a(z3);
            }
            this.A = -1;
        }
    }

    /* JADX WARN: Code duplicated, block: B:103:0x01ac  */
    @Override // android.view.View
    public final void onMeasure(int i6, int i10) {
        int paddingTop;
        int iMin;
        int i11;
        int i12;
        int iMakeMeasureSpec;
        int i13;
        int iMakeMeasureSpec2;
        int iMakeMeasureSpec3;
        int i14;
        int iMakeMeasureSpec4;
        float dimension;
        int mode = View.MeasureSpec.getMode(i6);
        int size = View.MeasureSpec.getSize(i6);
        int mode2 = View.MeasureSpec.getMode(i10);
        int size2 = View.MeasureSpec.getSize(i10);
        if (mode != 1073741824) {
            if (!isInEditMode()) {
                throw new IllegalStateException("Width must have an exact value or MATCH_PARENT");
            }
            if (mode != Integer.MIN_VALUE && mode == 0) {
                size = 300;
            }
        } else if (mode2 == 0) {
            if (!isInEditMode()) {
                throw new IllegalStateException("Height must not be UNSPECIFIED");
            }
            size2 = 300;
            mode2 = Integer.MIN_VALUE;
        }
        boolean z2 = false;
        if (mode2 != Integer.MIN_VALUE) {
            iMin = mode2 != 1073741824 ? 0 : (size2 - getPaddingTop()) - getPaddingBottom();
            paddingTop = iMin;
        } else {
            paddingTop = (size2 - getPaddingTop()) - getPaddingBottom();
            iMin = 0;
        }
        int paddingLeft = (size - getPaddingLeft()) - getPaddingRight();
        int childCount = getChildCount();
        if (childCount > 2) {
            Log.e("SeslSlidingPaneLayout", "onMeasure: More than two child views are not supported.");
        }
        this.f14747m = null;
        this.T = null;
        int i15 = 0;
        boolean z3 = false;
        int i16 = paddingLeft;
        float f10 = 0.0f;
        while (true) {
            i11 = 8;
            if (i15 >= childCount) {
                break;
            }
            View childAt = getChildAt(i15);
            d dVar = (d) childAt.getLayoutParams();
            if (childAt.getVisibility() == 8) {
                dVar.f14727c = z2;
            } else {
                float f11 = dVar.f14725a;
                if (f11 > 0.0f) {
                    f10 += f11;
                    if (((ViewGroup.MarginLayoutParams) dVar).width == 0) {
                    }
                    i15++;
                    childCount = childCount;
                    size = i14;
                    z2 = false;
                }
                int i17 = ((ViewGroup.MarginLayoutParams) dVar).leftMargin + ((ViewGroup.MarginLayoutParams) dVar).rightMargin;
                int i18 = ((ViewGroup.MarginLayoutParams) dVar).width;
                if (i18 != -2) {
                    childCount = childCount;
                    iMakeMeasureSpec3 = i18 == -1 ? View.MeasureSpec.makeMeasureSpec(paddingLeft - i17, 1073741824) : View.MeasureSpec.makeMeasureSpec(i18, 1073741824);
                } else if (dVar.f14726b) {
                    iMakeMeasureSpec3 = View.MeasureSpec.makeMeasureSpec(paddingLeft - i17, Integer.MIN_VALUE);
                    childCount = childCount;
                } else {
                    int i19 = this.f14742i0;
                    if (i19 != -1) {
                        childCount = childCount;
                    } else {
                        TypedValue typedValue = this.f14732a0;
                        if (typedValue == null) {
                            typedValue = new TypedValue();
                            getResources().getValue(R.dimen.sesl_sliding_pane_drawer_width, typedValue, true);
                        }
                        int i20 = typedValue.type;
                        if (i20 == 4) {
                            dimension = typedValue.getFloat() * getWindowWidth();
                        } else if (i20 == 5) {
                            dimension = typedValue.getDimension(getResources().getDisplayMetrics());
                        } else {
                            i19 = size;
                        }
                        i19 = (int) dimension;
                    }
                    if (i19 > size) {
                        i19 = size;
                    }
                    iMakeMeasureSpec3 = View.MeasureSpec.makeMeasureSpec(i19, 1073741824);
                }
                int i21 = ((ViewGroup.MarginLayoutParams) dVar).height;
                int i22 = this.f14738g0;
                int i23 = this.f0;
                i14 = size;
                if (i21 == -2) {
                    iMakeMeasureSpec4 = View.MeasureSpec.makeMeasureSpec(dVar.f14726b ? paddingTop : (paddingTop - i23) - i22, Integer.MIN_VALUE);
                } else if (i21 == -1) {
                    iMakeMeasureSpec4 = View.MeasureSpec.makeMeasureSpec(dVar.f14726b ? paddingTop : (paddingTop - i23) - i22, 1073741824);
                } else {
                    iMakeMeasureSpec4 = View.MeasureSpec.makeMeasureSpec(i21, 1073741824);
                }
                childAt.measure(iMakeMeasureSpec3, iMakeMeasureSpec4);
                int measuredWidth = childAt.getMeasuredWidth();
                int measuredHeight = childAt.getMeasuredHeight();
                if (mode2 == Integer.MIN_VALUE && measuredHeight > iMin) {
                    iMin = Math.min(measuredHeight, paddingTop);
                }
                i16 -= measuredWidth;
                boolean z9 = i16 < 0;
                dVar.f14726b = z9;
                z3 |= z9;
                if (z9) {
                    this.f14747m = childAt;
                } else {
                    this.T = childAt;
                }
                i15++;
                childCount = childCount;
                size = i14;
                z2 = false;
            }
            i14 = size;
            childCount = childCount;
            i15++;
            childCount = childCount;
            size = i14;
            z2 = false;
        }
        int i24 = size;
        int i25 = childCount;
        if (z3 || f10 > 0.0f) {
            int i26 = paddingLeft - this.f14745k;
            int i27 = 0;
            while (i27 < i25) {
                View childAt2 = getChildAt(i27);
                if (childAt2.getVisibility() != i11) {
                    d dVar2 = (d) childAt2.getLayoutParams();
                    if (childAt2.getVisibility() != i11) {
                        boolean z10 = ((ViewGroup.MarginLayoutParams) dVar2).width == 0 && dVar2.f14725a > 0.0f;
                        int measuredWidth2 = z10 ? 0 : childAt2.getMeasuredWidth();
                        if (!z3 || childAt2 == this.f14747m) {
                            if (dVar2.f14725a > 0.0f) {
                                if (((ViewGroup.MarginLayoutParams) dVar2).width == 0) {
                                    int i28 = ((ViewGroup.MarginLayoutParams) dVar2).height;
                                    if (i28 == -2) {
                                        iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(paddingTop, Integer.MIN_VALUE);
                                        i12 = 1073741824;
                                    } else if (i28 == -1) {
                                        i12 = 1073741824;
                                        iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(paddingTop, 1073741824);
                                    } else {
                                        i12 = 1073741824;
                                        iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(i28, 1073741824);
                                    }
                                } else {
                                    i12 = 1073741824;
                                    iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(childAt2.getMeasuredHeight(), 1073741824);
                                }
                                if (z3) {
                                    int i29 = paddingLeft - (((ViewGroup.MarginLayoutParams) dVar2).leftMargin + ((ViewGroup.MarginLayoutParams) dVar2).rightMargin);
                                    int iMakeMeasureSpec5 = View.MeasureSpec.makeMeasureSpec(i29, i12);
                                    if (measuredWidth2 != i29) {
                                        childAt2.measure(iMakeMeasureSpec5, iMakeMeasureSpec);
                                    }
                                } else {
                                    childAt2.measure(View.MeasureSpec.makeMeasureSpec(measuredWidth2 + ((int) ((dVar2.f14725a * Math.max(0, i16)) / f10)), 1073741824), iMakeMeasureSpec);
                                }
                            }
                        } else if (((ViewGroup.MarginLayoutParams) dVar2).width < 0 && (measuredWidth2 > i26 || dVar2.f14725a > 0.0f)) {
                            if (z10) {
                                int i30 = ((ViewGroup.MarginLayoutParams) dVar2).height;
                                if (i30 == -2) {
                                    iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(paddingTop, Integer.MIN_VALUE);
                                    i13 = 1073741824;
                                } else if (i30 == -1) {
                                    i13 = 1073741824;
                                    iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(paddingTop, 1073741824);
                                } else {
                                    i13 = 1073741824;
                                    iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(i30, 1073741824);
                                }
                            } else {
                                i13 = 1073741824;
                                iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(childAt2.getMeasuredHeight(), 1073741824);
                            }
                            childAt2.measure(View.MeasureSpec.makeMeasureSpec(i26, i13), iMakeMeasureSpec2);
                        }
                    }
                }
                i27++;
                i11 = 8;
            }
        }
        int windowWidth = getWindowWidth();
        setMeasuredDimension(windowWidth > 0 ? windowWidth : i24, getPaddingBottom() + getPaddingTop() + iMin);
        this.f14746l = z3;
        androidx.customview.widget.g gVar = this.f14756v;
        if (gVar.f1704a == 0 || z3) {
            return;
        }
        gVar.a();
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof f)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        f fVar = (f) parcelable;
        super.onRestoreInstanceState(fVar.f10140e);
        if (fVar.f14729i) {
            this.D = true;
            this.C = false;
            g(true ^ (Settings.System.getInt(getContext().getContentResolver(), "remove_animations", 0) == 1));
        } else {
            this.D = false;
            this.C = true;
            a(!(Settings.System.getInt(getContext().getContentResolver(), "remove_animations", 0) == 1));
        }
        this.w = fVar.f14729i;
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        f fVar = new f(super.onSaveInstanceState());
        fVar.f14729i = this.f14746l ? e() : this.w;
        return fVar;
    }

    @Override // android.view.View
    public final void onSizeChanged(int i6, int i10, int i11, int i12) {
        super.onSizeChanged(i6, i10, i11, i12);
        if (i6 != i11) {
            this.f14757x = true;
        }
    }

    /* JADX WARN: Code duplicated, block: B:64:0x0175  */
    /* JADX WARN: Code duplicated, block: B:66:0x0179  */
    /* JADX WARN: Code duplicated, block: B:69:0x0187  */
    /* JADX WARN: Code duplicated, block: B:71:0x01a2  */
    /* JADX WARN: Code duplicated, block: B:73:0x01ac  */
    /* JADX WARN: Code duplicated, block: B:74:0x01b0  */
    /* JADX WARN: Code duplicated, block: B:76:0x01c1  */
    /* JADX WARN: Code duplicated, block: B:80:0x01cb  */
    /* JADX WARN: Code duplicated, block: B:81:0x01d7  */
    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        VelocityTracker velocityTracker;
        float f10;
        float x2;
        float y2;
        float f11;
        float f12;
        int i6;
        int right;
        int i10;
        if (!this.f14746l || this.f14735d0) {
            return super.onTouchEvent(motionEvent);
        }
        androidx.customview.widget.g gVar = this.f14756v;
        gVar.m(motionEvent);
        setVelocityTracker(motionEvent);
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 0) {
            if (actionMasked == 1) {
                velocityTracker = this.J;
                if (velocityTracker != null) {
                    velocityTracker.recycle();
                    this.J = null;
                }
                if (c(this.f14747m)) {
                    x2 = motionEvent.getX();
                    y2 = motionEvent.getY();
                    f11 = x2 - this.f14753s;
                    f12 = y2 - this.f14754t;
                    i6 = gVar.f1705b;
                    if ((f12 * f12) + (f11 * f11) < i6 * i6) {
                        if (androidx.customview.widget.g.l((int) x2, this.f14747m, (int) y2)) {
                            a(true);
                        } else {
                            this.G = this.f14747m.getWidth();
                            this.A = -1;
                            f10 = this.f14748n;
                            if (f10 != 0.0f && f10 != 1.0f) {
                                if (f10 >= 0.5f) {
                                    this.A = 1;
                                    this.S = 0;
                                    this.D = true;
                                    this.C = false;
                                    g(true);
                                } else {
                                    this.A = 0;
                                    this.S = 0;
                                    this.D = false;
                                    this.C = true;
                                    a(true);
                                }
                            }
                        }
                    } else {
                        this.G = this.f14747m.getWidth();
                        this.A = -1;
                        f10 = this.f14748n;
                        if (f10 != 0.0f) {
                            if (f10 >= 0.5f) {
                                this.A = 1;
                                this.S = 0;
                                this.D = true;
                                this.C = false;
                                g(true);
                            } else {
                                this.A = 0;
                                this.S = 0;
                                this.D = false;
                                this.C = true;
                                a(true);
                            }
                        }
                    }
                } else {
                    this.G = this.f14747m.getWidth();
                    this.A = -1;
                    f10 = this.f14748n;
                    if (f10 != 0.0f) {
                        if (f10 >= 0.5f) {
                            this.A = 1;
                            this.S = 0;
                            this.D = true;
                            this.C = false;
                            g(true);
                        } else {
                            this.A = 0;
                            this.S = 0;
                            this.D = false;
                            this.C = true;
                            a(true);
                        }
                    }
                }
            } else if (actionMasked == 2) {
                float x10 = motionEvent.getX();
                float fAbs = Math.abs(x10 - this.f14753s);
                float f13 = this.B;
                float fMin = x10 - f13;
                if (f13 != x10) {
                    this.B = x10;
                }
                int i11 = gVar.f1705b;
                if (!this.f14751q && fAbs > i11) {
                    boolean z2 = this.F;
                    boolean z3 = this.U;
                    if (z2) {
                        if (!d()) {
                            int right2 = d() ? this.f14747m.getRight() : this.f14747m.getLeft();
                            int width = this.f14747m.getWidth();
                            if (right2 == 0) {
                                right2 = 1;
                            }
                            int i12 = width / right2;
                            float left = this.f14747m.getLeft();
                            if (i12 == 0) {
                                i12 = 1;
                            }
                            fMin = Math.max((fMin / i12) + left, this.K);
                            if (z3) {
                                this.f14747m.setLeft((int) Math.max(this.K, fMin));
                                this.f14747m.setRight((this.f14747m.getLeft() + getWindowWidth()) - this.K);
                            }
                        } else if (z3) {
                            right = this.f14747m.getRight() - getWindowWidth();
                            i10 = this.K;
                            fMin = right + i10;
                        }
                    } else if (d()) {
                        float fMax = Math.max(Math.min(this.f14747m.getRight() + fMin, getWidth() - this.K), (getWidth() - this.K) - this.f14750p);
                        if (z3) {
                            this.f14747m.setRight((int) fMax);
                            this.f14747m.setLeft((this.f14747m.getRight() - getWindowWidth()) + this.K);
                            right = this.f14747m.getRight() - getWindowWidth();
                            i10 = this.K;
                            fMin = right + i10;
                        }
                    } else {
                        int i13 = this.K;
                        int i14 = this.f14750p;
                        float xVelocity = (i13 + i14) / (i14 == 0 ? 1.0f : i14);
                        this.J.computeCurrentVelocity(1000, 2.0f);
                        if (this.J.getXVelocity() > 0.0f) {
                            xVelocity *= this.J.getXVelocity();
                        }
                        fMin = Math.min((fMin / (xVelocity != 0.0f ? xVelocity : 1.0f)) + this.f14747m.getLeft(), this.K + this.f14750p);
                        if (z3) {
                            this.f14747m.setRight((this.f14747m.getLeft() + getWindowWidth()) - this.K);
                        }
                        this.f14747m.setLeft((int) Math.max(this.K, fMin));
                    }
                    f((int) fMin);
                }
            } else if (actionMasked == 3) {
                velocityTracker = this.J;
                if (velocityTracker != null) {
                    velocityTracker.recycle();
                    this.J = null;
                }
                if (c(this.f14747m)) {
                    x2 = motionEvent.getX();
                    y2 = motionEvent.getY();
                    f11 = x2 - this.f14753s;
                    f12 = y2 - this.f14754t;
                    i6 = gVar.f1705b;
                    if ((f12 * f12) + (f11 * f11) < i6 * i6) {
                        if (androidx.customview.widget.g.l((int) x2, this.f14747m, (int) y2)) {
                            a(true);
                        } else {
                            this.G = this.f14747m.getWidth();
                            this.A = -1;
                            f10 = this.f14748n;
                            if (f10 != 0.0f) {
                                if (f10 >= 0.5f) {
                                    this.A = 1;
                                    this.S = 0;
                                    this.D = true;
                                    this.C = false;
                                    g(true);
                                } else {
                                    this.A = 0;
                                    this.S = 0;
                                    this.D = false;
                                    this.C = true;
                                    a(true);
                                }
                            }
                        }
                    } else {
                        this.G = this.f14747m.getWidth();
                        this.A = -1;
                        f10 = this.f14748n;
                        if (f10 != 0.0f) {
                            if (f10 >= 0.5f) {
                                this.A = 1;
                                this.S = 0;
                                this.D = true;
                                this.C = false;
                                g(true);
                            } else {
                                this.A = 0;
                                this.S = 0;
                                this.D = false;
                                this.C = true;
                                a(true);
                            }
                        }
                    }
                } else {
                    this.G = this.f14747m.getWidth();
                    this.A = -1;
                    f10 = this.f14748n;
                    if (f10 != 0.0f) {
                        if (f10 >= 0.5f) {
                            this.A = 1;
                            this.S = 0;
                            this.D = true;
                            this.C = false;
                            g(true);
                        } else {
                            this.A = 0;
                            this.S = 0;
                            this.D = false;
                            this.C = true;
                            a(true);
                        }
                    }
                }
            }
        } else {
            float x11 = motionEvent.getX();
            float y10 = motionEvent.getY();
            this.f14753s = x11;
            this.f14754t = y10;
            this.H = this.f14748n;
            this.D = false;
            this.C = false;
            this.B = x11;
            this.G = 0;
        }
        return true;
    }

    @Override // android.view.View
    public final void onWindowVisibilityChanged(int i6) {
        super.onWindowVisibilityChanged(i6);
        int i10 = this.O;
        if ((i10 == 8 || i10 == 4) && i6 == 0) {
            if (e()) {
                this.N = 1;
            } else {
                this.N = 2;
            }
        }
        if (this.O != i6) {
            this.O = i6;
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void requestChildFocus(View view, View view2) {
        super.requestChildFocus(view, view2);
        if (isInTouchMode() || this.f14746l) {
            return;
        }
        this.w = view == this.f14747m;
    }

    public void setCoveredFadeColor(int i6) {
        this.f14739h = i6;
    }

    public final void setLockMode(int i6) {
        Log.e("SeslSlidingPaneLayout", "setLockMode not work on SESL5");
        this.f14744j0 = i6;
    }

    public void setPanelSlideListener(e eVar) {
        this.f14755u = eVar;
    }

    public void setParallaxDistance(int i6) {
        this.f14752r = i6;
        requestLayout();
    }

    @Deprecated
    public void setShadowDrawable(Drawable drawable) {
        setShadowDrawableLeft(drawable);
    }

    public void setShadowDrawableLeft(Drawable drawable) {
        this.f14741i = drawable;
    }

    public void setShadowDrawableRight(Drawable drawable) {
        this.f14743j = drawable;
    }

    @Deprecated
    public void setShadowResource(int i6) {
        setShadowDrawableLeft(getResources().getDrawable(i6));
    }

    public void setShadowResourceLeft(int i6) {
        Context context = getContext();
        Object obj = n0.g.f17990a;
        setShadowDrawableLeft(o0.b.b(context, i6));
    }

    public void setShadowResourceRight(int i6) {
        Context context = getContext();
        Object obj = n0.g.f17990a;
        setShadowDrawableRight(o0.b.b(context, i6));
    }

    public void setSliderFadeColor(int i6) {
        this.f14736e = i6;
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new d(getContext(), attributeSet);
    }
}
