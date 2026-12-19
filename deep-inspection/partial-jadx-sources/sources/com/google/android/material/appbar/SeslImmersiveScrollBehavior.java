package com.google.android.material.appbar;

import android.animation.ValueAnimator;
import android.app.Activity;
import android.content.Context;
import android.content.res.Resources;
import android.os.CancellationSignal;
import android.os.Looper;
import android.util.AttributeSet;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.view.Window;
import android.view.WindowInsets;
import android.view.WindowInsetsAnimationController;
import android.view.WindowInsetsController;
import android.view.accessibility.AccessibilityManager;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.honeyspace.gesture.datasource.DisplaySource;
import com.sec.android.app.launcher.R;
import f6.i;
import f6.j;
import f6.k;
import q0.p;
import xn.s;
import y0.g;

/* JADX INFO: loaded from: classes.dex */
public final class SeslImmersiveScrollBehavior extends AppBarLayout.Behavior {
    public AppBarLayout D;
    public CoordinatorLayout E;
    public CollapsingToolbarLayout F;
    public Context G;
    public View H;
    public View I;
    public View J;
    public View K;
    public View L;
    public View M;
    public int N;
    public int O;
    public float P;
    public boolean Q;
    public boolean R;
    public CancellationSignal S;
    public WindowInsetsAnimationController T;
    public WindowInsetsController U;
    public i V;
    public WindowInsets W;
    public boolean X;
    public boolean Y;
    public boolean Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public final boolean f4992a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public int f4993b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public ValueAnimator f4994c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public int f4995d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public boolean f4996e0;
    public boolean f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public final g f4997g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public final f6.e f4998h0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public final j f4999i0;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public final k f5000j0;

    public SeslImmersiveScrollBehavior(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.P = 0.0f;
        this.Q = true;
        this.U = null;
        this.V = null;
        this.Z = true;
        this.f4992a0 = true;
        this.f4996e0 = false;
        this.f0 = false;
        this.f4997g0 = new g(this, Looper.getMainLooper(), 4);
        this.f4998h0 = new f6.e(this);
        this.f4999i0 = new j(this);
        this.f5000j0 = new k(this);
        this.G = context;
        Z();
        X();
    }

    public static boolean S(WindowInsets windowInsets) {
        return windowInsets.getDisplayCutout() == null && windowInsets.getInsets(WindowInsets.Type.systemBars()).top == 0;
    }

    @Override // com.google.android.material.appbar.AppBarLayout.BaseBehavior, k0.c
    /* JADX INFO: renamed from: C */
    public final boolean j(CoordinatorLayout coordinatorLayout, AppBarLayout appBarLayout, int i6, int i10, int i11) {
        O();
        return super.j(coordinatorLayout, appBarLayout, i6, i10, i11);
    }

    @Override // com.google.android.material.appbar.AppBarLayout.BaseBehavior, k0.c
    /* JADX INFO: renamed from: D */
    public final void l(CoordinatorLayout coordinatorLayout, AppBarLayout appBarLayout, View view, int i6, int i10, int[] iArr, int i11) {
        this.L = view;
        if (this.S == null) {
            super.l(coordinatorLayout, appBarLayout, view, i6, i10, iArr, i11);
        } else {
            iArr[0] = i6;
            iArr[1] = i10;
        }
    }

    @Override // com.google.android.material.appbar.AppBarLayout.BaseBehavior, k0.c
    /* JADX INFO: renamed from: E */
    public final void m(CoordinatorLayout coordinatorLayout, AppBarLayout appBarLayout, View view, int i6, int i10, int i11, int i12, int i13, int[] iArr) {
        this.L = view;
        super.m(coordinatorLayout, appBarLayout, view, i6, i10, i11, i12, i13, iArr);
    }

    @Override // com.google.android.material.appbar.AppBarLayout.BaseBehavior, k0.c
    /* JADX INFO: renamed from: F */
    public final boolean q(CoordinatorLayout coordinatorLayout, AppBarLayout appBarLayout, View view, View view2, int i6, int i10) {
        WindowInsetsAnimationController windowInsetsAnimationController;
        this.L = view2;
        if (O() && (windowInsetsAnimationController = this.T) == null) {
            View view3 = this.H;
            if (view3 != null && windowInsetsAnimationController == null && this.U == null) {
                this.U = view3.getWindowInsetsController();
            }
            if (this.S == null) {
                this.S = new CancellationSignal();
            }
            int iSystemBars = WindowInsets.Type.systemBars();
            if (!S(this.W)) {
                try {
                    this.U.hide(iSystemBars);
                } catch (IllegalStateException unused) {
                    Log.w("SeslImmersiveScrollBehavior", "startAnimationControlRequest: mWindowInsetsController.hide failed!");
                }
            }
            this.U.setSystemBarsBehavior(2);
            this.U.controlWindowInsetsAnimation(iSystemBars, -1L, null, this.S, this.f4999i0);
        }
        return super.q(coordinatorLayout, appBarLayout, view, view2, i6, i10);
    }

