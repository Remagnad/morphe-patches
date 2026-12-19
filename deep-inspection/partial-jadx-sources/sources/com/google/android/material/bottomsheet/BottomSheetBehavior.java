package com.google.android.material.bottomsheet;

import a.b;
import a4.v;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.os.Parcelable;
import android.support.v4.media.e;
import android.support.v4.media.n;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityNodeInfo;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.customview.widget.g;
import com.honeyspace.transition.data.AppTransitionParams;
import com.sec.android.app.launcher.R;
import f.o;
import f.w0;
import j6.a;
import j6.d;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.WeakHashMap;
import k0.c;
import k0.f;
import r6.p;
import w6.h;
import w6.k;
import y0.k0;
import y0.l0;
import y0.n0;
import y0.o0;
import y0.q0;
import y0.v0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public class BottomSheetBehavior<V extends View> extends c {
    public int A;
    public int B;
    public int C;
    public float D;
    public int E;
    public final float F;
    public boolean G;
    public boolean H;
    public boolean I;
    public int J;
    public g K;
    public boolean L;
    public int M;
    public boolean N;
    public final float O;
    public int P;
    public int Q;
    public int R;
    public WeakReference S;
    public WeakReference T;
    public final ArrayList U;
    public VelocityTracker V;
    public int W;
    public int X;
    public boolean Y;
    public HashMap Z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f5029a;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public int f5030a0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f5031b;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public final a f5032b0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final float f5033c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f5034d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f5035e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f5036f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f5037g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public h f5038h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ColorStateList f5039i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f5040j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f5041k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f5042l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f5043m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final boolean f5044n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final boolean f5045o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final boolean f5046p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final boolean f5047q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final boolean f5048r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final boolean f5049s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final boolean f5050t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f5051u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f5052v;
    public final k w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f5053x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final d f5054y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public ValueAnimator f5055z;

    public BottomSheetBehavior() {
        this.f5029a = 0;
        this.f5031b = true;
        this.f5040j = -1;
        this.f5041k = -1;
        this.f5054y = new d(this);
        this.D = 0.5f;
        this.F = -1.0f;
        this.I = true;
        this.J = 4;
        this.O = 0.1f;
        this.U = new ArrayList();
        this.f5030a0 = -1;
        this.f5032b0 = new a(this);
    }

    public static View w(View view) {
        if (view.getVisibility() != 0) {
            return null;
        }
        WeakHashMap weakHashMap = y0.f25901a;
        if (q0.p(view)) {
            return view;
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            int childCount = viewGroup.getChildCount();
            for (int i6 = 0; i6 < childCount; i6++) {
                View viewW = w(viewGroup.getChildAt(i6));
                if (viewW != null) {
                    return viewW;
                }
            }
        }
        return null;
    }

    public static BottomSheetBehavior x(ViewGroup viewGroup) {
        ViewGroup.LayoutParams layoutParams = viewGroup.getLayoutParams();
        if (!(layoutParams instanceof f)) {
            throw new IllegalArgumentException("The view is not a child of CoordinatorLayout");
        }
        c cVar = ((f) layoutParams).f15998a;
        if (cVar instanceof BottomSheetBehavior) {
            return (BottomSheetBehavior) cVar;
        }
        throw new IllegalArgumentException("The view is not associated with BottomSheetBehavior");
    }

    public static int y(int i6, int i10, int i11, int i12) {
        int childMeasureSpec = ViewGroup.getChildMeasureSpec(i6, i10, i12);
        if (i11 == -1) {
            return childMeasureSpec;
        }
        int mode = View.MeasureSpec.getMode(childMeasureSpec);
        int size = View.MeasureSpec.getSize(childMeasureSpec);
        if (mode == 1073741824) {
            return View.MeasureSpec.makeMeasureSpec(Math.min(size, i11), 1073741824);
        }
        if (size != 0) {
            i11 = Math.min(size, i11);
        }
        return View.MeasureSpec.makeMeasureSpec(i11, Integer.MIN_VALUE);
    }

    public final int A(int i6) {
        if (i6 == 3) {
            return z();
        }
        if (i6 == 4) {
            return this.E;
        }
        if (i6 == 5) {
            return this.R;
        }
        if (i6 == 6) {
            return this.C;
        }
        throw new IllegalArgumentException(e.l("Invalid state to get top offset: ", i6));
    }

    public final void B(boolean z2) {
        if (this.G != z2) {
            this.G = z2;
            if (!z2 && this.J == 5) {
                D(4);
            }
            H();
        }
    }

    public final void C(int i6) {
        boolean z2 = false;
        if (i6 == -1) {
            if (!this.f5035e) {
                this.f5035e = true;
                z2 = true;
            }
        } else if (this.f5035e || this.f5034d != i6) {
            this.f5035e = false;
            this.f5034d = Math.max(0, i6);
            z2 = true;
        }
        if (z2) {
            K();
        }
    }

    /* JADX WARN: Code duplicated, block: B:33:0x0063  */
    public final void D(int i6) {
        boolean z2;
        if (i6 == 1 || i6 == 2) {
            throw new IllegalArgumentException(com.honeyspace.ui.common.parser.a.m(new StringBuilder("STATE_"), i6 == 1 ? "DRAGGING" : "SETTLING", " should not be set externally."));
        }
        if (!this.G && i6 == 5) {
            Log.w("BottomSheetBehavior", "Cannot set state: " + i6);
            return;
        }
        int i10 = (i6 == 6 && this.f5031b && A(i6) <= this.B) ? 3 : i6;
        WeakReference weakReference = this.S;
        if (weakReference == null || weakReference.get() == null) {
            E(i6);
            return;
        }
        View view = (View) this.S.get();
        b bVar = new b(this, view, i10, 7);
        ViewParent parent = view.getParent();
        if (parent != null && parent.isLayoutRequested()) {
            WeakHashMap weakHashMap = y0.f25901a;
            z2 = n0.b(view);
        }
        if (z2) {
            view.post(bVar);
        } else {
            bVar.run();
        }
    }

    public final void E(int i6) {
        View view;
        if (this.J == i6) {
            return;
        }
        this.J = i6;
        WeakReference weakReference = this.S;
        if (weakReference == null || (view = (View) weakReference.get()) == null) {
            return;
        }
        int i10 = 0;
        if (i6 == 3) {
            J(true);
        } else if (i6 == 6 || i6 == 5 || i6 == 4) {
            J(false);
        }
        I(i6);
        while (true) {
            ArrayList arrayList = this.U;
            if (i10 >= arrayList.size()) {
                H();
                return;
            } else {
                ((j6.b) arrayList.get(i10)).c(i6, view);
                i10++;
            }
        }
    }

    public final boolean F(View view, float f10) {
        if (this.H) {
            return true;
        }
        if (view.getTop() < this.E) {
            return false;
        }
        return Math.abs(((f10 * this.O) + ((float) view.getTop())) - ((float) this.E)) / ((float) u()) > 0.5f;
    }

    /* JADX WARN: Code duplicated, block: B:16:0x0032  */
    public final void G(View view, int i6, boolean z2) {
        int iA = A(i6);
        g gVar = this.K;
        boolean z3 = false;
        if (gVar != null) {
            if (!z2) {
                int left = view.getLeft();
                gVar.f1722s = view;
                gVar.f1706c = -1;
                boolean zJ = gVar.j(left, iA, 0, 0);
                if (!zJ && gVar.f1704a == 0 && gVar.f1722s != null) {
                    gVar.f1722s = null;
                }
                if (zJ) {
                    z3 = true;
                }
            } else if (gVar.s(view.getLeft(), iA)) {
                z3 = true;
            }
        }
        if (!z3) {
            E(i6);
            return;
        }
        E(2);
        I(i6);
        this.f5054y.b(i6);
    }

    public final void H() {
        View view;
        int iA;
        WeakReference weakReference = this.S;
        if (weakReference == null || (view = (View) weakReference.get()) == null) {
            return;
        }
        y0.h(AppTransitionParams.TransitionParams.FLAG_DY, view);
        y0.f(0, view);
        y0.h(262144, view);
        y0.f(0, view);
        y0.h(AppTransitionParams.TransitionParams.FLAG_WIDTH, view);
        y0.f(0, view);
        int i6 = this.f5030a0;
        if (i6 != -1) {
            y0.h(i6, view);
            y0.f(0, view);
        }
        int i10 = 6;
        if (!this.f5031b && this.J != 6) {
            String string = view.getResources().getString(R.string.bottomsheet_action_expand_halfway);
            o oVar = new o(i10, this);
            ArrayList arrayListC = y0.c(view);
            int i11 = 0;
            while (true) {
                if (i11 >= arrayListC.size()) {
                    int i12 = 0;
                    int i13 = -1;
                    while (true) {
                        int[] iArr = y0.f25902b;
                        if (i12 >= iArr.length || i13 != -1) {
                            break;
                        }
                        int i14 = iArr[i12];
                        boolean z2 = true;
                        for (int i15 = 0; i15 < arrayListC.size(); i15++) {
                            z2 &= ((z0.f) arrayListC.get(i15)).a() != i14;
                        }
                        if (z2) {
                            i13 = i14;
                        }
                        i12++;
                    }
                    iA = i13;
                    break;
                }
                if (TextUtils.equals(string, ((AccessibilityNodeInfo.AccessibilityAction) ((z0.f) arrayListC.get(i11)).f26198a).getLabel())) {
                    iA = ((z0.f) arrayListC.get(i11)).a();
                    break;
                }
                i11++;
            }
            if (iA != -1) {
                z0.f fVar = new z0.f(null, iA, string, oVar, null);
                View.AccessibilityDelegate accessibilityDelegateA = v0.a(view);
                y0.c cVar = accessibilityDelegateA == null ? null : accessibilityDelegateA instanceof y0.a ? ((y0.a) accessibilityDelegateA).f25820a : new y0.c(accessibilityDelegateA);
                if (cVar == null) {
                    cVar = new y0.c();
                }
                y0.j(view, cVar);
                y0.h(fVar.a(), view);
                y0.c(view).add(fVar);
                y0.f(0, view);
            }
            this.f5030a0 = iA;
        }
        if (this.G) {
            int i16 = 5;
            if (this.J != 5) {
                y0.i(view, z0.f.f26195j, new o(i16, this));
            }
        }
        int i17 = this.J;
        int i18 = 4;
        int i19 = 3;
        if (i17 == 3) {
            y0.i(view, z0.f.f26194i, new o(this.f5031b ? 4 : 6, this));
            return;
        }
        if (i17 == 4) {
            y0.i(view, z0.f.f26193h, new o(this.f5031b ? 3 : 6, this));
        } else {
            if (i17 != 6) {
                return;
            }
            y0.i(view, z0.f.f26194i, new o(i18, this));
            y0.i(view, z0.f.f26193h, new o(i19, this));
        }
    }

    public final void I(int i6) {
        ValueAnimator valueAnimator;
        if (i6 == 2) {
            return;
        }
        boolean z2 = i6 == 3;
        if (this.f5053x != z2) {
            this.f5053x = z2;
            if (this.f5038h == null || (valueAnimator = this.f5055z) == null) {
                return;
            }
            if (valueAnimator.isRunning()) {
                this.f5055z.reverse();
                return;
            }
            float f10 = z2 ? 0.0f : 1.0f;
            this.f5055z.setFloatValues(1.0f - f10, f10);
            this.f5055z.start();
        }
    }

    public final void J(boolean z2) {
        WeakReference weakReference = this.S;
        if (weakReference == null) {
            return;
        }
        ViewParent parent = ((View) weakReference.get()).getParent();
        if (parent instanceof CoordinatorLayout) {
            CoordinatorLayout coordinatorLayout = (CoordinatorLayout) parent;
            int childCount = coordinatorLayout.getChildCount();
            if (z2) {
                if (this.Z != null) {
                    return;
                } else {
                    this.Z = new HashMap(childCount);
                }
            }
            for (int i6 = 0; i6 < childCount; i6++) {
                View childAt = coordinatorLayout.getChildAt(i6);
                if (childAt != this.S.get() && z2) {
                    this.Z.put(childAt, Integer.valueOf(childAt.getImportantForAccessibility()));
                }
            }
            if (z2) {
                return;
            }
            this.Z = null;
        }
    }

    public final void K() {
        View view;
        if (this.S != null) {
            t();
            if (this.J != 4 || (view = (View) this.S.get()) == null) {
                return;
            }
            view.requestLayout();
        }
    }

    @Override // k0.c
    public final void d(f fVar) {
        this.S = null;
        this.K = null;
    }

    @Override // k0.c
    public final void g() {
        this.S = null;
        this.K = null;
    }

    @Override // k0.c
    public final boolean h(CoordinatorLayout coordinatorLayout, View view, MotionEvent motionEvent) {
        g gVar;
        if (!view.isShown() || !this.I) {
            this.L = true;
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.W = -1;
            VelocityTracker velocityTracker = this.V;
            if (velocityTracker != null) {
                velocityTracker.recycle();
                this.V = null;
            }
        }
        if (this.V == null) {
            this.V = VelocityTracker.obtain();
        }
        this.V.addMovement(motionEvent);
        if (actionMasked == 0) {
            int x2 = (int) motionEvent.getX();
            this.X = (int) motionEvent.getY();
            if (this.J != 2) {
                WeakReference weakReference = this.T;
                View view2 = weakReference != null ? (View) weakReference.get() : null;
                if (view2 != null && coordinatorLayout.p(x2, view2, this.X)) {
                    this.W = motionEvent.getPointerId(motionEvent.getActionIndex());
                    this.Y = true;
                }
            }
            this.L = this.W == -1 && !coordinatorLayout.p(x2, view, this.X);
        } else if (actionMasked == 1 || actionMasked == 3) {
            this.Y = false;
            this.W = -1;
            if (this.L) {
                this.L = false;
                return false;
            }
        }
        if (!this.L && (gVar = this.K) != null && gVar.t(motionEvent)) {
            return true;
        }
        WeakReference weakReference2 = this.T;
        View view3 = weakReference2 != null ? (View) weakReference2.get() : null;
        return (actionMasked != 2 || view3 == null || this.L || this.J == 1 || coordinatorLayout.p((int) motionEvent.getX(), view3, (int) motionEvent.getY()) || this.K == null || Math.abs(((float) this.X) - motionEvent.getY()) <= ((float) this.K.f1705b)) ? false : true;
    }

    @Override // k0.c
    public final boolean i(CoordinatorLayout coordinatorLayout, View view, int i6) {
        WeakHashMap weakHashMap = y0.f25901a;
        if (k0.b(coordinatorLayout) && !k0.b(view)) {
            view.setFitsSystemWindows(true);
        }
        int i10 = 0;
        if (this.S == null) {
            this.f5036f = coordinatorLayout.getResources().getDimensionPixelSize(R.dimen.design_bottom_sheet_peek_height_min);
            boolean z2 = (this.f5043m || this.f5035e) ? false : true;
            if (this.f5044n || this.f5045o || this.f5046p || this.f5048r || this.f5049s || this.f5050t || z2) {
                q0.u(view, new n(21, new w0(this, z2), new p(l0.f(view), view.getPaddingTop(), l0.e(view), view.getPaddingBottom())));
                if (n0.b(view)) {
                    o0.c(view);
                } else {
                    view.addOnAttachStateChangeListener(new r6.o());
                }
            }
            this.S = new WeakReference(view);
            h hVar = this.f5038h;
            if (hVar != null) {
                k0.q(view, hVar);
                h hVar2 = this.f5038h;
                float fI = this.F;
                if (fI == -1.0f) {
                    fI = q0.i(view);
                }
                hVar2.j(fI);
                boolean z3 = this.J == 3;
                this.f5053x = z3;
                h hVar3 = this.f5038h;
                float f10 = z3 ? 0.0f : 1.0f;
                w6.g gVar = hVar3.f24705e;
                if (gVar.f24693j != f10) {
                    gVar.f24693j = f10;
                    hVar3.f24709k = true;
                    hVar3.invalidateSelf();
                }
            } else {
                ColorStateList colorStateList = this.f5039i;
                if (colorStateList != null) {
                    q0.q(view, colorStateList);
                }
            }
            H();
            if (k0.c(view) == 0) {
                k0.s(view, 1);
            }
        }
        if (this.K == null) {
            this.K = new g(coordinatorLayout.getContext(), coordinatorLayout, this.f5032b0);
        }
        int top = view.getTop();
        coordinatorLayout.r(i6, view);
        this.Q = coordinatorLayout.getWidth();
        this.R = coordinatorLayout.getHeight();
        int height = view.getHeight();
        this.P = height;
        int i11 = this.R;
        int i12 = i11 - height;
        int i13 = this.f5052v;
        if (i12 < i13) {
            if (this.f5047q) {
                this.P = i11;
            } else {
                this.P = i11 - i13;
            }
        }
        this.B = Math.max(0, i11 - this.P);
        this.C = (int) ((1.0f - this.D) * this.R);
        t();
        int i14 = this.J;
        if (i14 == 3) {
            view.offsetTopAndBottom(z());
        } else if (i14 == 6) {
            view.offsetTopAndBottom(this.C);
        } else if (this.G && i14 == 5) {
            view.offsetTopAndBottom(this.R);
        } else if (i14 == 4) {
            view.offsetTopAndBottom(this.E);
        } else if (i14 == 1 || i14 == 2) {
            view.offsetTopAndBottom(top - view.getTop());
        }
        this.T = new WeakReference(w(view));
        while (true) {
            ArrayList arrayList = this.U;
            if (i10 >= arrayList.size()) {
                return true;
            }
            ((j6.b) arrayList.get(i10)).a(view);
            i10++;
        }
    }

    @Override // k0.c
    public final boolean j(CoordinatorLayout coordinatorLayout, View view, int i6, int i10, int i11) {
        ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) view.getLayoutParams();
        view.measure(y(i6, coordinatorLayout.getPaddingRight() + coordinatorLayout.getPaddingLeft() + marginLayoutParams.leftMargin + marginLayoutParams.rightMargin + i10, this.f5040j, marginLayoutParams.width), y(i11, coordinatorLayout.getPaddingBottom() + coordinatorLayout.getPaddingTop() + marginLayoutParams.topMargin + marginLayoutParams.bottomMargin + 0, this.f5041k, marginLayoutParams.height));
        return true;
    }

    @Override // k0.c
    public final boolean k(View view, View view2, float f10) {
        WeakReference weakReference = this.T;
        return (weakReference == null || view2 != weakReference.get() || this.J == 3) ? false : true;
    }

    @Override // k0.c
    public final void l(CoordinatorLayout coordinatorLayout, View view, View view2, int i6, int i10, int[] iArr, int i11) {
        if (i11 == 1) {
            return;
        }
        WeakReference weakReference = this.T;
        if (view2 != (weakReference != null ? (View) weakReference.get() : null)) {
            return;
        }
        int top = view.getTop();
        int i12 = top - i10;
        if (i10 > 0) {
            if (i12 < z()) {
                int iZ = top - z();
                iArr[1] = iZ;
                int i13 = -iZ;
                WeakHashMap weakHashMap = y0.f25901a;
                view.offsetTopAndBottom(i13);
                E(3);
            } else {
                if (!this.I) {
                    return;
                }
                iArr[1] = i10;
                WeakHashMap weakHashMap2 = y0.f25901a;
                view.offsetTopAndBottom(-i10);
                E(1);
            }
        } else if (i10 < 0 && !view2.canScrollVertically(-1)) {
            int i14 = this.E;
            if (i12 > i14 && !this.G) {
                int i15 = top - i14;
                iArr[1] = i15;
                int i16 = -i15;
                WeakHashMap weakHashMap3 = y0.f25901a;
                view.offsetTopAndBottom(i16);
                E(4);
            } else {
                if (!this.I) {
                    return;
                }
                iArr[1] = i10;
                WeakHashMap weakHashMap4 = y0.f25901a;
                view.offsetTopAndBottom(-i10);
                E(1);
            }
        }
        v(view.getTop());
        this.M = i10;
        this.N = true;
    }

    @Override // k0.c
    public final void m(CoordinatorLayout coordinatorLayout, View view, View view2, int i6, int i10, int i11, int i12, int i13, int[] iArr) {
    }

    @Override // k0.c
    public final void o(View view, Parcelable parcelable) {
        j6.c cVar = (j6.c) parcelable;
        int i6 = this.f5029a;
        if (i6 != 0) {
            if (i6 == -1 || (i6 & 1) == 1) {
                this.f5034d = cVar.f14860j;
            }
            if (i6 == -1 || (i6 & 2) == 2) {
                this.f5031b = cVar.f14861k;
            }
            if (i6 == -1 || (i6 & 4) == 4) {
                this.G = cVar.f14862l;
            }
            if (i6 == -1 || (i6 & 8) == 8) {
                this.H = cVar.f14863m;
            }
        }
        int i10 = cVar.f14859i;
        if (i10 == 1 || i10 == 2) {
            this.J = 4;
        } else {
            this.J = i10;
        }
    }

    @Override // k0.c
    public final Parcelable p(View view) {
        return new j6.c(View.BaseSavedState.EMPTY_STATE, this);
    }

    @Override // k0.c
    public final boolean q(CoordinatorLayout coordinatorLayout, View view, View view2, View view3, int i6, int i10) {
        this.M = 0;
        this.N = false;
        return (i6 & 2) != 0;
    }

    /* JADX WARN: Code duplicated, block: B:30:0x0054  */
    /* JADX WARN: Code duplicated, block: B:32:0x0058  */
    /* JADX WARN: Code duplicated, block: B:34:0x0060  */
    /* JADX WARN: Code duplicated, block: B:37:0x0072  */
    /* JADX WARN: Code duplicated, block: B:39:0x0076  */
    /* JADX WARN: Code duplicated, block: B:42:0x0081  */
    /* JADX WARN: Code duplicated, block: B:45:0x0091  */
    /* JADX WARN: Code duplicated, block: B:48:0x0096  */
    /* JADX WARN: Code duplicated, block: B:50:0x00ab  */
    /* JADX WARN: Code duplicated, block: B:51:0x00ad  */
    @Override // k0.c
    public final void r(CoordinatorLayout coordinatorLayout, View view, View view2, int i6) {
        int top;
        int top2;
        int i10;
        float yVelocity;
        int i11 = 3;
        if (view.getTop() == z()) {
            E(3);
            return;
        }
        WeakReference weakReference = this.T;
        if (weakReference != null && view2 == weakReference.get() && this.N) {
            if (this.M > 0) {
                if (!this.f5031b && view.getTop() > this.C) {
                    i11 = 6;
                }
            } else if (this.G) {
                VelocityTracker velocityTracker = this.V;
                if (velocityTracker == null) {
                    yVelocity = 0.0f;
                } else {
                    velocityTracker.computeCurrentVelocity(1000, this.f5033c);
                    yVelocity = this.V.getYVelocity(this.W);
                }
                if (F(view, yVelocity)) {
                    i11 = 5;
                } else if (this.M == 0) {
                    top2 = view.getTop();
                    if (this.f5031b) {
                        i10 = this.C;
                        if (top2 < i10) {
                            if (top2 >= Math.abs(top2 - this.E)) {
                            }
                        } else if (Math.abs(top2 - i10) < Math.abs(top2 - this.E)) {
                            i11 = 4;
                        }
                        i11 = 6;
                    } else if (Math.abs(top2 - this.B) >= Math.abs(top2 - this.E)) {
                        i11 = 4;
                    }
                } else {
                    if (!this.f5031b) {
                        top = view.getTop();
                        if (Math.abs(top - this.C) < Math.abs(top - this.E)) {
                            i11 = 6;
                        }
                    }
                    i11 = 4;
                }
            } else if (this.M == 0) {
                top2 = view.getTop();
                if (this.f5031b) {
                    i10 = this.C;
                    if (top2 < i10) {
                        if (top2 >= Math.abs(top2 - this.E)) {
                        }
                    } else if (Math.abs(top2 - i10) < Math.abs(top2 - this.E)) {
                        i11 = 4;
                    }
                    i11 = 6;
                } else if (Math.abs(top2 - this.B) >= Math.abs(top2 - this.E)) {
                    i11 = 4;
                }
            } else {
                if (!this.f5031b) {
                    top = view.getTop();
                    if (Math.abs(top - this.C) < Math.abs(top - this.E)) {
                        i11 = 6;
                    }
                }
                i11 = 4;
            }
            G(view, i11, false);
            this.N = false;
        }
    }

    @Override // k0.c
    public final boolean s(CoordinatorLayout coordinatorLayout, View view, MotionEvent motionEvent) {
        boolean z2 = false;
        if (!view.isShown()) {
            return false;
        }
        int actionMasked = motionEvent.getActionMasked();
        int i6 = this.J;
        if (i6 == 1 && actionMasked == 0) {
            return true;
        }
        g gVar = this.K;
        if (gVar != null && (this.I || i6 == 1)) {
            gVar.m(motionEvent);
        }
        if (actionMasked == 0) {
            this.W = -1;
            VelocityTracker velocityTracker = this.V;
            if (velocityTracker != null) {
                velocityTracker.recycle();
                this.V = null;
            }
        }
        if (this.V == null) {
            this.V = VelocityTracker.obtain();
        }
        this.V.addMovement(motionEvent);
        if (this.K != null && (this.I || this.J == 1)) {
            z2 = true;
        }
        if (z2 && actionMasked == 2 && !this.L) {
            float fAbs = Math.abs(this.X - motionEvent.getY());
            g gVar2 = this.K;
            if (fAbs > gVar2.f1705b) {
                gVar2.c(motionEvent.getPointerId(motionEvent.getActionIndex()), view);
            }
        }
        return !this.L;
    }

    public final void t() {
        int iU = u();
        if (this.f5031b) {
            this.E = Math.max(this.R - iU, this.B);
        } else {
            this.E = this.R - iU;
        }
    }

    public final int u() {
        int iMin;
        int i6;
        int i10;
        if (this.f5035e) {
            iMin = Math.min(Math.max(this.f5036f, this.R - ((this.Q * 9) / 16)), this.P);
            i6 = this.f5051u;
        } else {
            if (!this.f5043m && !this.f5044n && (i10 = this.f5042l) > 0) {
                return Math.max(this.f5034d, i10 + this.f5037g);
            }
            iMin = this.f5034d;
            i6 = this.f5051u;
        }
        return iMin + i6;
    }

    public final void v(int i6) {
        View view = (View) this.S.get();
        if (view != null) {
            ArrayList arrayList = this.U;
            if (arrayList.isEmpty()) {
                return;
            }
            int i10 = this.E;
            if (i6 <= i10 && i10 != z()) {
                z();
            }
            for (int i11 = 0; i11 < arrayList.size(); i11++) {
                ((j6.b) arrayList.get(i11)).b(view);
            }
        }
    }

    public final int z() {
        if (this.f5031b) {
            return this.B;
        }
        return Math.max(this.A, this.f5047q ? 0 : this.f5052v);
    }

    public BottomSheetBehavior(Context context, AttributeSet attributeSet) {
        int i6;
        super(0);
        this.f5029a = 0;
        this.f5031b = true;
        this.f5040j = -1;
        this.f5041k = -1;
        this.f5054y = new d(this);
        this.D = 0.5f;
        this.F = -1.0f;
        this.I = true;
        this.J = 4;
        this.O = 0.1f;
        this.U = new ArrayList();
        this.f5030a0 = -1;
        this.f5032b0 = new a(this);
        this.f5037g = context.getResources().getDimensionPixelSize(R.dimen.mtrl_min_touch_target_size);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d6.a.f8338d);
        int i10 = 3;
        if (typedArrayObtainStyledAttributes.hasValue(3)) {
            this.f5039i = k9.a.E(context, typedArrayObtainStyledAttributes, 3);
        }
        if (typedArrayObtainStyledAttributes.hasValue(20)) {
            this.w = new k(k.b(context, attributeSet, R.attr.bottomSheetStyle, 2132018415));
        }
        k kVar = this.w;
        if (kVar != null) {
            h hVar = new h(kVar);
            this.f5038h = hVar;
            hVar.i(context);
            ColorStateList colorStateList = this.f5039i;
            if (colorStateList != null) {
                this.f5038h.k(colorStateList);
            } else {
                TypedValue typedValue = new TypedValue();
                context.getTheme().resolveAttribute(android.R.attr.colorBackground, typedValue, true);
                this.f5038h.setTint(typedValue.data);
            }
        }
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        this.f5055z = valueAnimatorOfFloat;
        valueAnimatorOfFloat.setDuration(500L);
        this.f5055z.addUpdateListener(new v(i10, this));
        this.F = typedArrayObtainStyledAttributes.getDimension(2, -1.0f);
        if (typedArrayObtainStyledAttributes.hasValue(0)) {
            this.f5040j = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, -1);
        }
        if (typedArrayObtainStyledAttributes.hasValue(1)) {
            this.f5041k = typedArrayObtainStyledAttributes.getDimensionPixelSize(1, -1);
        }
        TypedValue typedValuePeekValue = typedArrayObtainStyledAttributes.peekValue(9);
        if (typedValuePeekValue != null && (i6 = typedValuePeekValue.data) == -1) {
            C(i6);
        } else {
            C(typedArrayObtainStyledAttributes.getDimensionPixelSize(9, -1));
        }
        B(typedArrayObtainStyledAttributes.getBoolean(8, false));
        this.f5043m = typedArrayObtainStyledAttributes.getBoolean(12, false);
        boolean z2 = typedArrayObtainStyledAttributes.getBoolean(6, true);
        if (this.f5031b != z2) {
            this.f5031b = z2;
            if (this.S != null) {
                t();
            }
            E((this.f5031b && this.J == 6) ? 3 : this.J);
            H();
        }
        this.H = typedArrayObtainStyledAttributes.getBoolean(11, false);
        this.I = typedArrayObtainStyledAttributes.getBoolean(4, true);
        this.f5029a = typedArrayObtainStyledAttributes.getInt(10, 0);
        float f10 = typedArrayObtainStyledAttributes.getFloat(7, 0.5f);
        if (f10 > 0.0f && f10 < 1.0f) {
            this.D = f10;
            if (this.S != null) {
                this.C = (int) ((1.0f - f10) * this.R);
            }
            TypedValue typedValuePeekValue2 = typedArrayObtainStyledAttributes.peekValue(5);
            if (typedValuePeekValue2 != null && typedValuePeekValue2.type == 16) {
                int i11 = typedValuePeekValue2.data;
                if (i11 >= 0) {
                    this.A = i11;
                } else {
                    throw new IllegalArgumentException("offset must be greater than or equal to 0");
                }
            } else {
                int dimensionPixelOffset = typedArrayObtainStyledAttributes.getDimensionPixelOffset(5, 0);
                if (dimensionPixelOffset >= 0) {
                    this.A = dimensionPixelOffset;
                } else {
                    throw new IllegalArgumentException("offset must be greater than or equal to 0");
                }
            }
            this.f5044n = typedArrayObtainStyledAttributes.getBoolean(16, false);
            this.f5045o = typedArrayObtainStyledAttributes.getBoolean(17, false);
            this.f5046p = typedArrayObtainStyledAttributes.getBoolean(18, false);
            this.f5047q = typedArrayObtainStyledAttributes.getBoolean(19, true);
            this.f5048r = typedArrayObtainStyledAttributes.getBoolean(13, false);
            this.f5049s = typedArrayObtainStyledAttributes.getBoolean(14, false);
            this.f5050t = typedArrayObtainStyledAttributes.getBoolean(15, false);
            typedArrayObtainStyledAttributes.recycle();
            this.f5033c = ViewConfiguration.get(context).getScaledMaximumFlingVelocity();
            return;
        }
        throw new IllegalArgumentException("ratio must be a float value between 0 and 1");
    }
}
