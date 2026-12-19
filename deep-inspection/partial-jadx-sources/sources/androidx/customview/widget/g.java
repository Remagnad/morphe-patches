package androidx.customview.widget;

import android.content.Context;
import android.util.Log;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.widget.OverScroller;
import com.android.systemui.unfold.compat.ScreenSizeFoldProviderKt;
import java.util.Arrays;
import java.util.WeakHashMap;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final f f1703x = new f(0);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f1704a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f1705b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float[] f1707d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float[] f1708e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public float[] f1709f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float[] f1710g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int[] f1711h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int[] f1712i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int[] f1713j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f1714k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public VelocityTracker f1715l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final float f1716m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public float f1717n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f1718o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f1719p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final OverScroller f1720q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final tm.a f1721r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public View f1722s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f1723t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final ViewGroup f1724u;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f1706c = -1;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final androidx.activity.e f1725v = new androidx.activity.e(9, this);
    public boolean w = true;

    public g(Context context, ViewGroup viewGroup, tm.a aVar) {
        if (viewGroup == null) {
            throw new IllegalArgumentException("Parent view may not be null");
        }
        if (aVar == null) {
            throw new IllegalArgumentException("Callback may not be null");
        }
        this.f1724u = viewGroup;
        this.f1721r = aVar;
        ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
        this.f1718o = (int) ((context.getResources().getDisplayMetrics().density * 20.0f) + 0.5f);
        this.f1705b = viewConfiguration.getScaledTouchSlop();
        this.f1716m = viewConfiguration.getScaledMaximumFlingVelocity();
        this.f1717n = viewConfiguration.getScaledMinimumFlingVelocity();
        this.f1720q = new OverScroller(context, f1703x);
    }

    public static boolean l(int i6, View view, int i10) {
        return view != null && i6 >= view.getLeft() && i6 < view.getRight() && i10 >= view.getTop() && i10 < view.getBottom();
    }

    public final void a() {
        b();
        if (this.f1704a == 2) {
            OverScroller overScroller = this.f1720q;
            int currX = overScroller.getCurrX();
            overScroller.getCurrY();
            overScroller.abortAnimation();
            int currX2 = overScroller.getCurrX();
            int currY = overScroller.getCurrY();
            this.f1721r.g0(this.f1722s, currX2, currY, currX2 - currX);
        }
        r(0);
    }

    public final void b() {
        this.f1706c = -1;
        float[] fArr = this.f1707d;
        if (fArr != null) {
            Arrays.fill(fArr, 0.0f);
            Arrays.fill(this.f1708e, 0.0f);
            Arrays.fill(this.f1709f, 0.0f);
            Arrays.fill(this.f1710g, 0.0f);
            Arrays.fill(this.f1711h, 0);
            Arrays.fill(this.f1712i, 0);
            Arrays.fill(this.f1713j, 0);
            this.f1714k = 0;
        }
        VelocityTracker velocityTracker = this.f1715l;
        if (velocityTracker != null) {
            velocityTracker.recycle();
            this.f1715l = null;
        }
    }

    public final void c(int i6, View view) {
        ViewParent parent = view.getParent();
        ViewGroup viewGroup = this.f1724u;
        if (parent != viewGroup) {
            throw new IllegalArgumentException("captureChildView: parameter must be a descendant of the ViewDragHelper's tracked parent view (" + viewGroup + ")");
        }
        this.f1722s = view;
        this.f1706c = i6;
        this.f1721r.e0(i6, view);
        r(1);
    }

    public final boolean d(float f10, int i6, int i10, float f11) {
        float fAbs = Math.abs(f10);
        float fAbs2 = Math.abs(f11);
        if ((this.f1711h[i6] & i10) != i10 || (this.f1719p & i10) == 0 || (this.f1713j[i6] & i10) == i10 || (this.f1712i[i6] & i10) == i10) {
            return false;
        }
        int i11 = this.f1705b;
        if (fAbs <= i11 && fAbs2 <= i11) {
            return false;
        }
        if (fAbs < fAbs2 * 0.5f) {
            this.f1721r.getClass();
        }
        return (this.f1712i[i6] & i10) == 0 && fAbs > ((float) this.f1705b);
    }

    public final boolean e(View view, float f10, float f11) {
        if (view == null) {
            return false;
        }
        tm.a aVar = this.f1721r;
        boolean z2 = aVar.P(view) > 0;
        boolean z3 = aVar.Q() > 0;
        if (z2 && z3) {
            float f12 = (f11 * f11) + (f10 * f10);
            int i6 = this.f1705b;
            return f12 > ((float) (i6 * i6));
        }
        if (z2) {
            return Math.abs(f10) > ((float) this.f1705b);
        }
        return z3 && Math.abs(f11) > ((float) this.f1705b);
    }

    public final void f(int i6) {
        float[] fArr = this.f1707d;
        if (fArr != null) {
            int i10 = this.f1714k;
            int i11 = 1 << i6;
            if ((i10 & i11) != 0) {
                fArr[i6] = 0.0f;
                this.f1708e[i6] = 0.0f;
                this.f1709f[i6] = 0.0f;
                this.f1710g[i6] = 0.0f;
                this.f1711h[i6] = 0;
                this.f1712i[i6] = 0;
                this.f1713j[i6] = 0;
                this.f1714k = (~i11) & i10;
            }
        }
    }

    public final int g(int i6, int i10, int i11) {
        if (i6 == 0) {
            return 0;
        }
        int width = this.f1724u.getWidth();
        float f10 = width / 2;
        float fSin = (((float) Math.sin((Math.min(1.0f, Math.abs(i6) / width) - 0.5f) * 0.47123894f)) * f10) + f10;
        int iAbs = Math.abs(i10);
        return Math.min(iAbs > 0 ? Math.round(Math.abs(fSin / iAbs) * 1000.0f) * 4 : (int) (((Math.abs(i6) / i11) + 1.0f) * 256.0f), ScreenSizeFoldProviderKt.INNER_SCREEN_SMALLEST_SCREEN_WIDTH_THRESHOLD_DP);
    }

    public final boolean h() {
        if (this.f1704a == 2) {
            OverScroller overScroller = this.f1720q;
            boolean zComputeScrollOffset = overScroller.computeScrollOffset();
            int currX = overScroller.getCurrX();
            int currY = overScroller.getCurrY();
            int left = currX - this.f1722s.getLeft();
            int top = currY - this.f1722s.getTop();
            if (left != 0 && this.w) {
                View view = this.f1722s;
                WeakHashMap weakHashMap = y0.f25901a;
                view.offsetLeftAndRight(left);
            }
            if (top != 0) {
                View view2 = this.f1722s;
                WeakHashMap weakHashMap2 = y0.f25901a;
                view2.offsetTopAndBottom(top);
            }
            if (left != 0 || top != 0) {
                this.f1721r.g0(this.f1722s, currX, currY, left);
            }
            if (zComputeScrollOffset && currX == overScroller.getFinalX() && currY == overScroller.getFinalY()) {
                overScroller.abortAnimation();
                zComputeScrollOffset = false;
            }
            if (!zComputeScrollOffset) {
                this.f1724u.post(this.f1725v);
            }
        }
        return this.f1704a == 2;
    }

    public final View i(int i6, int i10) {
        ViewGroup viewGroup = this.f1724u;
        for (int childCount = viewGroup.getChildCount() - 1; childCount >= 0; childCount--) {
            this.f1721r.getClass();
            View childAt = viewGroup.getChildAt(childCount);
            if (i6 >= childAt.getLeft() && i6 < childAt.getRight() && i10 >= childAt.getTop() && i10 < childAt.getBottom()) {
                return childAt;
            }
        }
        return null;
    }

    public final boolean j(int i6, int i10, int i11, int i12) {
        float f10;
        float f11;
        float f12;
        float f13;
        int left = this.f1722s.getLeft();
        int top = this.f1722s.getTop();
        int i13 = i6 - left;
        int i14 = i10 - top;
        OverScroller overScroller = this.f1720q;
        int i15 = 0;
        if (i13 == 0 && i14 == 0) {
            overScroller.abortAnimation();
            r(0);
            return false;
        }
        View view = this.f1722s;
        int i16 = (int) this.f1717n;
        int i17 = (int) this.f1716m;
        int iAbs = Math.abs(i11);
        if (iAbs < i16) {
            i11 = 0;
        } else if (iAbs > i17) {
            i11 = i11 > 0 ? i17 : -i17;
        }
        int i18 = (int) this.f1717n;
        int iAbs2 = Math.abs(i12);
        if (iAbs2 < i18) {
            i12 = i15;
        } else if (iAbs2 > i17) {
            if (i12 > 0) {
                i12 = i17;
            } else {
                i15 = -i17;
                i12 = i15;
            }
        }
        int iAbs3 = Math.abs(i13);
        int iAbs4 = Math.abs(i14);
        int iAbs5 = Math.abs(i11);
        int iAbs6 = Math.abs(i12);
        int i19 = iAbs5 + iAbs6;
        int i20 = iAbs3 + iAbs4;
        if (i11 != 0) {
            f10 = iAbs5;
            f11 = i19;
        } else {
            f10 = iAbs3;
            f11 = i20;
        }
        float f14 = f10 / f11;
        if (i12 != 0) {
            f12 = iAbs6;
            f13 = i19;
        } else {
            f12 = iAbs4;
            f13 = i20;
        }
        float f15 = f12 / f13;
        tm.a aVar = this.f1721r;
        overScroller.startScroll(left, top, i13, i14, (int) ((g(i14, i12, aVar.Q()) * f15) + (g(i13, i11, aVar.P(view)) * f14)));
        r(2);
        return true;
    }

    public final boolean k(int i6) {
        if (((this.f1714k & (1 << i6)) != 0) && i6 != -1) {
            return true;
        }
        Log.e("ViewDragHelper", "Ignoring pointerId=" + i6 + " because ACTION_DOWN was not received for this pointer before ACTION_MOVE. It likely happened because  ViewDragHelper did not receive all the events in the event stream.");
        return false;
    }

    public final void m(MotionEvent motionEvent) {
        int i6;
        int actionMasked = motionEvent.getActionMasked();
        int actionIndex = motionEvent.getActionIndex();
        if (actionMasked == 0) {
            b();
        }
        if (this.f1715l == null) {
            this.f1715l = VelocityTracker.obtain();
        }
        this.f1715l.addMovement(motionEvent);
        int i10 = 0;
        tm.a aVar = this.f1721r;
        if (actionMasked == 0) {
            float x2 = motionEvent.getX();
            float y2 = motionEvent.getY();
            int pointerId = motionEvent.getPointerId(0);
            View viewI = i((int) x2, (int) y2);
            p(x2, y2, pointerId);
            u(pointerId, viewI);
            if ((this.f1719p & this.f1711h[pointerId]) != 0) {
                aVar.getClass();
                return;
            }
            return;
        }
        if (actionMasked == 1) {
            if (this.f1704a == 1) {
                n();
            }
            b();
            return;
        }
        if (actionMasked == 2) {
            if (this.f1704a != 1) {
                int pointerCount = motionEvent.getPointerCount();
                while (i10 < pointerCount) {
                    int pointerId2 = motionEvent.getPointerId(i10);
                    if (k(pointerId2)) {
                        float x10 = motionEvent.getX(i10);
                        float y10 = motionEvent.getY(i10);
                        float f10 = x10 - this.f1707d[pointerId2];
                        float f11 = y10 - this.f1708e[pointerId2];
                        o(f10, f11, pointerId2);
                        if (this.f1704a != 1) {
                            View viewI2 = i((int) x10, (int) y10);
                            if (e(viewI2, f10, f11) && u(pointerId2, viewI2)) {
                                break;
                            }
                        } else {
                            break;
                        }
                    }
                    i10++;
                }
                q(motionEvent);
                return;
            }
            if (k(this.f1706c)) {
                int iFindPointerIndex = motionEvent.findPointerIndex(this.f1706c);
                float x11 = motionEvent.getX(iFindPointerIndex);
                float y11 = motionEvent.getY(iFindPointerIndex);
                float[] fArr = this.f1709f;
                int i11 = this.f1706c;
                int i12 = (int) (x11 - fArr[i11]);
                int i13 = (int) (y11 - this.f1710g[i11]);
                int left = this.f1722s.getLeft() + i12;
                int top = this.f1722s.getTop() + i13;
                int left2 = this.f1722s.getLeft();
                int top2 = this.f1722s.getTop();
                if (i12 != 0) {
                    left = aVar.l(left, this.f1722s);
                    if (this.w || this.f1704a != 2) {
                        WeakHashMap weakHashMap = y0.f25901a;
                        this.f1722s.offsetLeftAndRight(left - left2);
                    }
                }
                if (i13 != 0) {
                    top = aVar.m(top, this.f1722s);
                    WeakHashMap weakHashMap2 = y0.f25901a;
                    this.f1722s.offsetTopAndBottom(top - top2);
                }
                if (i12 != 0 || i13 != 0) {
                    aVar.g0(this.f1722s, left, top, left - left2);
                }
                q(motionEvent);
                return;
            }
            return;
        }
        if (actionMasked == 3) {
            if (this.f1704a == 1) {
                this.f1723t = true;
                aVar.h0(this.f1722s, 0.0f, 0.0f);
                this.f1723t = false;
                if (this.f1704a == 1) {
                    r(0);
                }
            }
            b();
            return;
        }
        if (actionMasked == 5) {
            int pointerId3 = motionEvent.getPointerId(actionIndex);
            float x12 = motionEvent.getX(actionIndex);
            float y12 = motionEvent.getY(actionIndex);
            p(x12, y12, pointerId3);
            if (this.f1704a != 0) {
                if (l((int) x12, this.f1722s, (int) y12)) {
                    u(pointerId3, this.f1722s);
                    return;
                }
                return;
            }
            u(pointerId3, i((int) x12, (int) y12));
            if ((this.f1719p & this.f1711h[pointerId3]) != 0) {
                aVar.getClass();
                return;
            }
            return;
        }
        if (actionMasked != 6) {
            return;
        }
        int pointerId4 = motionEvent.getPointerId(actionIndex);
        if (this.f1704a == 1 && pointerId4 == this.f1706c) {
            int pointerCount2 = motionEvent.getPointerCount();
            while (true) {
                if (i10 >= pointerCount2) {
                    i6 = -1;
                    break;
                }
                int pointerId5 = motionEvent.getPointerId(i10);
                if (pointerId5 != this.f1706c) {
                    View viewI3 = i((int) motionEvent.getX(i10), (int) motionEvent.getY(i10));
                    View view = this.f1722s;
                    if (viewI3 == view && u(pointerId5, view)) {
                        i6 = this.f1706c;
                        break;
                    }
                }
                i10++;
            }
            if (i6 == -1) {
                n();
            }
        }
        f(pointerId4);
    }

    public final void n() {
        VelocityTracker velocityTracker = this.f1715l;
        float f10 = this.f1716m;
        velocityTracker.computeCurrentVelocity(1000, f10);
        float xVelocity = this.f1715l.getXVelocity(this.f1706c);
        float f11 = this.f1717n;
        float fAbs = Math.abs(xVelocity);
        float f12 = 0.0f;
        if (fAbs < f11) {
            xVelocity = 0.0f;
        } else if (fAbs > f10) {
            xVelocity = xVelocity > 0.0f ? f10 : -f10;
        }
        float yVelocity = this.f1715l.getYVelocity(this.f1706c);
        float f13 = this.f1717n;
        float fAbs2 = Math.abs(yVelocity);
        if (fAbs2 >= f13) {
            if (fAbs2 > f10) {
                if (yVelocity <= 0.0f) {
                    f10 = -f10;
                }
                f12 = f10;
            } else {
                f12 = yVelocity;
            }
        }
        this.f1723t = true;
        this.f1721r.h0(this.f1722s, xVelocity, f12);
        this.f1723t = false;
        if (this.f1704a == 1) {
            r(0);
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v11 */
    /* JADX WARN: Type inference failed for: r0v12 */
    /* JADX WARN: Type inference failed for: r0v13 */
    /* JADX WARN: Type inference failed for: r0v14 */
    /* JADX WARN: Type inference failed for: r0v15 */
    /* JADX WARN: Type inference failed for: r0v16 */
    /* JADX WARN: Type inference failed for: r0v2 */
    /* JADX WARN: Type inference failed for: r0v3 */
    /* JADX WARN: Type inference failed for: r0v4 */
    /* JADX WARN: Type inference failed for: r4v2 */
    public final void o(float f10, float f11, int i6) {
        boolean zD = d(f10, i6, 1, f11);
        ?? r10 = zD;
        if (d(f11, i6, 4, f10)) {
            r10 = (zD ? 1 : 0) | 4;
        }
        ?? r11 = r10;
        if (d(f10, i6, 2, f11)) {
            r11 = (r10 == true ? 1 : 0) | 2;
        }
        ?? r12 = r11;
        if (d(f11, i6, 8, f10)) {
            r12 = (r11 == true ? 1 : 0) | 8;
        }
        if (r12 != 0) {
            int[] iArr = this.f1712i;
            iArr[i6] = (iArr[i6] | r12) == true ? 1 : 0;
            this.f1721r.d0(i6);
        }
    }

    public final void p(float f10, float f11, int i6) {
        float[] fArr = this.f1707d;
        if (fArr == null || fArr.length <= i6) {
            int i10 = i6 + 1;
            float[] fArr2 = new float[i10];
            float[] fArr3 = new float[i10];
            float[] fArr4 = new float[i10];
            float[] fArr5 = new float[i10];
            int[] iArr = new int[i10];
            int[] iArr2 = new int[i10];
            int[] iArr3 = new int[i10];
            if (fArr != null) {
                System.arraycopy(fArr, 0, fArr2, 0, fArr.length);
                float[] fArr6 = this.f1708e;
                System.arraycopy(fArr6, 0, fArr3, 0, fArr6.length);
                float[] fArr7 = this.f1709f;
                System.arraycopy(fArr7, 0, fArr4, 0, fArr7.length);
                float[] fArr8 = this.f1710g;
                System.arraycopy(fArr8, 0, fArr5, 0, fArr8.length);
                int[] iArr4 = this.f1711h;
                System.arraycopy(iArr4, 0, iArr, 0, iArr4.length);
                int[] iArr5 = this.f1712i;
                System.arraycopy(iArr5, 0, iArr2, 0, iArr5.length);
                int[] iArr6 = this.f1713j;
                System.arraycopy(iArr6, 0, iArr3, 0, iArr6.length);
            }
            this.f1707d = fArr2;
            this.f1708e = fArr3;
            this.f1709f = fArr4;
            this.f1710g = fArr5;
            this.f1711h = iArr;
            this.f1712i = iArr2;
            this.f1713j = iArr3;
        }
        float[] fArr9 = this.f1707d;
        this.f1709f[i6] = f10;
        fArr9[i6] = f10;
        float[] fArr10 = this.f1708e;
        this.f1710g[i6] = f11;
        fArr10[i6] = f11;
        int[] iArr7 = this.f1711h;
        int i11 = (int) f10;
        int i12 = (int) f11;
        ViewGroup viewGroup = this.f1724u;
        int left = viewGroup.getLeft();
        int i13 = this.f1718o;
        int i14 = i11 < left + i13 ? 1 : 0;
        if (i12 < viewGroup.getTop() + i13) {
            i14 |= 4;
        }
        if (i11 > viewGroup.getRight() - i13) {
            i14 |= 2;
        }
        if (i12 > viewGroup.getBottom() - i13) {
            i14 |= 8;
        }
        iArr7[i6] = i14;
        this.f1714k |= 1 << i6;
    }

    public final void q(MotionEvent motionEvent) {
        int pointerCount = motionEvent.getPointerCount();
        for (int i6 = 0; i6 < pointerCount; i6++) {
            int pointerId = motionEvent.getPointerId(i6);
            if (k(pointerId)) {
                float x2 = motionEvent.getX(i6);
                float y2 = motionEvent.getY(i6);
                this.f1709f[pointerId] = x2;
                this.f1710g[pointerId] = y2;
            }
        }
    }

    public final void r(int i6) {
        this.f1724u.removeCallbacks(this.f1725v);
        if (this.f1704a != i6) {
            this.f1704a = i6;
            this.f1721r.f0(i6);
            if (this.f1704a == 0) {
                this.f1722s = null;
            }
        }
    }

    public final boolean s(int i6, int i10) {
        if (this.f1723t) {
            return j(i6, i10, (int) this.f1715l.getXVelocity(this.f1706c), (int) this.f1715l.getYVelocity(this.f1706c));
        }
        throw new IllegalStateException("Cannot settleCapturedViewAt outside of a call to Callback#onViewReleased");
    }

    /* JADX WARN: Code duplicated, block: B:54:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:63:0x00f5  */
    public final boolean t(MotionEvent motionEvent) {
        View viewI;
        int actionMasked = motionEvent.getActionMasked();
        int actionIndex = motionEvent.getActionIndex();
        if (actionMasked == 0) {
            b();
        }
        if (this.f1715l == null) {
            this.f1715l = VelocityTracker.obtain();
        }
        this.f1715l.addMovement(motionEvent);
        tm.a aVar = this.f1721r;
        if (actionMasked == 0) {
            float x2 = motionEvent.getX();
            float y2 = motionEvent.getY();
            int pointerId = motionEvent.getPointerId(0);
            p(x2, y2, pointerId);
            View viewI2 = i((int) x2, (int) y2);
            if (viewI2 == this.f1722s && this.f1704a == 2) {
                u(pointerId, viewI2);
            }
            if ((this.f1711h[pointerId] & this.f1719p) != 0) {
                aVar.getClass();
            }
        } else if (actionMasked == 1) {
            b();
        } else if (actionMasked != 2) {
            if (actionMasked == 3) {
                b();
            } else if (actionMasked == 5) {
                int pointerId2 = motionEvent.getPointerId(actionIndex);
                float x10 = motionEvent.getX(actionIndex);
                float y10 = motionEvent.getY(actionIndex);
                p(x10, y10, pointerId2);
                int i6 = this.f1704a;
                if (i6 == 0) {
                    if ((this.f1711h[pointerId2] & this.f1719p) != 0) {
                        aVar.getClass();
                    }
                } else if (i6 == 2 && (viewI = i((int) x10, (int) y10)) == this.f1722s) {
                    u(pointerId2, viewI);
                }
            } else if (actionMasked == 6) {
                f(motionEvent.getPointerId(actionIndex));
            }
        } else if (this.f1707d != null && this.f1708e != null) {
            int pointerCount = motionEvent.getPointerCount();
            for (int i10 = 0; i10 < pointerCount; i10++) {
                int pointerId3 = motionEvent.getPointerId(i10);
                if (k(pointerId3)) {
                    float x11 = motionEvent.getX(i10);
                    float y11 = motionEvent.getY(i10);
                    float f10 = x11 - this.f1707d[pointerId3];
                    float f11 = y11 - this.f1708e[pointerId3];
                    View viewI3 = i((int) x11, (int) y11);
                    boolean z2 = viewI3 != null && e(viewI3, f10, f11);
                    if (!z2) {
                        o(f10, f11, pointerId3);
                        if (this.f1704a != 1) {
                            break;
                        }
                    } else {
                        int left = viewI3.getLeft();
                        int iL = aVar.l(((int) f10) + left, viewI3);
                        int top = viewI3.getTop();
                        int iM = aVar.m(((int) f11) + top, viewI3);
                        int iP = aVar.P(viewI3);
                        int iQ = aVar.Q();
                        if ((iP == 0 || (iP > 0 && iL == left)) && (iQ == 0 || (iQ > 0 && iM == top))) {
                            break;
                        }
                        o(f10, f11, pointerId3);
                        if (this.f1704a != 1 || (z2 && u(pointerId3, viewI3))) {
                            break;
                        }
                    }
                }
            }
            q(motionEvent);
        }
        return this.f1704a == 1;
    }

    public final boolean u(int i6, View view) {
        if (view == this.f1722s && this.f1706c == i6) {
            return true;
        }
        if (view == null || !this.f1721r.t0(i6, view)) {
            return false;
        }
        this.f1706c = i6;
        c(i6, view);
        return true;
    }
}