    @Override // com.google.android.material.appbar.AppBarLayout.BaseBehavior, k0.c
    /* JADX INFO: renamed from: G */
    public final void r(CoordinatorLayout coordinatorLayout, AppBarLayout appBarLayout, View view, int i6) {
        this.L = view;
        super.r(coordinatorLayout, appBarLayout, view, i6);
    }

    public final boolean M() {
        boolean z2;
        AppBarLayout appBarLayout;
        if (this.D != null) {
            Context context = this.G;
            if (!(context == null ? false : tm.a.T(context.getResources().getConfiguration()))) {
                if (this.D.getIsMouse()) {
                    U(false, false);
                    return false;
                }
                Context context2 = this.G;
                if (context2 == null ? false : ((AccessibilityManager) context2.getSystemService("accessibility")).isTouchExplorationEnabled()) {
                    Log.i("SeslImmersiveScrollBehavior", "Disable ImmersiveScroll due to accessibility enabled");
                    Y();
                    U(false, true);
                    return false;
                }
                AppBarLayout appBarLayout2 = this.D;
                if (appBarLayout2.O) {
                    U(true, false);
                    try {
                        z2 = this.G.getApplicationContext().getResources().getBoolean(Resources.getSystem().getIdentifier(DisplaySource.CONFIG_NAVBAR_CAN_MOVE, "bool", "android"));
                    } catch (Exception e3) {
                        Log.e("SeslImmersiveScrollBehavior", "ERROR, e : " + e3.getMessage());
                        z2 = true;
                    }
                    boolean zY = z2 ? Y() : true;
                    Context context3 = this.G;
                    if (context3 != null) {
                        Activity activityT = s.t(context3);
                        if (activityT == null && (appBarLayout = this.D) != null) {
                            this.G = appBarLayout.getContext();
                            activityT = s.t(this.D.getContext());
                        }
                        if (activityT != null) {
                            boolean zIsInMultiWindowMode = activityT.isInMultiWindowMode();
                            if (this.Y != zIsInMultiWindowMode) {
                                Q(true);
                                N();
                            }
                            this.Y = zIsInMultiWindowMode;
                            if (zIsInMultiWindowMode) {
                                return false;
                            }
                        }
                    }
                    return zY;
                }
                if (appBarLayout2.P) {
                    N();
                }
                U(false, false);
            }
        }
        return false;
    }

    public final void N() {
        View view = this.H;
        if (view != null) {
            WindowInsets rootWindowInsets = view.getRootWindowInsets();
            this.W = rootWindowInsets;
            if (rootWindowInsets != null) {
                this.X = rootWindowInsets.isVisible(WindowInsets.Type.statusBars()) || this.W.isVisible(WindowInsets.Type.navigationBars());
            }
        }
        WindowInsetsAnimationController windowInsetsAnimationController = this.T;
        if (windowInsetsAnimationController != null) {
            windowInsetsAnimationController.finish(this.X);
        }
        CancellationSignal cancellationSignal = this.S;
        if (cancellationSignal != null) {
            cancellationSignal.cancel();
        }
        this.T = null;
        this.S = null;
        this.X = false;
    }

    public final boolean O() {
        AppBarLayout appBarLayout = this.D;
        if (appBarLayout == null || appBarLayout.N) {
            return false;
        }
        boolean zM = M();
        W(zM);
        X();
        Z();
        return zM;
    }

    public final void P() {
        View view = this.H;
        if (view == null || this.G == null) {
            return;
        }
        this.W = view.getRootWindowInsets();
        this.H.getViewTreeObserver().addOnPreDrawListener(new k0.g(3, this));
        Z();
    }

    public final void Q(boolean z2) {
        if (this.U != null) {
            WindowInsets rootWindowInsets = this.H.getRootWindowInsets();
            this.W = rootWindowInsets;
            if (rootWindowInsets != null) {
                if (!(rootWindowInsets.isVisible(WindowInsets.Type.statusBars()) && this.W.isVisible(WindowInsets.Type.navigationBars())) || R() || z2) {
                    try {
                        this.U.show(WindowInsets.Type.systemBars());
                    } catch (IllegalStateException unused) {
                        Log.w("SeslImmersiveScrollBehavior", "forceRestoreWindowInset: mWindowInsetsController.show failed!");
                    }
                }
            }
        }
    }

