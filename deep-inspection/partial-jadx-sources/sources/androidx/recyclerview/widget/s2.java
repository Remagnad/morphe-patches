package androidx.recyclerview.widget;

import android.view.animation.Interpolator;
import android.widget.OverScroller;
import java.lang.reflect.Method;
import java.util.Arrays;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class s2 implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f3439e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f3440h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public OverScroller f3441i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Interpolator f3442j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f3443k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f3444l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final /* synthetic */ RecyclerView f3445m;

    public s2(RecyclerView recyclerView) {
        this.f3445m = recyclerView;
        Interpolator interpolator = RecyclerView.sQuinticInterpolator;
        this.f3442j = interpolator;
        this.f3443k = false;
        this.f3444l = false;
        this.f3441i = new OverScroller(recyclerView.getContext(), interpolator);
    }

    public final void a(int i6, int i10) {
        RecyclerView recyclerView = this.f3445m;
        recyclerView.setScrollState(2);
        this.f3440h = 0;
        this.f3439e = 0;
        Interpolator interpolator = this.f3442j;
        Interpolator interpolator2 = RecyclerView.sQuinticInterpolator;
        if (interpolator != interpolator2) {
            this.f3442j = interpolator2;
            this.f3441i = new OverScroller(recyclerView.getContext(), interpolator2);
        }
        OverScroller overScroller = this.f3441i;
        boolean z2 = recyclerView.mIsSkipMoveEvent;
        float f10 = recyclerView.mFrameLatency;
        Class cls = Integer.TYPE;
        Method methodC = k9.c.C(OverScroller.class, "hidden_fling", cls, cls, Boolean.TYPE, Float.TYPE);
        if (methodC != null) {
            k9.c.m0(overScroller, methodC, Integer.valueOf(i6), Integer.valueOf(i10), Boolean.valueOf(z2), Float.valueOf(f10));
        } else {
            overScroller.fling(0, 0, i6, i10, Integer.MIN_VALUE, Integer.MAX_VALUE, Integer.MIN_VALUE, Integer.MAX_VALUE);
        }
        b();
    }

    public final void b() {
        if (this.f3443k) {
            this.f3444l = true;
            return;
        }
        RecyclerView recyclerView = this.f3445m;
        recyclerView.removeCallbacks(this);
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y0.k0.m(recyclerView, this);
    }

    public final void c(int i6, int i10, Interpolator interpolator, int i11) {
        int iMin;
        int iRound;
        RecyclerView recyclerView = this.f3445m;
        if (i11 == Integer.MIN_VALUE) {
            int iAbs = Math.abs(i6);
            int iAbs2 = Math.abs(i10);
            boolean z2 = iAbs > iAbs2;
            int iSqrt = (int) Math.sqrt(0);
            int iSqrt2 = (int) Math.sqrt((i10 * i10) + (i6 * i6));
            int width = z2 ? recyclerView.getWidth() : recyclerView.getHeight();
            int i12 = width / 2;
            float f10 = width;
            float f11 = i12;
            float fSin = (((float) Math.sin((Math.min(1.0f, (iSqrt2 * 1.0f) / f10) - 0.5f) * 0.47123894f)) * f11) + f11;
            if (iSqrt > 0) {
                iRound = Math.round(Math.abs(fSin / iSqrt) * 1000.0f) * 4;
            } else {
                if (!z2) {
                    iAbs = iAbs2;
                }
                iRound = (int) (((iAbs / f10) + 1.0f) * 300.0f);
            }
            iMin = Math.min(iRound, 2000);
        } else {
            iMin = i11;
        }
        Interpolator interpolator2 = interpolator == null ? RecyclerView.sQuinticInterpolator : interpolator;
        recyclerView.startNestedScroll(i6 != 0 ? 2 : 1, 1);
        if (!this.f3445m.dispatchNestedPreScroll(i6, i10, null, null, 1)) {
            if (this.f3442j != interpolator2) {
                this.f3442j = interpolator2;
                this.f3441i = new OverScroller(recyclerView.getContext(), interpolator2);
            }
            this.f3440h = 0;
            this.f3439e = 0;
            recyclerView.setScrollState(2);
            this.f3441i.startScroll(0, 0, i6, i10, iMin);
            b();
        }
        recyclerView.adjustNestedScrollRangeBy(i10);
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6;
        int i10;
        int i11;
        int i12;
        int i13;
        RecyclerView recyclerView = this.f3445m;
        if (recyclerView.mLayout == null) {
            recyclerView.removeCallbacks(this);
            this.f3441i.abortAnimation();
            return;
        }
        this.f3444l = false;
        this.f3443k = true;
        recyclerView.consumePendingUpdateOperations();
        OverScroller overScroller = this.f3441i;
        if (overScroller.computeScrollOffset()) {
            int currX = overScroller.getCurrX();
            int currY = overScroller.getCurrY();
            int i14 = currX - this.f3439e;
            int i15 = currY - this.f3440h;
            this.f3439e = currX;
            this.f3440h = currY;
            int iConsumeFlingInHorizontalStretch = recyclerView.consumeFlingInHorizontalStretch(i14);
            int iConsumeFlingInVerticalStretch = recyclerView.consumeFlingInVerticalStretch(i15);
            int[] iArr = recyclerView.mReusableIntPair;
            iArr[0] = 0;
            iArr[1] = 0;
            if (recyclerView.dispatchNestedPreScroll(iConsumeFlingInHorizontalStretch, iConsumeFlingInVerticalStretch, iArr, null, 1)) {
                int[] iArr2 = recyclerView.mReusableIntPair;
                iConsumeFlingInHorizontalStretch -= iArr2[0];
                int i16 = iArr2[1];
                iConsumeFlingInVerticalStretch -= i16;
                recyclerView.adjustNestedScrollRangeBy(i16);
            } else {
                recyclerView.adjustNestedScrollRangeBy(iConsumeFlingInVerticalStretch);
            }
            if (recyclerView.getOverScrollMode() != 2) {
                recyclerView.considerReleasingGlowsOnScroll(iConsumeFlingInHorizontalStretch, iConsumeFlingInVerticalStretch);
            }
            if (recyclerView.mAdapter != null) {
                int[] iArr3 = recyclerView.mReusableIntPair;
                iArr3[0] = 0;
                iArr3[1] = 0;
                recyclerView.scrollStep(iConsumeFlingInHorizontalStretch, iConsumeFlingInVerticalStretch, iArr3);
                int[] iArr4 = recyclerView.mReusableIntPair;
                int i17 = iArr4[0];
                int i18 = iArr4[1];
                int i19 = iConsumeFlingInHorizontalStretch - i17;
                int i20 = iConsumeFlingInVerticalStretch - i18;
                u0 u0Var = recyclerView.mLayout.f3507k;
                if (u0Var != null && !u0Var.f3464d && u0Var.f3465e) {
                    int iB = recyclerView.mState.b();
                    if (iB == 0) {
                        u0Var.l();
                    } else if (u0Var.f3461a >= iB) {
                        u0Var.f3461a = iB - 1;
                        u0Var.j(i17, i18);
                    } else {
                        u0Var.j(i17, i18);
                    }
                }
                i11 = i18;
                i12 = i17;
                i6 = i19;
                i10 = i20;
            } else {
                i6 = iConsumeFlingInHorizontalStretch;
                i10 = iConsumeFlingInVerticalStretch;
                i11 = 0;
                i12 = 0;
            }
            if (!recyclerView.mItemDecorations.isEmpty()) {
                recyclerView.invalidate();
            }
            int[] iArr5 = recyclerView.mReusableIntPair;
            iArr5[0] = 0;
            iArr5[1] = 0;
            if (recyclerView.seslDispatchNestedScroll(i12, i11, i6, i10, null, 1, iArr5)) {
                recyclerView.mScrollOffset[0] = 0;
                recyclerView.mScrollOffset[1] = 0;
            }
            if (recyclerView.mScrollOffset[0] < 0 || recyclerView.mScrollOffset[1] < 0) {
                recyclerView.mScrollOffset[0] = 0;
                recyclerView.mScrollOffset[1] = 0;
            }
            int[] iArr6 = recyclerView.mReusableIntPair;
            int i21 = i6 - iArr6[0];
            int i22 = i10 - iArr6[1];
            if (i12 != 0 || i11 != 0) {
                recyclerView.dispatchOnScrolled(i12, i11);
            }
            if (!recyclerView.awakenScrollBars()) {
                recyclerView.invalidate();
            }
            boolean z2 = overScroller.isFinished() || (((overScroller.getCurrX() == overScroller.getFinalX()) || i21 != 0) && ((overScroller.getCurrY() == overScroller.getFinalY()) || i22 != 0));
            u0 u0Var2 = recyclerView.mLayout.f3507k;
            if ((u0Var2 != null && u0Var2.f3464d) || !z2) {
                b();
                f0 f0Var = recyclerView.mGapWorker;
                if (f0Var != null) {
                    f0Var.a(recyclerView, i12, i11);
                }
            } else {
                if (recyclerView.getOverScrollMode() != 2 && !recyclerView.mEdgeEffectByDragging) {
                    int currVelocity = (int) overScroller.getCurrVelocity();
                    if (i21 < 0) {
                        i13 = -currVelocity;
                    } else {
                        i13 = i21 > 0 ? currVelocity : 0;
                    }
                    if (i22 < 0) {
                        currVelocity = -currVelocity;
                    } else if (i22 <= 0) {
                        currVelocity = 0;
                    }
                    recyclerView.absorbGlows(i13, currVelocity);
                }
                if (RecyclerView.ALLOW_THREAD_GAP_WORK) {
                    d0 d0Var = recyclerView.mPrefetchRegistry;
                    int[] iArr7 = d0Var.f3165c;
                    if (iArr7 != null) {
                        Arrays.fill(iArr7, -1);
                    }
                    d0Var.f3166d = 0;
                }
            }
        }
        u0 u0Var3 = recyclerView.mLayout.f3507k;
        if (u0Var3 != null && u0Var3.f3464d) {
            u0Var3.j(0, 0);
        }
        this.f3443k = false;
        if (!this.f3444l) {
            recyclerView.setScrollState(0);
            recyclerView.stopNestedScroll(1);
        } else {
            recyclerView.removeCallbacks(this);
            WeakHashMap weakHashMap = y0.y0.f25901a;
            y0.k0.m(recyclerView, this);
        }
    }
}
