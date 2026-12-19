package androidx.core.widget;

import android.R;
import android.app.KeyguardManager;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Outline;
import android.graphics.Rect;
import android.os.Parcelable;
import android.provider.Settings;
import android.util.AttributeSet;
import android.util.Log;
import android.util.StateSet;
import android.util.TypedValue;
import android.view.FocusFinder;
import android.view.InputDevice;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.animation.AnimationUtils;
import android.widget.EdgeEffect;
import android.widget.FrameLayout;
import android.widget.OverScroller;
import androidx.appcompat.widget.o2;
import c1.e;
import c1.i;
import c1.j;
import c1.l;
import c1.m;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.sdk.cover.ScoverState;
import f.n;
import fe.g;
import gi.k;
import java.util.ArrayList;
import java.util.WeakHashMap;
import uh.a;
import xn.s;
import y0.k0;
import y0.q0;
import y0.r;
import y0.t;
import y0.u;
import y0.v;
import y0.w;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public class NestedScrollView extends FrameLayout implements v, r {

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public static final float f1667j0 = (float) (Math.log(0.78d) / Math.log(0.9d));

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public static final j f1668k0 = new j();

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public static final int[] f1669l0 = {R.attr.fillViewport};
    public int A;
    public int B;
    public m C;
    public final w D;
    public final t E;
    public float F;
    public l G;
    public int H;
    public boolean I;
    public final Rect J;
    public int K;
    public boolean L;
    public final boolean M;
    public boolean N;
    public boolean O;
    public f.l P;
    public int Q;
    public int R;
    public int S;
    public long T;
    public long U;
    public final long V;
    public long W;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public boolean f1670a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public final Context f1671b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public int f1672c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public boolean f1673d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float f1674e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public final int[] f1675e0;
    public int f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public int f1676g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f1677h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public final i f1678h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Rect f1679i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public final i f1680i0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public OverScroller f1681j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final EdgeEffect f1682k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final EdgeEffect f1683l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f1684m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f1685n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f1686o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public View f1687p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f1688q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public VelocityTracker f1689r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f1690s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f1691t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f1692u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f1693v;
    public int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f1694x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final int[] f1695y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final int[] f1696z;

    public NestedScrollView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, com.sec.android.app.launcher.R.attr.nestedScrollViewStyle);
    }

    private float getVerticalScrollFactorCompat() {
        if (this.F == 0.0f) {
            TypedValue typedValue = new TypedValue();
            Context context = getContext();
            if (!context.getTheme().resolveAttribute(R.attr.listPreferredItemHeight, typedValue, true)) {
                throw new IllegalStateException("Expected theme to define listPreferredItemHeight.");
            }
            this.F = typedValue.getDimension(context.getResources().getDisplayMetrics());
        }
        return this.F;
    }

    public static boolean p(View view, View view2) {
        if (view == view2) {
            return true;
        }
        Object parent = view.getParent();
        return (parent instanceof ViewGroup) && p((View) parent, view2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setupGoToTop(int i6) {
        getPaddingLeft();
        getPaddingRight();
    }

    public static void w(MotionEvent motionEvent, int i6) {
        InputDevice device = motionEvent.getDevice();
        if (device != null) {
            a.X(device, i6);
            return;
        }
        Log.e("NestedScrollView", "Failed to change PointerIcon to " + i6);
    }

    @Override // android.view.ViewGroup
    public final void addView(View view) {
        if (getChildCount() > 0) {
            throw new IllegalStateException("ScrollView can host only one direct child");
        }
        super.addView(view);
    }

    @Override // y0.u
    public final void b(int i6, View view) {
        w wVar = this.D;
        if (i6 == 1) {
            wVar.f25895b = 0;
        } else {
            wVar.f25894a = 0;
        }
        stopNestedScroll(i6);
    }

    @Override // y0.v
    public final void c(View view, int i6, int i10, int i11, int i12, int i13, int[] iArr) {
        r(i12, i13, iArr);
    }

    @Override // android.view.View
    public final int computeHorizontalScrollExtent() {
        return super.computeHorizontalScrollExtent();
    }

    @Override // android.view.View
    public final int computeHorizontalScrollOffset() {
        return super.computeHorizontalScrollOffset();
    }

    @Override // android.view.View
    public final int computeHorizontalScrollRange() {
        return super.computeHorizontalScrollRange();
    }

    /* JADX WARN: Code duplicated, block: B:21:0x007e  */
    /* JADX WARN: Code duplicated, block: B:23:0x00a3  */
    /* JADX WARN: Code duplicated, block: B:28:0x00af  */
    /* JADX WARN: Code duplicated, block: B:31:0x00b8  */
    /* JADX WARN: Code duplicated, block: B:35:0x00c2  */
    /* JADX WARN: Code duplicated, block: B:37:0x00c5 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:38:0x00c7  */
    /* JADX WARN: Code duplicated, block: B:40:0x00cd  */
    /* JADX WARN: Code duplicated, block: B:41:0x00d8  */
    /* JADX WARN: Code duplicated, block: B:43:0x00de  */
    /* JADX WARN: Code duplicated, block: B:47:0x00f8  */
    /* JADX WARN: Code duplicated, block: B:48:0x00fe  */
    @Override // android.view.View
    public final void computeScroll() {
        int iRound;
        int[] iArr;
        boolean z2;
        int i6;
        int scrollRange;
        int overScrollMode;
        boolean zE;
        int[] iArr2;
        if (this.f1681j.isFinished()) {
            return;
        }
        this.f1681j.computeScrollOffset();
        int currY = this.f1681j.getCurrY();
        int i10 = currY - this.B;
        int height = getHeight();
        EdgeEffect edgeEffect = this.f1683l;
        EdgeEffect edgeEffect2 = this.f1682k;
        if (i10 <= 0 || zn.a.t(edgeEffect2) == 0.0f) {
            if (i10 < 0 && zn.a.t(edgeEffect) != 0.0f) {
                float f10 = height;
                iRound = Math.round(zn.a.R(edgeEffect, (i10 * 4.0f) / f10, 0.5f) * (f10 / 4.0f));
                if (iRound != i10) {
                    edgeEffect.finish();
                }
            }
            this.B = currY;
            iArr = this.f1696z;
            z2 = false;
            iArr[1] = 0;
            k(0, i10, iArr, null, 1);
            i6 = i10 - iArr[1];
            scrollRange = getScrollRange();
            if (i6 != 0) {
                int scrollY = getScrollY();
                t(i6, getScrollX(), scrollY, scrollRange);
                int scrollY2 = getScrollY() - scrollY;
                int i11 = i6 - scrollY2;
                iArr[1] = 0;
                zE = this.E.e(0, scrollY2, 0, i11, this.f1695y, 1, iArr);
                iArr2 = this.f1695y;
                if (zE) {
                    iArr2[0] = 0;
                    iArr2[1] = 0;
                }
                if (iArr2[0] >= 0 || iArr2[1] < 0) {
                    iArr2[0] = 0;
                    iArr2[1] = 0;
                }
                i6 = i11 - iArr[1];
            }
            if (i6 != 0) {
                overScrollMode = getOverScrollMode();
                if (overScrollMode != 0 || (overScrollMode == 1 && scrollRange > 0)) {
                    z2 = true;
                }
                if (z2) {
                    if (i6 < 0) {
                        if (edgeEffect2.isFinished()) {
                            edgeEffect2.onAbsorb((int) this.f1681j.getCurrVelocity());
                        }
                    } else if (edgeEffect.isFinished()) {
                        edgeEffect.onAbsorb((int) this.f1681j.getCurrVelocity());
                    }
                }
                this.f1681j.abortAnimation();
                stopNestedScroll(1);
            }
            if (!this.f1681j.isFinished()) {
                stopNestedScroll(1);
            } else {
                WeakHashMap weakHashMap = y0.f25901a;
                k0.k(this);
            }
        }
        iRound = Math.round(zn.a.R(edgeEffect2, ((-i10) * 4.0f) / height, 0.5f) * ((-height) / 4.0f));
        if (iRound != i10) {
            edgeEffect2.finish();
        }
        i10 -= iRound;
        this.B = currY;
        iArr = this.f1696z;
        z2 = false;
        iArr[1] = 0;
        k(0, i10, iArr, null, 1);
        i6 = i10 - iArr[1];
        scrollRange = getScrollRange();
        if (i6 != 0) {
            int scrollY3 = getScrollY();
            t(i6, getScrollX(), scrollY3, scrollRange);
            int scrollY4 = getScrollY() - scrollY3;
            int i12 = i6 - scrollY4;
            iArr[1] = 0;
            zE = this.E.e(0, scrollY4, 0, i12, this.f1695y, 1, iArr);
            iArr2 = this.f1695y;
            if (zE) {
                iArr2[0] = 0;
                iArr2[1] = 0;
            }
            if (iArr2[0] >= 0) {
                iArr2[0] = 0;
                iArr2[1] = 0;
            } else {
                iArr2[0] = 0;
                iArr2[1] = 0;
            }
            i6 = i12 - iArr[1];
        }
        if (i6 != 0) {
            overScrollMode = getOverScrollMode();
            if (overScrollMode != 0) {
                z2 = true;
            } else {
                z2 = true;
            }
            if (z2) {
                if (i6 < 0) {
                    if (edgeEffect2.isFinished()) {
                        edgeEffect2.onAbsorb((int) this.f1681j.getCurrVelocity());
                    }
                } else if (edgeEffect.isFinished()) {
                    edgeEffect.onAbsorb((int) this.f1681j.getCurrVelocity());
                }
            }
            this.f1681j.abortAnimation();
            stopNestedScroll(1);
        }
        if (!this.f1681j.isFinished()) {
            stopNestedScroll(1);
        } else {
            WeakHashMap weakHashMap2 = y0.f25901a;
            k0.k(this);
        }
    }

    @Override // android.view.View
    public final int computeVerticalScrollExtent() {
        return super.computeVerticalScrollExtent();
    }

    @Override // android.view.View
    public final int computeVerticalScrollOffset() {
        return Math.max(0, super.computeVerticalScrollOffset());
    }

    @Override // android.view.View
    public final int computeVerticalScrollRange() {
        int childCount = getChildCount();
        int height = (getHeight() - getPaddingBottom()) - getPaddingTop();
        if (childCount == 0) {
            return height;
        }
        View childAt = getChildAt(0);
        int bottom = childAt.getBottom() + ((FrameLayout.LayoutParams) childAt.getLayoutParams()).bottomMargin;
        int scrollY = getScrollY();
        int iMax = Math.max(0, bottom - height);
        if (scrollY < 0) {
            return bottom - scrollY;
        }
        return scrollY > iMax ? bottom + (scrollY - iMax) : bottom;
    }

    @Override // y0.u
    public final void d(View view, int i6, int i10, int i11, int i12, int i13) {
        r(i12, i13, null);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchHoverEvent(MotionEvent motionEvent) {
        int action = motionEvent.getAction();
        Context context = this.f1671b0;
        if (action == 9) {
            if (this.f1673d0) {
                int[] iArr = this.f1675e0;
                getLocationInWindow(iArr);
                int i6 = this.f1676g0;
                int i10 = this.f1672c0;
                int i11 = iArr[1];
                int i12 = i10 - i11;
                int i13 = i6 - i12;
                this.f0 = i13;
                if (i12 < 0) {
                    this.f1676g0 = i13;
                    this.f1672c0 = i11;
                }
            }
            int toolType = motionEvent.getToolType(0);
            this.O = true;
            if (!(this.L && this.M)) {
                this.O = false;
            }
            if (this.O && toolType == 2) {
                if (!(Settings.System.getInt(context.getContentResolver(), k.z(), 0) == 1)) {
                    this.O = false;
                }
            }
            if (this.O && toolType == 3) {
                this.O = false;
            }
        }
        if (!this.O) {
            return super.dispatchHoverEvent(motionEvent);
        }
        int x2 = (int) motionEvent.getX();
        int y2 = (int) motionEvent.getY();
        int childCount = getChildCount();
        int scrollRange = getScrollRange();
        if (this.P == null) {
            this.P = new f.l(this);
        }
        if (this.Q <= 0 || this.R <= 0) {
            this.Q = (int) (TypedValue.applyDimension(1, 25.0f, context.getResources().getDisplayMetrics()) + 0.5f);
            this.R = (int) (TypedValue.applyDimension(1, 25.0f, context.getResources().getDisplayMetrics()) + 0.5f);
        }
        int height = childCount != 0 ? getHeight() : 0;
        boolean z2 = motionEvent.getToolType(0) == 2;
        if ((y2 > this.Q && y2 < (height - this.R) - this.f0) || x2 <= 0 || x2 > getRight() || scrollRange == 0 || ((y2 >= 0 && y2 <= this.Q && getScrollY() <= 0 && this.f1670a0) || ((y2 >= height - this.R && y2 <= height && getScrollY() >= scrollRange && this.f1670a0) || ((z2 && motionEvent.getButtonState() == 32) || !z2 || ((KeyguardManager) context.getSystemService("keyguard")).inKeyguardRestrictedInputMode())))) {
            if (this.P.hasMessages(1)) {
                this.P.removeMessages(1);
                w(motionEvent, s.v());
            }
            if ((y2 > this.Q && y2 < height - this.R) || x2 <= 0 || x2 > getRight()) {
                this.f1670a0 = false;
            }
            if (this.N || this.W != 0) {
                w(motionEvent, s.v());
            }
            this.U = 0L;
            this.W = 0L;
            this.N = false;
            return super.dispatchHoverEvent(motionEvent);
        }
        if (!this.N) {
            this.W = System.currentTimeMillis();
        }
        if (action != 7) {
            if (action == 9) {
                this.N = true;
                if (y2 < 0 || y2 > this.Q) {
                    if (y2 >= (height - this.R) - this.f0 && y2 <= height && !this.P.hasMessages(1)) {
                        this.U = System.currentTimeMillis();
                        w(motionEvent, s.x());
                        this.S = 1;
                        this.P.sendEmptyMessage(1);
                    }
                } else if (!this.P.hasMessages(1)) {
                    this.U = System.currentTimeMillis();
                    w(motionEvent, s.y());
                    this.S = 2;
                    this.P.sendEmptyMessage(1);
                }
            } else if (action == 10) {
                if (this.P.hasMessages(1)) {
                    this.P.removeMessages(1);
                }
                w(motionEvent, s.v());
                this.U = 0L;
                this.W = 0L;
                this.f1670a0 = false;
                this.N = false;
                this.f1681j.forceFinished(true);
                return super.dispatchHoverEvent(motionEvent);
            }
        } else {
            if (!this.N) {
                this.N = true;
                motionEvent.setAction(10);
                return super.dispatchHoverEvent(motionEvent);
            }
            if (y2 < 0 || y2 > this.Q) {
                if (y2 >= (height - this.R) - this.f0 && y2 <= height && !this.P.hasMessages(1)) {
                    this.U = System.currentTimeMillis();
                    if (!this.f1670a0 || this.S == 2) {
                        w(motionEvent, s.x());
                    }
                    this.S = 1;
                    this.P.sendEmptyMessage(1);
                }
            } else if (!this.P.hasMessages(1)) {
                this.U = System.currentTimeMillis();
                if (!this.f1670a0 || this.S == 1) {
                    w(motionEvent, s.y());
                }
                this.S = 2;
                this.P.sendEmptyMessage(1);
            }
        }
        return true;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        return super.dispatchKeyEvent(keyEvent) || m(keyEvent);
    }

    @Override // android.view.View
    public final boolean dispatchNestedFling(float f10, float f11, boolean z2) {
        return this.E.a(f10, f11, z2);
    }

    @Override // android.view.View
    public final boolean dispatchNestedPreFling(float f10, float f11) {
        return this.E.b(f10, f11);
    }

    @Override // android.view.View
    public final boolean dispatchNestedPreScroll(int i6, int i10, int[] iArr, int[] iArr2) {
        return k(i6, i10, iArr, iArr2, 0);
    }

    @Override // android.view.View
    public final boolean dispatchNestedScroll(int i6, int i10, int i11, int i12, int[] iArr) {
        return this.E.e(i6, i10, i11, i12, iArr, 0, null);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        int i6;
        int x2 = (int) motionEvent.getX();
        int y2 = (int) motionEvent.getY();
        int childCount = getChildCount();
        int scrollRange = getScrollRange();
        if (this.P == null) {
            this.P = new f.l(this);
        }
        int i10 = 1;
        if (this.Q <= 0 || this.R <= 0) {
            Context context = this.f1671b0;
            this.Q = (int) (TypedValue.applyDimension(1, 25.0f, context.getResources().getDisplayMetrics()) + 0.5f);
            this.R = (int) (TypedValue.applyDimension(1, 25.0f, context.getResources().getDisplayMetrics()) + 0.5f);
        }
        int height = childCount != 0 ? getHeight() : 0;
        boolean z2 = motionEvent.getToolType(0) == 2;
        int action = motionEvent.getAction();
        Rect rect = this.J;
        if (action != 0) {
            if (action != 1) {
                if (action != 2) {
                    if (action == 3 && this.I && this.K != 0) {
                        int[] iArr = StateSet.NOTHING;
                        throw null;
                    }
                } else if (this.I && this.K == 2) {
                    if (rect.contains(x2, y2)) {
                        return true;
                    }
                    this.K = 1;
                    int[] iArr2 = StateSet.NOTHING;
                    throw null;
                }
            } else if (this.I && this.K == 2) {
                if (canScrollVertically(-1)) {
                    post(new i(this, i10));
                    postDelayed(this.f1678h0, 150L);
                }
                this.K = 1;
                int[] iArr3 = StateSet.NOTHING;
                throw null;
            }
        } else if (this.I && this.K != 2 && rect.contains(x2, y2)) {
            setupGoToTop(2);
            throw null;
        }
        if ((y2 > this.Q && y2 < height - this.R) || scrollRange == 0 || !z2 || motionEvent.getButtonState() != 32) {
            if (this.P.hasMessages(1)) {
                this.P.removeMessages(1);
            }
            this.U = 0L;
            this.W = 0L;
            this.N = false;
            this.f1670a0 = false;
            return super.dispatchTouchEvent(motionEvent);
        }
        if (!this.N) {
            this.W = System.currentTimeMillis();
        }
        switch (action) {
            case 211:
                if (this.I && this.K != 2 && rect.contains(x2, y2)) {
                    setupGoToTop(2);
                    throw null;
                }
                break;
            case 212:
                if (!this.I || this.K != 2) {
                    if (this.P.hasMessages(1)) {
                        this.P.removeMessages(1);
                    }
                    this.U = 0L;
                    this.W = 0L;
                    this.f1670a0 = false;
                    this.N = false;
                    return super.dispatchTouchEvent(motionEvent);
                }
                Log.d("NestedScrollView", "pen up false GOTOTOP");
                if (canScrollVertically(-1)) {
                    i6 = 0;
                    x(0 - getScrollX(), 0 - getScrollY(), AppTransitionParams.TransitionParams.CLOSING_TRANSITION_DURATION_MS);
                    this.f1682k.onAbsorb(10000);
                    invalidate();
                } else {
                    i6 = 0;
                }
                setupGoToTop(i6);
                int[] iArr4 = StateSet.NOTHING;
                throw null;
            case 213:
                if (this.I && this.K == 2 && !rect.contains(x2, y2)) {
                    this.K = 1;
                    int[] iArr5 = StateSet.NOTHING;
                    throw null;
                }
                break;
        }
        return super.dispatchTouchEvent(motionEvent);
    }

    @Override // android.view.View
    public final void draw(Canvas canvas) {
        int paddingLeft;
        super.draw(canvas);
        int scrollY = getScrollY();
        EdgeEffect edgeEffect = this.f1682k;
        int paddingLeft2 = 0;
        if (!edgeEffect.isFinished()) {
            int iSave = canvas.save();
            int width = getWidth();
            int height = getHeight();
            int iMin = Math.min(0, scrollY);
            if (c1.k.a(this)) {
                width -= getPaddingRight() + getPaddingLeft();
                paddingLeft = getPaddingLeft() + 0;
            } else {
                paddingLeft = 0;
            }
            if (c1.k.a(this)) {
                height -= getPaddingBottom() + getPaddingTop();
                iMin += getPaddingTop();
            }
            canvas.translate(paddingLeft, iMin);
            edgeEffect.setSize(width, height);
            if (edgeEffect.draw(canvas)) {
                WeakHashMap weakHashMap = y0.f25901a;
                k0.k(this);
            }
            canvas.restoreToCount(iSave);
        }
        EdgeEffect edgeEffect2 = this.f1683l;
        if (edgeEffect2.isFinished()) {
            return;
        }
        int iSave2 = canvas.save();
        int width2 = getWidth();
        int height2 = getHeight();
        int iMax = Math.max(getScrollRange(), scrollY) + height2;
        if (c1.k.a(this)) {
            width2 -= getPaddingRight() + getPaddingLeft();
            paddingLeft2 = 0 + getPaddingLeft();
        }
        if (c1.k.a(this)) {
            height2 -= getPaddingBottom() + getPaddingTop();
            iMax -= getPaddingBottom();
        }
        canvas.translate(paddingLeft2 - width2, iMax);
        canvas.rotate(180.0f, width2, 0.0f);
        edgeEffect2.setSize(width2, height2);
        if (edgeEffect2.draw(canvas)) {
            WeakHashMap weakHashMap2 = y0.f25901a;
            k0.k(this);
        }
        canvas.restoreToCount(iSave2);
    }

    @Override // y0.u
    public final boolean e(View view, View view2, int i6, int i10) {
        return (i6 & 2) != 0;
    }

    @Override // y0.u
    public final void f(View view, View view2, int i6, int i10) {
        w wVar = this.D;
        if (i10 == 1) {
            wVar.f25895b = i6;
        } else {
            wVar.f25894a = i6;
        }
        y(2, i10);
    }

    @Override // y0.u
    public final void g(View view, int i6, int i10, int[] iArr, int i11) {
        k(i6, i10, iArr, null, i11);
    }

    @Override // android.view.View
    public float getBottomFadingEdgeStrength() {
        if (getChildCount() == 0) {
            return 0.0f;
        }
        View childAt = getChildAt(0);
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) childAt.getLayoutParams();
        int verticalFadingEdgeLength = getVerticalFadingEdgeLength();
        int bottom = ((childAt.getBottom() + layoutParams.bottomMargin) - getScrollY()) - (getHeight() - getPaddingBottom());
        if (bottom < verticalFadingEdgeLength) {
            return bottom / verticalFadingEdgeLength;
        }
        return 1.0f;
    }

    public int getMaxScrollAmount() {
        return (int) (getHeight() * 0.5f);
    }

    @Override // android.view.ViewGroup
    public int getNestedScrollAxes() {
        w wVar = this.D;
        return wVar.f25895b | wVar.f25894a;
    }

    public int getScrollRange() {
        if (getChildCount() <= 0) {
            return 0;
        }
        View childAt = getChildAt(0);
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) childAt.getLayoutParams();
        return Math.max(0, ((childAt.getHeight() + layoutParams.topMargin) + layoutParams.bottomMargin) - ((getHeight() - getPaddingTop()) - getPaddingBottom()));
    }

    @Override // android.view.View
    public float getTopFadingEdgeStrength() {
        if (getChildCount() == 0) {
            return 0.0f;
        }
        int verticalFadingEdgeLength = getVerticalFadingEdgeLength();
        int scrollY = getScrollY();
        if (scrollY < verticalFadingEdgeLength) {
            return scrollY / verticalFadingEdgeLength;
        }
        return 1.0f;
    }

    public final boolean h(int i6) {
        View viewFindFocus = findFocus();
        if (viewFindFocus == this) {
            viewFindFocus = null;
        }
        View viewFindNextFocus = FocusFinder.getInstance().findNextFocus(this, viewFindFocus, i6);
        int maxScrollAmount = getMaxScrollAmount();
        if (viewFindNextFocus == null || !q(maxScrollAmount, viewFindNextFocus, getHeight())) {
            if (i6 == 33 && getScrollY() < maxScrollAmount) {
                maxScrollAmount = getScrollY();
            } else if (i6 == 130 && getChildCount() > 0) {
                View childAt = getChildAt(0);
                maxScrollAmount = Math.min((childAt.getBottom() + ((FrameLayout.LayoutParams) childAt.getLayoutParams()).bottomMargin) - ((getHeight() + getScrollY()) - getPaddingBottom()), maxScrollAmount);
            }
            if (maxScrollAmount == 0) {
                return false;
            }
            if (i6 != 130) {
                maxScrollAmount = -maxScrollAmount;
            }
            l(maxScrollAmount);
        } else {
            Rect rect = this.f1679i;
            viewFindNextFocus.getDrawingRect(rect);
            offsetDescendantRectToMyCoords(viewFindNextFocus, rect);
            int iJ = j(rect);
            this.B = getScrollY();
            l(iJ);
            viewFindNextFocus.requestFocus(i6);
        }
        if (viewFindFocus != null && viewFindFocus.isFocused() && (!q(0, viewFindFocus, getHeight()))) {
            int descendantFocusability = getDescendantFocusability();
            setDescendantFocusability(AppTransitionParams.TransitionParams.FLAG_WIDGET_BACKGROUND);
            requestFocus();
            setDescendantFocusability(descendantFocusability);
        }
        return true;
    }

    @Override // android.view.View
    public final boolean hasNestedScrollingParent() {
        return this.E.g(0);
    }

    public final boolean i() {
        int overScrollMode = getOverScrollMode();
        if (overScrollMode != 0) {
            return overScrollMode == 1 && getScrollRange() > 0;
        }
        return true;
    }

    @Override // android.view.View
    public final boolean isNestedScrollingEnabled() {
        return this.E.f25891d;
    }

    public final int j(Rect rect) {
        if (getChildCount() == 0) {
            return 0;
        }
        int height = getHeight();
        int scrollY = getScrollY();
        int i6 = scrollY + height;
        int verticalFadingEdgeLength = getVerticalFadingEdgeLength();
        if (rect.top > 0) {
            scrollY += verticalFadingEdgeLength;
        }
        View childAt = getChildAt(0);
        FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) childAt.getLayoutParams();
        int i10 = rect.bottom < (childAt.getHeight() + layoutParams.topMargin) + layoutParams.bottomMargin ? i6 - verticalFadingEdgeLength : i6;
        int i11 = rect.bottom;
        if (i11 > i10 && rect.top > scrollY) {
            return Math.min((rect.height() > height ? rect.top - scrollY : rect.bottom - i10) + 0, (childAt.getBottom() + layoutParams.bottomMargin) - i6);
        }
        if (rect.top >= scrollY || i11 >= i10) {
            return 0;
        }
        return Math.max(rect.height() > height ? 0 - (i10 - rect.bottom) : 0 - (scrollY - rect.top), -getScrollY());
    }

    public final boolean k(int i6, int i10, int[] iArr, int[] iArr2, int i11) {
        return this.E.c(i6, i10, iArr, iArr2, i11);
    }

    public final void l(int i6) {
        if (i6 != 0) {
            if (this.f1691t) {
                x(0, i6, AppTransitionParams.TransitionParams.CLOSING_TRANSITION_DURATION_MS);
            } else {
                scrollBy(0, i6);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0033  */
    public final boolean m(KeyEvent keyEvent) {
        boolean z2;
        Rect rect = this.f1679i;
        rect.setEmpty();
        if (getChildCount() > 0) {
            View childAt = getChildAt(0);
            FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) childAt.getLayoutParams();
            if (childAt.getHeight() + layoutParams.topMargin + layoutParams.bottomMargin > (getHeight() - getPaddingTop()) - getPaddingBottom()) {
                z2 = true;
            } else {
                z2 = false;
            }
        } else {
            z2 = false;
        }
        if (!z2) {
            if (!isFocused() || keyEvent.getKeyCode() == 4) {
                return false;
            }
            View viewFindFocus = findFocus();
            if (viewFindFocus == this) {
                viewFindFocus = null;
            }
            View viewFindNextFocus = FocusFinder.getInstance().findNextFocus(this, viewFindFocus, 130);
            return (viewFindNextFocus == null || viewFindNextFocus == this || !viewFindNextFocus.requestFocus(130)) ? false : true;
        }
        if (keyEvent.getAction() != 0) {
            return false;
        }
        int keyCode = keyEvent.getKeyCode();
        if (keyCode == 19) {
            return !keyEvent.isAltPressed() ? h(33) : o(33);
        }
        if (keyCode == 20) {
            return !keyEvent.isAltPressed() ? h(130) : o(130);
        }
        if (keyCode != 62) {
            return false;
        }
        int i6 = keyEvent.isShiftPressed() ? 33 : 130;
        boolean z3 = i6 == 130;
        int height = getHeight();
        if (z3) {
            rect.top = getScrollY() + height;
            int childCount = getChildCount();
            if (childCount > 0) {
                View childAt2 = getChildAt(childCount - 1);
                int paddingBottom = getPaddingBottom() + childAt2.getBottom() + ((FrameLayout.LayoutParams) childAt2.getLayoutParams()).bottomMargin;
                if (rect.top + height > paddingBottom) {
                    rect.top = paddingBottom - height;
                }
            }
        } else {
            int scrollY = getScrollY() - height;
            rect.top = scrollY;
            if (scrollY < 0) {
                rect.top = 0;
            }
        }
        int i10 = rect.top;
        int i11 = height + i10;
        rect.bottom = i11;
        u(i6, i10, i11);
        return false;
    }

    @Override // android.view.ViewGroup
    public final void measureChild(View view, int i6, int i10) {
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        view.measure(ViewGroup.getChildMeasureSpec(i6, getPaddingRight() + getPaddingLeft(), layoutParams.width), View.MeasureSpec.makeMeasureSpec(0, 0));
    }

    @Override // android.view.ViewGroup
    public final void measureChildWithMargins(View view, int i6, int i10, int i11, int i12) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
        view.measure(ViewGroup.getChildMeasureSpec(i6, getPaddingRight() + getPaddingLeft() + marginLayoutParams.leftMargin + marginLayoutParams.rightMargin + i10, marginLayoutParams.width), View.MeasureSpec.makeMeasureSpec(marginLayoutParams.topMargin + marginLayoutParams.bottomMargin, 0));
    }

    public final void n(int i6) {
        if (getChildCount() > 0) {
            this.f1681j.fling(getScrollX(), getScrollY(), 0, i6, 0, 0, Integer.MIN_VALUE, Integer.MAX_VALUE, 0, 0);
            y(2, 1);
            this.B = getScrollY();
            WeakHashMap weakHashMap = y0.f25901a;
            k0.k(this);
        }
    }

    public final boolean o(int i6) {
        int childCount;
        boolean z2 = i6 == 130;
        int height = getHeight();
        Rect rect = this.f1679i;
        rect.top = 0;
        rect.bottom = height;
        if (z2 && (childCount = getChildCount()) > 0) {
            View childAt = getChildAt(childCount - 1);
            rect.bottom = getPaddingBottom() + childAt.getBottom() + ((FrameLayout.LayoutParams) childAt.getLayoutParams()).bottomMargin;
            rect.top = rect.bottom - height;
        }
        return u(i6, rect.top, rect.bottom);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.f1686o = false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.view.View
    public final boolean onGenericMotionEvent(MotionEvent motionEvent) {
        float axisValue;
        boolean z2;
        int i6 = 0;
        if (motionEvent.getAction() == 8 && !this.f1688q) {
            if (tm.a.U(motionEvent, 2)) {
                axisValue = motionEvent.getAxisValue(9);
            } else {
                axisValue = tm.a.U(motionEvent, AppTransitionParams.TransitionParams.FLAG_WIDGET_WINDOW) ? motionEvent.getAxisValue(26) : 0.0f;
            }
            if (axisValue != 0.0f) {
                int verticalScrollFactorCompat = (int) (axisValue * getVerticalScrollFactorCompat());
                int scrollRange = getScrollRange();
                int scrollY = getScrollY();
                int i10 = scrollY - verticalScrollFactorCompat;
                if (i10 < 0) {
                    if (i() && !tm.a.U(motionEvent, 8194)) {
                        float height = (-i10) / getHeight();
                        EdgeEffect edgeEffect = this.f1682k;
                        zn.a.R(edgeEffect, height, 0.5f);
                        edgeEffect.onRelease();
                        invalidate();
                        z2 = 1;
                    } else {
                        z2 = 0;
                    }
                } else if (i10 > scrollRange) {
                    if (i() && !tm.a.U(motionEvent, 8194)) {
                        float height2 = (i10 - scrollRange) / getHeight();
                        EdgeEffect edgeEffect2 = this.f1683l;
                        zn.a.R(edgeEffect2, height2, 0.5f);
                        edgeEffect2.onRelease();
                        invalidate();
                        i6 = 1;
                    }
                    z2 = i6;
                    i6 = scrollRange;
                } else {
                    z2 = 0;
                    i6 = i10;
                }
                if (i6 == scrollY) {
                    return z2;
                }
                super.scrollTo(getScrollX(), i6);
                y(i6, 1);
                if (!k(0, i6, null, null, 1)) {
                    super.scrollTo(getScrollX(), i6);
                }
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Code duplicated, block: B:34:0x0083  */
    /* JADX WARN: Code duplicated, block: B:36:0x008b  */
    /* JADX WARN: Code duplicated, block: B:39:0x00a7  */
    /* JADX WARN: Code duplicated, block: B:52:0x00e5  */
    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        boolean z2;
        VelocityTracker velocityTracker;
        int action = motionEvent.getAction();
        boolean z3 = true;
        if (action == 2 && this.f1688q) {
            return true;
        }
        int i6 = action & ScoverState.TYPE_NFC_SMART_COVER;
        if (i6 == 0) {
            int y2 = (int) motionEvent.getY();
            int x2 = (int) motionEvent.getX();
            if (getChildCount() > 0) {
                int scrollY = getScrollY();
                View childAt = getChildAt(0);
                if (y2 < childAt.getTop() - scrollY || y2 >= childAt.getBottom() - scrollY || x2 < childAt.getLeft() || x2 >= childAt.getRight()) {
                    z2 = false;
                } else {
                    z2 = true;
                }
            } else {
                z2 = false;
            }
            if (z2) {
                this.f1684m = y2;
                this.f1694x = motionEvent.getPointerId(0);
                VelocityTracker velocityTracker2 = this.f1689r;
                if (velocityTracker2 == null) {
                    this.f1689r = VelocityTracker.obtain();
                } else {
                    velocityTracker2.clear();
                }
                this.f1689r.addMovement(motionEvent);
                this.f1681j.computeScrollOffset();
                if (!z(motionEvent) && this.f1681j.isFinished()) {
                    z3 = false;
                }
                this.f1688q = z3;
                y(2, 0);
            } else {
                if (!z(motionEvent) && this.f1681j.isFinished()) {
                    z3 = false;
                }
                this.f1688q = z3;
                VelocityTracker velocityTracker3 = this.f1689r;
                if (velocityTracker3 != null) {
                    velocityTracker3.recycle();
                    this.f1689r = null;
                }
            }
        } else if (i6 == 1) {
            this.f1688q = false;
            this.f1694x = -1;
            velocityTracker = this.f1689r;
            if (velocityTracker != null) {
                velocityTracker.recycle();
                this.f1689r = null;
            }
            if (this.f1681j.springBack(getScrollX(), getScrollY(), 0, 0, 0, getScrollRange())) {
                WeakHashMap weakHashMap = y0.f25901a;
                k0.k(this);
            }
            stopNestedScroll(0);
        } else if (i6 == 2) {
            int i10 = this.f1694x;
            if (i10 != -1) {
                int iFindPointerIndex = motionEvent.findPointerIndex(i10);
                if (iFindPointerIndex == -1) {
                    Log.e("NestedScrollView", "Invalid pointerId=" + i10 + " in onInterceptTouchEvent");
                } else {
                    int y10 = (int) motionEvent.getY(iFindPointerIndex);
                    if (Math.abs(y10 - this.f1684m) > this.f1692u && (2 & getNestedScrollAxes()) == 0) {
                        this.f1688q = true;
                        this.f1684m = y10;
                        if (this.f1689r == null) {
                            this.f1689r = VelocityTracker.obtain();
                        }
                        this.f1689r.addMovement(motionEvent);
                        this.A = 0;
                        ViewParent parent = getParent();
                        if (parent != null) {
                            parent.requestDisallowInterceptTouchEvent(true);
                        }
                    }
                }
            }
        } else if (i6 == 3) {
            this.f1688q = false;
            this.f1694x = -1;
            velocityTracker = this.f1689r;
            if (velocityTracker != null) {
                velocityTracker.recycle();
                this.f1689r = null;
            }
            if (this.f1681j.springBack(getScrollX(), getScrollY(), 0, 0, 0, getScrollRange())) {
                WeakHashMap weakHashMap2 = y0.f25901a;
                k0.k(this);
            }
            stopNestedScroll(0);
        } else if (i6 == 6) {
            s(motionEvent);
        }
        return this.f1688q;
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        boolean z3;
        int measuredHeight;
        super.onLayout(z2, i6, i10, i11, i12);
        this.f1685n = false;
        View view = this.f1687p;
        if (view != null && p(view, this)) {
            View view2 = this.f1687p;
            Rect rect = this.f1679i;
            view2.getDrawingRect(rect);
            offsetDescendantRectToMyCoords(view2, rect);
            int iJ = j(rect);
            if (iJ != 0) {
                scrollBy(0, iJ);
            }
        }
        this.f1687p = null;
        if (z2) {
            getResources().getDimensionPixelOffset(com.sec.android.app.launcher.R.dimen.sesl_nestedscrollview_overlay_feature_hidden_height);
        }
        if (!this.f1686o) {
            if (this.C != null) {
                scrollTo(getScrollX(), this.C.f3948e);
                this.C = null;
            }
            if (getChildCount() > 0) {
                View childAt = getChildAt(0);
                FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) childAt.getLayoutParams();
                measuredHeight = childAt.getMeasuredHeight() + layoutParams.topMargin + layoutParams.bottomMargin;
            } else {
                measuredHeight = 0;
            }
            int paddingTop = ((i12 - i10) - getPaddingTop()) - getPaddingBottom();
            int scrollY = getScrollY();
            int i13 = (paddingTop >= measuredHeight || scrollY < 0) ? 0 : paddingTop + scrollY > measuredHeight ? measuredHeight - paddingTop : scrollY;
            if (i13 != scrollY) {
                scrollTo(getScrollX(), i13);
            }
        }
        scrollTo(getScrollX(), getScrollY());
        this.f1686o = true;
        if (z2) {
            if (computeHorizontalScrollRange() > computeHorizontalScrollExtent()) {
                return;
            }
            this.f1673d0 = false;
            for (ViewParent parent = getParent(); parent != null && (parent instanceof ViewGroup); parent = parent.getParent()) {
                if (parent instanceof u) {
                    Class<?> superclass = parent.getClass();
                    while (true) {
                        if (superclass == null) {
                            z3 = false;
                            break;
                        } else {
                            if (superclass.getSimpleName().equals("CoordinatorLayout")) {
                                z3 = true;
                                break;
                            }
                            superclass = superclass.getSuperclass();
                        }
                    }
                    if (z3) {
                        ViewGroup viewGroup = (ViewGroup) parent;
                        int[] iArr = this.f1675e0;
                        viewGroup.getLocationInWindow(iArr);
                        int height = viewGroup.getHeight() + iArr[1];
                        getLocationInWindow(iArr);
                        this.f1672c0 = iArr[1];
                        int height2 = getHeight() - (height - this.f1672c0);
                        this.f0 = height2;
                        if (height2 < 0) {
                            this.f0 = 0;
                        }
                        this.f1676g0 = this.f0;
                        this.f1673d0 = true;
                        break;
                    }
                }
            }
            if (this.f1673d0) {
                return;
            }
            this.f1672c0 = 0;
            this.f0 = 0;
            this.f1676g0 = 0;
        }
    }

    @Override // android.widget.FrameLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        super.onMeasure(i6, i10);
        if (this.f1690s && View.MeasureSpec.getMode(i10) != 0 && getChildCount() > 0) {
            View childAt = getChildAt(0);
            FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) childAt.getLayoutParams();
            int measuredHeight = childAt.getMeasuredHeight();
            int measuredHeight2 = (((getMeasuredHeight() - getPaddingTop()) - getPaddingBottom()) - layoutParams.topMargin) - layoutParams.bottomMargin;
            if (measuredHeight < measuredHeight2) {
                childAt.measure(ViewGroup.getChildMeasureSpec(i6, getPaddingRight() + getPaddingLeft() + layoutParams.leftMargin + layoutParams.rightMargin, layoutParams.width), View.MeasureSpec.makeMeasureSpec(measuredHeight2, 1073741824));
            }
        }
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final boolean onNestedFling(View view, float f10, float f11, boolean z2) {
        if (z2) {
            return false;
        }
        dispatchNestedFling(0.0f, f11, true);
        n((int) f11);
        return true;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final boolean onNestedPreFling(View view, float f10, float f11) {
        return dispatchNestedPreFling(f10, f11);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void onNestedPreScroll(View view, int i6, int i10, int[] iArr) {
        g(view, i6, i10, iArr, 0);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void onNestedScroll(View view, int i6, int i10, int i11, int i12) {
        r(i12, 0, null);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void onNestedScrollAccepted(View view, View view2, int i6) {
        f(view, view2, i6, 0);
    }

    @Override // android.view.View
    public final void onOverScrolled(int i6, int i10, boolean z2, boolean z3) {
        super.scrollTo(i6, i10);
    }

    @Override // android.view.ViewGroup
    public final boolean onRequestFocusInDescendants(int i6, Rect rect) {
        if (i6 == 2) {
            i6 = 130;
        } else if (i6 == 1) {
            i6 = 33;
        }
        View viewFindNextFocus = rect == null ? FocusFinder.getInstance().findNextFocus(this, null, i6) : FocusFinder.getInstance().findNextFocusFromRect(this, rect, i6);
        if (viewFindNextFocus == null || (!q(0, viewFindNextFocus, getHeight()))) {
            return false;
        }
        return viewFindNextFocus.requestFocus(i6, rect);
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof m)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        m mVar = (m) parcelable;
        super.onRestoreInstanceState(mVar.getSuperState());
        this.C = mVar;
        requestLayout();
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        m mVar = new m(super.onSaveInstanceState());
        mVar.f3948e = getScrollY();
        return mVar;
    }

    @Override // android.view.View
    public final void onScrollChanged(int i6, int i10, int i11, int i12) {
        super.onScrollChanged(i6, i10, i11, i12);
        i();
        l lVar = this.G;
        if (lVar != null) {
            g gVar = (g) lVar;
            n.d(this, (View) gVar.f11185h, (View) gVar.f11186i);
        }
    }

    @Override // android.view.View
    public void onSizeChanged(int i6, int i10, int i11, int i12) {
        super.onSizeChanged(i6, i10, i11, i12);
        View viewFindFocus = findFocus();
        if (viewFindFocus == null || this == viewFindFocus || !q(0, viewFindFocus, i12)) {
            return;
        }
        Rect rect = this.f1679i;
        viewFindFocus.getDrawingRect(rect);
        offsetDescendantRectToMyCoords(viewFindFocus, rect);
        l(j(rect));
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final boolean onStartNestedScroll(View view, View view2, int i6) {
        return e(view, view2, i6, 0);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void onStopNestedScroll(View view) {
        b(0, view);
    }

    /* JADX WARN: Code duplicated, block: B:115:0x0277  */
    /* JADX WARN: Code duplicated, block: B:117:0x027f  */
    /* JADX WARN: Code duplicated, block: B:49:0x0121  */
    /* JADX WARN: Code duplicated, block: B:56:0x0137  */
    /* JADX WARN: Code duplicated, block: B:59:0x013e  */
    /* JADX WARN: Code duplicated, block: B:60:0x0142  */
    /* JADX WARN: Code duplicated, block: B:63:0x014b  */
    /* JADX WARN: Code duplicated, block: B:65:0x015f  */
    /* JADX WARN: Code duplicated, block: B:72:0x0186  */
    /* JADX WARN: Code duplicated, block: B:78:0x019b  */
    /* JADX WARN: Code duplicated, block: B:81:0x01c7  */
    /* JADX WARN: Code duplicated, block: B:83:0x01cd  */
    /* JADX WARN: Code duplicated, block: B:85:0x01e8  */
    /* JADX WARN: Code duplicated, block: B:86:0x01ec A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:87:0x01ee  */
    /* JADX WARN: Code duplicated, block: B:89:0x020c  */
    /* JADX WARN: Code duplicated, block: B:95:0x0222  */
    /* JADX WARN: Code duplicated, block: B:97:0x0225  */
    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        ViewParent parent;
        boolean z2;
        int i6;
        float f10;
        float fR;
        int iRound;
        int i10;
        int i11;
        boolean zK;
        int[] iArr;
        int[] iArr2;
        int i12;
        int scrollY;
        int scrollRange;
        int overScrollMode;
        boolean z3;
        boolean z9;
        boolean z10;
        int i13;
        int i14;
        ViewParent parent2;
        if (this.f1689r == null) {
            this.f1689r = VelocityTracker.obtain();
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.A = 0;
        }
        MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
        float f11 = 0.0f;
        motionEventObtain.offsetLocation(0.0f, this.A);
        if (actionMasked != 0) {
            EdgeEffect edgeEffect = this.f1682k;
            EdgeEffect edgeEffect2 = this.f1683l;
            if (actionMasked == 1) {
                VelocityTracker velocityTracker = this.f1689r;
                velocityTracker.computeCurrentVelocity(1000, this.w);
                int yVelocity = (int) velocityTracker.getYVelocity(this.f1694x);
                if (Math.abs(yVelocity) >= this.f1693v) {
                    if (zn.a.t(edgeEffect) == 0.0f) {
                        if (zn.a.t(edgeEffect2) != 0.0f) {
                            int i15 = -yVelocity;
                            if (v(edgeEffect2, i15)) {
                                edgeEffect2.onAbsorb(i15);
                            } else {
                                n(i15);
                            }
                        } else {
                            z2 = false;
                        }
                        if (!z2) {
                            i6 = -yVelocity;
                            f10 = i6;
                            if (!dispatchNestedPreFling(0.0f, f10)) {
                                dispatchNestedFling(0.0f, f10, true);
                                n(i6);
                            }
                        }
                    } else if (v(edgeEffect, yVelocity)) {
                        edgeEffect.onAbsorb(yVelocity);
                    } else {
                        n(-yVelocity);
                    }
                    z2 = true;
                    if (!z2) {
                        i6 = -yVelocity;
                        f10 = i6;
                        if (!dispatchNestedPreFling(0.0f, f10)) {
                            dispatchNestedFling(0.0f, f10, true);
                            n(i6);
                        }
                    }
                } else if (this.f1681j.springBack(getScrollX(), getScrollY(), 0, 0, 0, getScrollRange())) {
                    WeakHashMap weakHashMap = y0.f25901a;
                    k0.k(this);
                }
                this.f1694x = -1;
                this.f1688q = false;
                VelocityTracker velocityTracker2 = this.f1689r;
                if (velocityTracker2 != null) {
                    velocityTracker2.recycle();
                    this.f1689r = null;
                }
                stopNestedScroll(0);
                edgeEffect.onRelease();
                edgeEffect2.onRelease();
            } else if (actionMasked == 2) {
                int iFindPointerIndex = motionEvent.findPointerIndex(this.f1694x);
                if (iFindPointerIndex == -1) {
                    Log.e("NestedScrollView", "Invalid pointerId=" + this.f1694x + " in onTouchEvent");
                } else {
                    int y2 = (int) motionEvent.getY(iFindPointerIndex);
                    int i16 = this.f1684m - y2;
                    float x2 = motionEvent.getX(iFindPointerIndex) / getWidth();
                    float height = i16 / getHeight();
                    if (zn.a.t(edgeEffect) != 0.0f) {
                        fR = -zn.a.R(edgeEffect, -height, x2);
                        if (zn.a.t(edgeEffect) == 0.0f) {
                            edgeEffect.onRelease();
                        }
                    } else if (zn.a.t(edgeEffect2) != 0.0f) {
                        fR = zn.a.R(edgeEffect2, height, 1.0f - x2);
                        if (zn.a.t(edgeEffect2) == 0.0f) {
                            edgeEffect2.onRelease();
                        }
                    } else {
                        iRound = Math.round(f11 * getHeight());
                        if (iRound != 0) {
                            invalidate();
                        }
                        i10 = i16 - iRound;
                        if (!this.f1688q && Math.abs(i10) > this.f1692u) {
                            parent2 = getParent();
                            if (parent2 != null) {
                                parent2.requestDisallowInterceptTouchEvent(true);
                            }
                            this.f1688q = true;
                            if (i10 > 0) {
                                i10 -= this.f1692u;
                            } else {
                                i10 += this.f1692u;
                            }
                        }
                        i11 = i10;
                        if (this.f1688q) {
                            zK = k(0, i11, this.f1696z, this.f1695y, 0);
                            iArr = this.f1696z;
                            iArr2 = this.f1695y;
                            if (zK) {
                                i11 -= iArr[1];
                                this.A += iArr2[1];
                            }
                            i12 = i11;
                            this.f1684m = y2 - iArr2[1];
                            scrollY = getScrollY();
                            scrollRange = getScrollRange();
                            overScrollMode = getOverScrollMode();
                            if (overScrollMode != 0 || (overScrollMode == 1 && scrollRange > 0)) {
                                z3 = true;
                            } else {
                                z3 = false;
                            }
                            if (t(i12, 0, getScrollY(), scrollRange) || this.E.g(0)) {
                                z9 = false;
                            } else {
                                z9 = true;
                            }
                            int scrollY2 = getScrollY() - scrollY;
                            iArr[1] = 0;
                            this.E.e(0, scrollY2, 0, i12 - scrollY2, this.f1695y, 0, iArr);
                            int i17 = this.f1684m;
                            int i18 = iArr2[1];
                            this.f1684m = i17 - i18;
                            this.A += i18;
                            if (z3) {
                                i13 = i12 - iArr[1];
                                i14 = scrollY + i13;
                                if (i14 < 0) {
                                    zn.a.R(edgeEffect, (-i13) / getHeight(), motionEvent.getX(iFindPointerIndex) / getWidth());
                                    if (!edgeEffect2.isFinished()) {
                                        edgeEffect2.onRelease();
                                    }
                                } else if (i14 > scrollRange) {
                                    zn.a.R(edgeEffect2, i13 / getHeight(), 1.0f - (motionEvent.getX(iFindPointerIndex) / getWidth()));
                                    if (!edgeEffect.isFinished()) {
                                        edgeEffect.onRelease();
                                    }
                                }
                                if (edgeEffect.isFinished() || !edgeEffect2.isFinished()) {
                                    WeakHashMap weakHashMap2 = y0.f25901a;
                                    k0.k(this);
                                    z10 = false;
                                } else {
                                    z10 = z9;
                                }
                            } else {
                                z10 = z9;
                            }
                            if (z10) {
                                this.f1689r.clear();
                            }
                        }
                    }
                    f11 = fR;
                    iRound = Math.round(f11 * getHeight());
                    if (iRound != 0) {
                        invalidate();
                    }
                    i10 = i16 - iRound;
                    if (!this.f1688q) {
                        parent2 = getParent();
                        if (parent2 != null) {
                            parent2.requestDisallowInterceptTouchEvent(true);
                        }
                        this.f1688q = true;
                        if (i10 > 0) {
                            i10 -= this.f1692u;
                        } else {
                            i10 += this.f1692u;
                        }
                    }
                    i11 = i10;
                    if (this.f1688q) {
                        zK = k(0, i11, this.f1696z, this.f1695y, 0);
                        iArr = this.f1696z;
                        iArr2 = this.f1695y;
                        if (zK) {
                            i11 -= iArr[1];
                            this.A += iArr2[1];
                        }
                        i12 = i11;
                        this.f1684m = y2 - iArr2[1];
                        scrollY = getScrollY();
                        scrollRange = getScrollRange();
                        overScrollMode = getOverScrollMode();
                        if (overScrollMode != 0) {
                            z3 = true;
                        } else {
                            z3 = true;
                        }
                        if (t(i12, 0, getScrollY(), scrollRange)) {
                            z9 = false;
                        } else {
                            z9 = false;
                        }
                        int scrollY3 = getScrollY() - scrollY;
                        iArr[1] = 0;
                        this.E.e(0, scrollY3, 0, i12 - scrollY3, this.f1695y, 0, iArr);
                        int i19 = this.f1684m;
                        int i110 = iArr2[1];
                        this.f1684m = i19 - i110;
                        this.A += i110;
                        if (z3) {
                            z10 = z9;
                        } else {
                            i13 = i12 - iArr[1];
                            i14 = scrollY + i13;
                            if (i14 < 0) {
                                zn.a.R(edgeEffect, (-i13) / getHeight(), motionEvent.getX(iFindPointerIndex) / getWidth());
                                if (!edgeEffect2.isFinished()) {
                                    edgeEffect2.onRelease();
                                }
                            } else if (i14 > scrollRange) {
                                zn.a.R(edgeEffect2, i13 / getHeight(), 1.0f - (motionEvent.getX(iFindPointerIndex) / getWidth()));
                                if (!edgeEffect.isFinished()) {
                                    edgeEffect.onRelease();
                                }
                            }
                            if (edgeEffect.isFinished()) {
                            }
                            WeakHashMap weakHashMap3 = y0.f25901a;
                            k0.k(this);
                            z10 = false;
                        }
                        if (z10) {
                            this.f1689r.clear();
                        }
                    }
                }
            } else if (actionMasked == 3) {
                if (this.f1688q && getChildCount() > 0 && this.f1681j.springBack(getScrollX(), getScrollY(), 0, 0, 0, getScrollRange())) {
                    WeakHashMap weakHashMap4 = y0.f25901a;
                    k0.k(this);
                }
                this.f1694x = -1;
                this.f1688q = false;
                VelocityTracker velocityTracker3 = this.f1689r;
                if (velocityTracker3 != null) {
                    velocityTracker3.recycle();
                    this.f1689r = null;
                }
                stopNestedScroll(0);
                edgeEffect.onRelease();
                edgeEffect2.onRelease();
            } else if (actionMasked == 5) {
                int actionIndex = motionEvent.getActionIndex();
                this.f1684m = (int) motionEvent.getY(actionIndex);
                this.f1694x = motionEvent.getPointerId(actionIndex);
            } else if (actionMasked == 6) {
                s(motionEvent);
                this.f1684m = (int) motionEvent.getY(motionEvent.findPointerIndex(this.f1694x));
            }
        } else {
            if (getChildCount() == 0) {
                motionEventObtain.recycle();
                return false;
            }
            if (this.f1688q && (parent = getParent()) != null) {
                parent.requestDisallowInterceptTouchEvent(true);
            }
            if (!this.f1681j.isFinished()) {
                this.f1681j.abortAnimation();
                stopNestedScroll(1);
            }
            this.f1684m = (int) motionEvent.getY();
            this.f1694x = motionEvent.getPointerId(0);
            y(2, 0);
        }
        VelocityTracker velocityTracker4 = this.f1689r;
        if (velocityTracker4 != null) {
            velocityTracker4.addMovement(motionEventObtain);
        }
        motionEventObtain.recycle();
        return true;
    }

    public final boolean q(int i6, View view, int i10) {
        Rect rect = this.f1679i;
        view.getDrawingRect(rect);
        offsetDescendantRectToMyCoords(view, rect);
        return rect.bottom + i6 >= getScrollY() && rect.top - i6 <= getScrollY() + i10;
    }

    public final void r(int i6, int i10, int[] iArr) {
        int scrollY = getScrollY();
        scrollBy(0, i6);
        this.B = getScrollY();
        if (this.f1681j.springBack(getScrollX(), getScrollY(), 0, 0, 0, getScrollRange())) {
            WeakHashMap weakHashMap = y0.f25901a;
            k0.k(this);
        }
        int scrollY2 = getScrollY() - scrollY;
        if (iArr != null) {
            iArr[1] = iArr[1] + scrollY2;
        }
        this.E.e(0, scrollY2, 0, i6 - scrollY2, null, i10, iArr);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public void requestChildFocus(View view, View view2) {
        if (this.f1685n) {
            this.f1687p = view2;
        } else {
            Rect rect = this.f1679i;
            view2.getDrawingRect(rect);
            offsetDescendantRectToMyCoords(view2, rect);
            int iJ = j(rect);
            if (iJ != 0) {
                scrollBy(0, iJ);
            }
        }
        super.requestChildFocus(view, view2);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final boolean requestChildRectangleOnScreen(View view, Rect rect, boolean z2) {
        rect.offset(view.getLeft() - view.getScrollX(), view.getTop() - view.getScrollY());
        int iJ = j(rect);
        boolean z3 = iJ != 0;
        if (z3) {
            if (z2) {
                scrollBy(0, iJ);
            } else {
                x(0, iJ, AppTransitionParams.TransitionParams.CLOSING_TRANSITION_DURATION_MS);
            }
        }
        return z3;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void requestDisallowInterceptTouchEvent(boolean z2) {
        VelocityTracker velocityTracker;
        if (z2 && (velocityTracker = this.f1689r) != null) {
            velocityTracker.recycle();
            this.f1689r = null;
        }
        super.requestDisallowInterceptTouchEvent(z2);
    }

    @Override // android.view.View, android.view.ViewParent
    public final void requestLayout() {
        this.f1685n = true;
        super.requestLayout();
    }

    public final void s(MotionEvent motionEvent) {
        int actionIndex = motionEvent.getActionIndex();
        if (motionEvent.getPointerId(actionIndex) == this.f1694x) {
            int i6 = actionIndex == 0 ? 1 : 0;
            this.f1684m = (int) motionEvent.getY(i6);
            this.f1694x = motionEvent.getPointerId(i6);
            VelocityTracker velocityTracker = this.f1689r;
            if (velocityTracker != null) {
                velocityTracker.clear();
            }
        }
    }

    @Override // android.view.View
    public final void scrollTo(int i6, int i10) {
        if (getChildCount() > 0) {
            View childAt = getChildAt(0);
            FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) childAt.getLayoutParams();
            int width = (getWidth() - getPaddingLeft()) - getPaddingRight();
            int width2 = childAt.getWidth() + layoutParams.leftMargin + layoutParams.rightMargin;
            int height = (getHeight() - getPaddingTop()) - getPaddingBottom();
            int height2 = childAt.getHeight() + layoutParams.topMargin + layoutParams.bottomMargin;
            if (width >= width2 || i6 < 0) {
                i6 = 0;
            } else if (width + i6 > width2) {
                i6 = width2 - width;
            }
            if (height >= height2 || i10 < 0) {
                i10 = 0;
            } else if (height + i10 > height2) {
                i10 = height2 - height;
            }
            if (i6 == getScrollX() && i10 == getScrollY()) {
                return;
            }
            super.scrollTo(i6, i10);
        }
    }

    public void setFillViewport(boolean z2) {
        if (z2 != this.f1690s) {
            this.f1690s = z2;
            requestLayout();
        }
    }

    @Override // android.view.View
    public void setNestedScrollingEnabled(boolean z2) {
        t tVar = this.E;
        if (tVar.f25891d) {
            WeakHashMap weakHashMap = y0.f25901a;
            q0.z(tVar.f25890c);
        }
        tVar.f25891d = z2;
    }

    public void setOnScrollChangeListener(l lVar) {
        this.G = lVar;
    }

    public void setSmoothScrollingEnabled(boolean z2) {
        this.f1691t = z2;
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup
    public final boolean shouldDelayChildPressedState() {
        return true;
    }

    @Override // android.view.View
    public final boolean startNestedScroll(int i6) {
        return y(i6, 0);
    }

    @Override // y0.r
    public final void stopNestedScroll(int i6) {
        this.E.i(i6);
    }

    public final boolean t(int i6, int i10, int i11, int i12) {
        boolean z2;
        boolean z3;
        getOverScrollMode();
        computeHorizontalScrollRange();
        computeHorizontalScrollExtent();
        computeVerticalScrollRange();
        computeVerticalScrollExtent();
        int i13 = i10 + 0;
        int i14 = i11 + i6;
        int i15 = i12 + 0;
        if (i13 <= 0 && i13 >= 0) {
            z2 = false;
        } else {
            i13 = 0;
            z2 = true;
        }
        if (i14 <= i15) {
            if (i14 < 0) {
                i14 = 0;
            } else {
                z3 = false;
            }
            if (z3 && !this.E.g(1)) {
                this.f1681j.springBack(i13, i14, 0, 0, 0, getScrollRange());
            }
            onOverScrolled(i13, i14, z2, z3);
            return z2 || z3;
        }
        i14 = i15;
        z3 = true;
        if (z3) {
            this.f1681j.springBack(i13, i14, 0, 0, 0, getScrollRange());
        }
        onOverScrolled(i13, i14, z2, z3);
        if (z2) {
            return true;
        }
    }

    /* JADX WARN: Code duplicated, block: B:32:0x0068  */
    public final boolean u(int i6, int i10, int i11) {
        boolean z2;
        int height = getHeight();
        int scrollY = getScrollY();
        int i12 = height + scrollY;
        boolean z3 = i6 == 33;
        ArrayList<View> focusables = getFocusables(2);
        int size = focusables.size();
        View view = null;
        boolean z9 = false;
        for (int i13 = 0; i13 < size; i13++) {
            View view2 = focusables.get(i13);
            int top = view2.getTop();
            int bottom = view2.getBottom();
            if (i10 < bottom && top < i11) {
                boolean z10 = i10 < top && bottom < i11;
                if (view == null) {
                    view = view2;
                    z9 = z10;
                } else {
                    boolean z11 = (z3 && top < view.getTop()) || (!z3 && bottom > view.getBottom());
                    if (z9) {
                        if (z10 && z11) {
                            view = view2;
                        }
                    } else if (z10) {
                        view = view2;
                        z9 = true;
                    } else if (z11) {
                        view = view2;
                    }
                }
            }
        }
        if (view == null) {
            view = this;
        }
        if (i10 < scrollY || i11 > i12) {
            l(z3 ? i10 - scrollY : i11 - i12);
            z2 = true;
        } else {
            z2 = false;
        }
        if (view != findFocus()) {
            view.requestFocus(i6);
        }
        return z2;
    }

    public final boolean v(EdgeEffect edgeEffect, int i6) {
        if (i6 > 0) {
            return true;
        }
        float fT = zn.a.t(edgeEffect) * getHeight();
        float fAbs = Math.abs(-i6) * 0.35f;
        float f10 = this.f1674e * 0.015f;
        double dLog = Math.log(fAbs / f10);
        double d3 = f1667j0;
        return ((float) (Math.exp((d3 / (d3 - 1.0d)) * dLog) * ((double) f10))) < fT;
    }

    public final void x(int i6, int i10, int i11) {
        if (getChildCount() == 0) {
            return;
        }
        if (AnimationUtils.currentAnimationTimeMillis() - this.f1677h > 250) {
            View childAt = getChildAt(0);
            FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams) childAt.getLayoutParams();
            int height = childAt.getHeight() + layoutParams.topMargin + layoutParams.bottomMargin;
            int height2 = (getHeight() - getPaddingTop()) - getPaddingBottom();
            int scrollY = getScrollY();
            this.f1681j.startScroll(getScrollX(), scrollY, 0, Math.max(0, Math.min(i10 + scrollY, Math.max(0, height - height2))) - scrollY, i11);
            stopNestedScroll(1);
            this.B = getScrollY();
            WeakHashMap weakHashMap = y0.f25901a;
            k0.k(this);
        } else {
            if (!this.f1681j.isFinished()) {
                this.f1681j.abortAnimation();
                stopNestedScroll(1);
            }
            scrollBy(i6, i10);
        }
        this.f1677h = AnimationUtils.currentAnimationTimeMillis();
    }

    public final boolean y(int i6, int i10) {
        return this.E.h(i6, i10);
    }

    public final boolean z(MotionEvent motionEvent) {
        boolean z2;
        EdgeEffect edgeEffect = this.f1682k;
        if (zn.a.t(edgeEffect) != 0.0f) {
            zn.a.R(edgeEffect, 0.0f, motionEvent.getX() / getWidth());
            z2 = true;
        } else {
            z2 = false;
        }
        EdgeEffect edgeEffect2 = this.f1683l;
        if (zn.a.t(edgeEffect2) == 0.0f) {
            return z2;
        }
        zn.a.R(edgeEffect2, 0.0f, 1.0f - (motionEvent.getX() / getWidth()));
        return true;
    }

    public NestedScrollView(Context context, AttributeSet attributeSet, int i6) {
        super(context, attributeSet, i6);
        this.f1679i = new Rect();
        this.f1685n = true;
        this.f1686o = false;
        this.f1687p = null;
        this.f1688q = false;
        this.f1691t = true;
        this.f1694x = -1;
        this.f1695y = new int[2];
        this.f1696z = new int[2];
        this.H = 0;
        this.I = false;
        this.J = new Rect();
        new Outline();
        this.K = 0;
        this.L = false;
        this.M = true;
        this.N = false;
        this.O = false;
        this.Q = 0;
        this.R = 0;
        this.S = -1;
        this.T = 0L;
        this.U = 0L;
        this.V = 300L;
        this.W = 0L;
        this.f1670a0 = false;
        this.f1672c0 = 0;
        this.f1673d0 = false;
        this.f1675e0 = new int[2];
        this.f0 = 0;
        this.f1676g0 = 0;
        View.OnLayoutChangeListener o2Var = new o2(1, this);
        new i(this, 2);
        new i(this, 3);
        new i(this, 4);
        this.f1678h0 = new i(this, 5);
        i iVar = new i(this, 0);
        this.f1680i0 = iVar;
        this.f1671b0 = context;
        this.f1682k = k.C() ? e.a(context, attributeSet) : new EdgeEffect(context);
        this.f1683l = k.C() ? e.a(context, attributeSet) : new EdgeEffect(context);
        this.f1674e = context.getResources().getDisplayMetrics().density * 160.0f * 386.0878f * 0.84f;
        this.f1681j = new OverScroller(getContext());
        setFocusable(true);
        setDescendantFocusability(262144);
        setWillNotDraw(false);
        ViewConfiguration viewConfiguration = ViewConfiguration.get(getContext());
        this.f1692u = viewConfiguration.getScaledTouchSlop();
        this.f1693v = viewConfiguration.getScaledMinimumFlingVelocity();
        this.w = viewConfiguration.getScaledMaximumFlingVelocity();
        post(iVar);
        addOnLayoutChangeListener(o2Var);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, f1669l0, i6, 0);
        setFillViewport(typedArrayObtainStyledAttributes.getBoolean(0, false));
        typedArrayObtainStyledAttributes.recycle();
        this.D = new w(0);
        this.E = new t(this);
        setNestedScrollingEnabled(true);
        y0.j(this, f1668k0);
    }

    @Override // android.view.View
    public final void stopNestedScroll() {
        stopNestedScroll(0);
    }

    @Override // android.view.ViewGroup
    public final void addView(View view, int i6) {
        if (getChildCount() <= 0) {
            super.addView(view, i6);
            return;
        }
        throw new IllegalStateException("ScrollView can host only one direct child");
    }

    @Override // android.view.ViewGroup, android.view.ViewManager
    public final void addView(View view, ViewGroup.LayoutParams layoutParams) {
        if (getChildCount() <= 0) {
            super.addView(view, layoutParams);
            return;
        }
        throw new IllegalStateException("ScrollView can host only one direct child");
    }

    @Override // android.view.ViewGroup
    public final void addView(View view, int i6, ViewGroup.LayoutParams layoutParams) {
        if (getChildCount() <= 0) {
            super.addView(view, i6, layoutParams);
            return;
        }
        throw new IllegalStateException("ScrollView can host only one direct child");
    }
}