    public final boolean R() {
        AppBarLayout appBarLayout = this.D;
        if (appBarLayout != null) {
            if (this.D.getPaddingBottom() + appBarLayout.getBottom() < this.D.g()) {
                return true;
            }
        }
        return false;
    }

    public final boolean T() {
        if (this.W == null) {
            if (this.H == null) {
                this.H = this.D.getRootView();
            }
            this.W = this.H.getRootWindowInsets();
        }
        WindowInsets windowInsets = this.W;
        return windowInsets == null || windowInsets.getInsets(WindowInsets.Type.navigationBars()).bottom != 0;
    }

    public final void U(boolean z2, boolean z3) {
        if (this.Q != z2) {
            this.Q = z2;
            Q(z3);
            W(z2);
            if (z2 != this.D.getCanScroll()) {
                this.D.setCanScroll(z2);
            }
        }
    }

    public final void V(boolean z2) {
        AppBarLayout appBarLayout;
        i4.e.t(" Restore top and bottom areas [Animate] ", z2, "SeslImmersiveScrollBehavior");
        this.Z = z2;
        AppBarLayout appBarLayout2 = this.D;
        g gVar = this.f4997g0;
        if (appBarLayout2 != null && R()) {
            if (gVar.hasMessages(100)) {
                gVar.removeMessages(100);
            }
            gVar.sendEmptyMessageDelayed(100, 100L);
        }
        if (this.M == null || this.K == null || gVar.hasMessages(100) || (appBarLayout = this.D) == null || appBarLayout.O) {
            return;
        }
        this.M.setTranslationY(0.0f);
    }

    public final void W(boolean z2) {
        AppBarLayout appBarLayout;
        View view;
        int i6;
        AppBarLayout appBarLayout2;
        if (this.H == null || (appBarLayout = this.D) == null) {
            return;
        }
        if (this.G == null) {
            Context context = appBarLayout.getContext();
            this.G = context;
            if (context == null) {
                return;
            }
        }
        Activity activityT = s.t(this.G);
        if (activityT == null && (appBarLayout2 = this.D) != null) {
            this.G = appBarLayout2.getContext();
            activityT = s.t(this.D.getContext());
        }
        if (activityT != null) {
            Window window = activityT.getWindow();
            if (z2) {
                WindowInsets windowInsets = this.W;
                if (windowInsets == null || !S(windowInsets)) {
                    this.D.setImmersiveTopInset(this.N);
                } else {
                    this.D.setImmersiveTopInset(0);
                }
                window.setDecorFitsSystemWindows(false);
                window.getDecorView().setFitsSystemWindows(false);
                WindowInsets windowInsets2 = this.W;
                if (windowInsets2 == null || (i6 = windowInsets2.getInsets(WindowInsets.Type.statusBars()).top) == 0 || i6 == this.N) {
                    return;
                }
                this.N = i6;
                this.D.setImmersiveTopInset(i6);
                return;
            }
            this.D.setImmersiveTopInset(0);
            window.setDecorFitsSystemWindows(true);
            window.getDecorView().setFitsSystemWindows(true);
            if (T()) {
                return;
            }
            AppBarLayout appBarLayout3 = this.D;
            if (appBarLayout3 != null && appBarLayout3.getCurrentOrientation() == 2) {
                WindowInsetsController windowInsetsController = this.U;
                if (windowInsetsController == null && (view = this.H) != null && this.T == null && windowInsetsController == null) {
                    this.U = view.getWindowInsetsController();
                }
                WindowInsets rootWindowInsets = this.H.getRootWindowInsets();
                this.W = rootWindowInsets;
                if (this.U == null || rootWindowInsets == null) {
                    return;
                }
                if (rootWindowInsets.getInsets(WindowInsets.Type.statusBars()).top != 0) {
                    try {
                        this.U.hide(WindowInsets.Type.statusBars());
                    } catch (IllegalStateException unused) {
                        Log.w("SeslImmersiveScrollBehavior", "setupDecorsFitSystemWindowState: mWindowInsetsController.hide failed!");
                    }
                }
            }
        }
    }

    public final void X() {
        AppBarLayout appBarLayout = this.D;
        if (appBarLayout == null) {
            return;
        }
        if (this.G == null) {
            Context context = appBarLayout.getContext();
            this.G = context;
            if (context == null) {
                return;
            }
        }
        Resources resources = this.G.getResources();
        ThreadLocal threadLocal = p.f20480a;
        float fA = q0.k.a(resources, R.dimen.sesl_appbar_height_proportion);
        float f10 = 0.0f;
        if (fA != 0.0f) {
            f10 = (this.N / resources.getDisplayMetrics().heightPixels) + fA;
        }
        if (this.Q) {
            AppBarLayout appBarLayout2 = this.D;
            if (appBarLayout2.C || appBarLayout2.E == f10) {
                return;
            }
            appBarLayout2.E = f10;
            appBarLayout2.n();
            return;
        }
        AppBarLayout appBarLayout3 = this.D;
        if (appBarLayout3.C || appBarLayout3.E == fA) {
            return;
        }
        appBarLayout3.E = fA;
        appBarLayout3.n();
    }

    public final boolean Y() {
        AppBarLayout appBarLayout = this.D;
        if (appBarLayout == null) {
            return false;
        }
        int currentOrientation = appBarLayout.getCurrentOrientation();
        if (this.f4995d0 != currentOrientation) {
            this.f4995d0 = currentOrientation;
            Q(true);
            this.f0 = false;
        }
        if (currentOrientation == 1) {
            return true;
        }
        if (currentOrientation == 2) {
            return false;
        }
        Log.e("SeslImmersiveScrollBehavior", "ERROR, e : AppbarLayout Configuration is wrong");
        return false;
    }

    public final void Z() {
        Context context = this.G;
        if (context == null) {
            return;
        }
        Resources resources = context.getResources();
        int identifier = resources.getIdentifier("status_bar_height", "dimen", "android");
        if (identifier > 0) {
            this.N = resources.getDimensionPixelSize(identifier);
        }
        int identifier2 = resources.getIdentifier("navigation_bar_height", "dimen", "android");
        if (identifier2 > 0) {
            this.O = resources.getDimensionPixelSize(identifier2);
        }
        View view = this.H;
        if (view != null) {
            WindowInsets rootWindowInsets = view.getRootWindowInsets();
            this.W = rootWindowInsets;
            if (rootWindowInsets != null) {
                this.O = rootWindowInsets.getInsets(WindowInsets.Type.navigationBars()).bottom;
            }
        }
    }

    @Override // k0.c
    public final void a(MotionEvent motionEvent) {
        boolean z2 = motionEvent.getToolType(0) == 3;
        if (this.R != z2) {
            this.R = z2;
            AppBarLayout appBarLayout = this.D;
            if (appBarLayout != null) {
                appBarLayout.L = z2;
                O();
            }
        }
    }

    @Override // f6.g, k0.c
    public final boolean h(CoordinatorLayout coordinatorLayout, View view, MotionEvent motionEvent) {
        AppBarLayout appBarLayout = (AppBarLayout) view;
        int toolType = motionEvent.getToolType(0);
        if (toolType == 0) {
            return super.h(coordinatorLayout, appBarLayout, motionEvent);
        }
        boolean z2 = toolType == 3;
        if (this.R != z2) {
            this.R = z2;
            appBarLayout.L = z2;
        }
        return super.h(coordinatorLayout, appBarLayout, motionEvent);
    }

    @Override // f6.m
    public final void u(CoordinatorLayout coordinatorLayout, View view, int i6) {
        AppBarLayout appBarLayout = (AppBarLayout) view;
        coordinatorLayout.r(i6, appBarLayout);
        WindowInsetsController windowInsetsController = this.U;
        if (windowInsetsController != null && this.V == null) {
            i iVar = new i(this);
            this.V = iVar;
            windowInsetsController.addOnControllableInsetsChangedListener(iVar);
        }
        AppBarLayout appBarLayout2 = this.D;
        if (appBarLayout2 == null || appBarLayout != appBarLayout2) {
            this.Q = false;
            this.D = appBarLayout;
            this.E = coordinatorLayout;
            appBarLayout.b(this.f4998h0);
            if (!this.D.P) {
                Context context = this.G;
                if (!(context == null ? false : tm.a.T(context.getResources().getConfiguration()))) {
                    this.D.d();
                }
            }
            View rootView = this.D.getRootView();
            this.H = rootView;
            View viewFindViewById = rootView.findViewById(android.R.id.content);
            this.I = viewFindViewById;
            viewFindViewById.setWindowInsetsAnimationCallback(this.f5000j0);
            P();
            O();
            for (int i10 = 0; i10 < appBarLayout.getChildCount(); i10++) {
                View childAt = appBarLayout.getChildAt(i10);
                if (this.F != null) {
                    break;
                }
                if (childAt instanceof CollapsingToolbarLayout) {
                    this.F = (CollapsingToolbarLayout) childAt;
                    break;
                }
            }
            View viewFindViewById2 = coordinatorLayout.findViewById(R.id.bottom_bar_overlay);
            if (this.M == null || viewFindViewById2 != null) {
                this.M = viewFindViewById2;
            }
        }
    }
}
