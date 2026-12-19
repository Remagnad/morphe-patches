package androidx.appcompat.widget;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.Log;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewPropertyAnimator;
import android.view.Window;
import android.view.WindowInsets;
import android.widget.FrameLayout;
import android.widget.OverScroller;
import com.sec.android.app.launcher.R;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public class ActionBarOverlayLayout extends ViewGroup implements e1, y0.u, y0.v {
    public static final int[] H = {R.attr.actionBarSize, android.R.attr.windowContentOverlay};
    public g A;
    public OverScroller B;
    public ViewPropertyAnimator C;
    public final e D;
    public final f E;
    public final f F;
    public final y0.w G;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f755e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f756h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public ContentFrameLayout f757i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public ActionBarContainer f758j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public f1 f759k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Drawable f760l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f761m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f762n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f763o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f764p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f765q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f766r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f767s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final Rect f768t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final Rect f769u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final Rect f770v;
    public y0.y1 w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public y0.y1 f771x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public y0.y1 f772y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public y0.y1 f773z;

    public ActionBarOverlayLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f756h = 0;
        this.f768t = new Rect();
        this.f769u = new Rect();
        this.f770v = new Rect();
        new Rect();
        new Rect();
        new Rect();
        new Rect();
        y0.y1 y1Var = y0.y1.f25904b;
        this.w = y1Var;
        this.f771x = y1Var;
        this.f772y = y1Var;
        this.f773z = y1Var;
        this.D = new e(0, this);
        this.E = new f(this, 0);
        this.F = new f(this, 1);
        i(context);
        this.G = new y0.w(0);
    }

    public static boolean a(FrameLayout frameLayout, Rect rect, boolean z2) {
        boolean z3;
        h hVar = (h) frameLayout.getLayoutParams();
        int i6 = ((ViewGroup.MarginLayoutParams) hVar).leftMargin;
        int i10 = rect.left;
        if (i6 != i10) {
            ((ViewGroup.MarginLayoutParams) hVar).leftMargin = i10;
            z3 = true;
        } else {
            z3 = false;
        }
        int i11 = ((ViewGroup.MarginLayoutParams) hVar).topMargin;
        int i12 = rect.top;
        if (i11 != i12) {
            ((ViewGroup.MarginLayoutParams) hVar).topMargin = i12;
            z3 = true;
        }
        int i13 = ((ViewGroup.MarginLayoutParams) hVar).rightMargin;
        int i14 = rect.right;
        if (i13 != i14) {
            ((ViewGroup.MarginLayoutParams) hVar).rightMargin = i14;
            z3 = true;
        }
        if (z2) {
            int i15 = ((ViewGroup.MarginLayoutParams) hVar).bottomMargin;
            int i16 = rect.bottom;
            if (i15 != i16) {
                ((ViewGroup.MarginLayoutParams) hVar).bottomMargin = i16;
                return true;
            }
        }
        return z3;
    }

    @Override // y0.u
    public final void b(int i6, View view) {
        if (i6 == 0) {
            onStopNestedScroll(view);
        }
    }

    @Override // y0.v
    public final void c(View view, int i6, int i10, int i11, int i12, int i13, int[] iArr) {
        d(view, i6, i10, i11, i12, i13);
    }

    @Override // android.view.ViewGroup
    public final boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof h;
    }

    @Override // y0.u
    public final void d(View view, int i6, int i10, int i11, int i12, int i13) {
        if (i13 == 0) {
            onNestedScroll(view, i6, i10, i11, i12);
        }
    }

    @Override // android.view.View
    public final void draw(Canvas canvas) {
        int translationY;
        super.draw(canvas);
        if (this.f760l == null || this.f761m) {
            return;
        }
        if (this.f758j.getVisibility() == 0) {
            translationY = (int) (this.f758j.getTranslationY() + this.f758j.getBottom() + 0.5f);
        } else {
            translationY = 0;
        }
        this.f760l.setBounds(0, translationY, getWidth(), this.f760l.getIntrinsicHeight() + translationY);
        this.f760l.draw(canvas);
    }

    @Override // y0.u
    public final boolean e(View view, View view2, int i6, int i10) {
        return i10 == 0 && onStartNestedScroll(view, view2, i6);
    }

    @Override // y0.u
    public final void f(View view, View view2, int i6, int i10) {
        if (i10 == 0) {
            onNestedScrollAccepted(view, view2, i6);
        }
    }

    @Override // android.view.View
    public final boolean fitSystemWindows(Rect rect) {
        return super.fitSystemWindows(rect);
    }

    @Override // y0.u
    public final void g(View view, int i6, int i10, int[] iArr, int i11) {
        if (i11 == 0) {
            onNestedPreScroll(view, i6, i10, iArr);
        }
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return new h();
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new h(getContext(), attributeSet);
    }

    public int getActionBarHideOffset() {
        ActionBarContainer actionBarContainer = this.f758j;
        if (actionBarContainer != null) {
            return -((int) actionBarContainer.getTranslationY());
        }
        return 0;
    }

    @Override // android.view.ViewGroup
    public int getNestedScrollAxes() {
        y0.w wVar = this.G;
        return wVar.f25895b | wVar.f25894a;
    }

    public CharSequence getTitle() {
        k();
        return ((s4) this.f759k).f1291a.getTitle();
    }

    public final void h() {
        removeCallbacks(this.E);
        removeCallbacks(this.F);
        ViewPropertyAnimator viewPropertyAnimator = this.C;
        if (viewPropertyAnimator != null) {
            viewPropertyAnimator.cancel();
        }
    }

    public final void i(Context context) {
        TypedArray typedArrayObtainStyledAttributes = getContext().getTheme().obtainStyledAttributes(H);
        this.f755e = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, 0);
        Drawable drawable = typedArrayObtainStyledAttributes.getDrawable(1);
        this.f760l = drawable;
        setWillNotDraw(drawable == null);
        typedArrayObtainStyledAttributes.recycle();
        this.f761m = context.getApplicationInfo().targetSdkVersion < 19;
        this.B = new OverScroller(context);
    }

    public final void j(int i6) {
        k();
        if (i6 == 2) {
            ((s4) this.f759k).getClass();
            Log.i("ToolbarWidgetWrapper", "Progress display unsupported");
        } else if (i6 == 5) {
            ((s4) this.f759k).getClass();
            Log.i("ToolbarWidgetWrapper", "Progress display unsupported");
        } else {
            if (i6 != 109) {
                return;
            }
            setOverlayMode(true);
        }
    }

    public final void k() {
        f1 wrapper;
        if (this.f757i == null) {
            this.f757i = (ContentFrameLayout) findViewById(R.id.action_bar_activity_content);
            this.f758j = (ActionBarContainer) findViewById(R.id.action_bar_container);
            KeyEvent.Callback callbackFindViewById = findViewById(R.id.action_bar);
            if (callbackFindViewById instanceof f1) {
                wrapper = (f1) callbackFindViewById;
            } else {
                if (!(callbackFindViewById instanceof Toolbar)) {
                    throw new IllegalStateException("Can't make a decor toolbar out of ".concat(callbackFindViewById.getClass().getSimpleName()));
                }
                wrapper = ((Toolbar) callbackFindViewById).getWrapper();
            }
            this.f759k = wrapper;
        }
    }

    public final void l(k.l lVar, f.y yVar) {
        k();
        s4 s4Var = (s4) this.f759k;
        n nVar = s4Var.f1303m;
        Toolbar toolbar = s4Var.f1291a;
        if (nVar == null) {
            s4Var.f1303m = new n(toolbar.getContext());
        }
        n nVar2 = s4Var.f1303m;
        nVar2.f1172k = yVar;
        if (lVar == null && toolbar.f919e == null) {
            return;
        }
        toolbar.e();
        k.l lVar2 = toolbar.f919e.f774v;
        if (lVar2 == lVar) {
            return;
        }
        if (lVar2 != null) {
            lVar2.r(toolbar.R);
            lVar2.r(toolbar.S);
        }
        if (toolbar.S == null) {
            toolbar.S = new o4(toolbar);
        }
        nVar2.w = true;
        if (lVar != null) {
            lVar.b(nVar2, toolbar.f930p);
            lVar.b(toolbar.S, toolbar.f930p);
        } else {
            nVar2.i(toolbar.f930p, null);
            toolbar.S.i(toolbar.f930p, null);
            nVar2.g();
            toolbar.S.g();
        }
        toolbar.f919e.setPopupTheme(toolbar.f931q);
        toolbar.f919e.setPresenter(nVar2);
        toolbar.R = nVar2;
        toolbar.r();
    }

    @Override // android.view.View
    public final WindowInsets onApplyWindowInsets(WindowInsets windowInsets) {
        k();
        y0.y1 y1VarF = y0.y1.f(this, windowInsets);
        boolean zA = a(this.f758j, new Rect(y1VarF.b(), y1VarF.d(), y1VarF.c(), y1VarF.a()), false);
        WeakHashMap weakHashMap = y0.y0.f25901a;
        Rect rect = this.f768t;
        y0.q0.b(this, y1VarF, rect);
        int i6 = rect.left;
        int i10 = rect.top;
        int i11 = rect.right;
        int i12 = rect.bottom;
        y0.w1 w1Var = y1VarF.f25905a;
        y0.y1 y1VarI = w1Var.i(i6, i10, i11, i12);
        this.w = y1VarI;
        boolean z2 = true;
        if (!this.f771x.equals(y1VarI)) {
            this.f771x = this.w;
            zA = true;
        }
        Rect rect2 = this.f769u;
        if (rect2.equals(rect)) {
            z2 = zA;
        } else {
            rect2.set(rect);
        }
        if (z2) {
            requestLayout();
        }
        return w1Var.a().f25905a.c().f25905a.b().e();
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        i(getContext());
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y0.o0.c(this);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        h();
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        int childCount = getChildCount();
        int paddingLeft = getPaddingLeft();
        int paddingTop = getPaddingTop();
        for (int i13 = 0; i13 < childCount; i13++) {
            View childAt = getChildAt(i13);
            if (childAt.getVisibility() != 8) {
                h hVar = (h) childAt.getLayoutParams();
                int measuredWidth = childAt.getMeasuredWidth();
                int measuredHeight = childAt.getMeasuredHeight();
                int i14 = ((ViewGroup.MarginLayoutParams) hVar).leftMargin + paddingLeft;
                int i15 = ((ViewGroup.MarginLayoutParams) hVar).topMargin + paddingTop;
                childAt.layout(i14, i15, measuredWidth + i14, measuredHeight + i15);
            }
        }
    }

    @Override // android.view.View
    public final void onMeasure(int i6, int i10) {
        int measuredHeight;
        k();
        measureChildWithMargins(this.f758j, i6, 0, i10, 0);
        h hVar = (h) this.f758j.getLayoutParams();
        int iMax = Math.max(0, this.f758j.getMeasuredWidth() + ((ViewGroup.MarginLayoutParams) hVar).leftMargin + ((ViewGroup.MarginLayoutParams) hVar).rightMargin);
        int iMax2 = Math.max(0, this.f758j.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) hVar).topMargin + ((ViewGroup.MarginLayoutParams) hVar).bottomMargin);
        int iCombineMeasuredStates = View.combineMeasuredStates(0, this.f758j.getMeasuredState());
        WeakHashMap weakHashMap = y0.y0.f25901a;
        boolean z2 = (y0.k0.g(this) & 256) != 0;
        if (z2) {
            measuredHeight = this.f755e;
            if (this.f763o && this.f758j.getTabContainer() != null) {
                measuredHeight += this.f755e;
            }
        } else {
            measuredHeight = this.f758j.getVisibility() != 8 ? this.f758j.getMeasuredHeight() : 0;
        }
        Rect rect = this.f768t;
        Rect rect2 = this.f770v;
        rect2.set(rect);
        y0.y1 y1Var = this.w;
        this.f772y = y1Var;
        if (this.f762n || z2) {
            r0.c cVarA = r0.c.a(y1Var.b(), this.f772y.d() + measuredHeight, this.f772y.c(), this.f772y.a() + 0);
            y0.p1 p1Var = new y0.p1(this.f772y);
            p1Var.d(cVarA);
            this.f772y = p1Var.b();
        } else {
            rect2.top += measuredHeight;
            rect2.bottom += 0;
            this.f772y = y1Var.f25905a.i(0, measuredHeight, 0, 0);
        }
        a(this.f757i, rect2, true);
        if (!this.f773z.equals(this.f772y)) {
            y0.y1 y1Var2 = this.f772y;
            this.f773z = y1Var2;
            y0.y0.b(this.f757i, y1Var2);
        }
        measureChildWithMargins(this.f757i, i6, 0, i10, 0);
        h hVar2 = (h) this.f757i.getLayoutParams();
        int iMax3 = Math.max(iMax, this.f757i.getMeasuredWidth() + ((ViewGroup.MarginLayoutParams) hVar2).leftMargin + ((ViewGroup.MarginLayoutParams) hVar2).rightMargin);
        int iMax4 = Math.max(iMax2, this.f757i.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) hVar2).topMargin + ((ViewGroup.MarginLayoutParams) hVar2).bottomMargin);
        int iCombineMeasuredStates2 = View.combineMeasuredStates(iCombineMeasuredStates, this.f757i.getMeasuredState());
        setMeasuredDimension(View.resolveSizeAndState(Math.max(getPaddingRight() + getPaddingLeft() + iMax3, getSuggestedMinimumWidth()), i6, iCombineMeasuredStates2), View.resolveSizeAndState(Math.max(getPaddingBottom() + getPaddingTop() + iMax4, getSuggestedMinimumHeight()), i10, iCombineMeasuredStates2 << 16));
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final boolean onNestedFling(View view, float f10, float f11, boolean z2) {
        if (!this.f764p || !z2) {
            return false;
        }
        this.B.fling(0, 0, 0, (int) f11, 0, 0, Integer.MIN_VALUE, Integer.MAX_VALUE);
        if (this.B.getFinalY() > this.f758j.getHeight()) {
            h();
            this.F.run();
        } else {
            h();
            this.E.run();
        }
        this.f765q = true;
        return true;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final boolean onNestedPreFling(View view, float f10, float f11) {
        return false;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void onNestedPreScroll(View view, int i6, int i10, int[] iArr) {
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void onNestedScroll(View view, int i6, int i10, int i11, int i12) {
        int i13 = this.f766r + i10;
        this.f766r = i13;
        setActionBarHideOffset(i13);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void onNestedScrollAccepted(View view, View view2, int i6) {
        f.c1 c1Var;
        j.m mVar;
        this.G.f25894a = i6;
        this.f766r = getActionBarHideOffset();
        h();
        g gVar = this.A;
        if (gVar == null || (mVar = (c1Var = (f.c1) gVar).f9950s) == null) {
            return;
        }
        mVar.a();
        c1Var.f9950s = null;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final boolean onStartNestedScroll(View view, View view2, int i6) {
        if ((i6 & 2) == 0 || this.f758j.getVisibility() != 0) {
            return false;
        }
        return this.f764p;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void onStopNestedScroll(View view) {
        if (!this.f764p || this.f765q) {
            return;
        }
        if (this.f766r <= this.f758j.getHeight()) {
            h();
            postDelayed(this.E, 600L);
        } else {
            h();
            postDelayed(this.F, 600L);
        }
    }

    @Override // android.view.View
    public final void onWindowSystemUiVisibilityChanged(int i6) {
        super.onWindowSystemUiVisibilityChanged(i6);
        k();
        int i10 = this.f767s ^ i6;
        this.f767s = i6;
        boolean z2 = (i6 & 4) == 0;
        boolean z3 = (i6 & 256) != 0;
        g gVar = this.A;
        if (gVar != null) {
            ((f.c1) gVar).f9946o = !z3;
            if (z2 || !z3) {
                f.c1 c1Var = (f.c1) gVar;
                if (c1Var.f9947p) {
                    c1Var.f9947p = false;
                    c1Var.B(true);
                }
            } else {
                f.c1 c1Var2 = (f.c1) gVar;
                if (!c1Var2.f9947p) {
                    c1Var2.f9947p = true;
                    c1Var2.B(true);
                }
            }
        }
        if ((i10 & 256) == 0 || this.A == null) {
            return;
        }
        WeakHashMap weakHashMap = y0.y0.f25901a;
        y0.o0.c(this);
    }

    @Override // android.view.View
    public final void onWindowVisibilityChanged(int i6) {
        super.onWindowVisibilityChanged(i6);
        this.f756h = i6;
        g gVar = this.A;
        if (gVar != null) {
            ((f.c1) gVar).f9945n = i6;
        }
    }

    public void setActionBarHideOffset(int i6) {
        h();
        this.f758j.setTranslationY(-Math.max(0, Math.min(i6, this.f758j.getHeight())));
    }

    public void setActionBarVisibilityCallback(g gVar) {
        this.A = gVar;
        if (getWindowToken() != null) {
            ((f.c1) this.A).f9945n = this.f756h;
            int i6 = this.f767s;
            if (i6 != 0) {
                onWindowSystemUiVisibilityChanged(i6);
                WeakHashMap weakHashMap = y0.y0.f25901a;
                y0.o0.c(this);
            }
        }
    }

    public void setHasNonEmbeddedTabs(boolean z2) {
        this.f763o = z2;
    }

    public void setHideOnContentScrollEnabled(boolean z2) {
        if (z2 != this.f764p) {
            this.f764p = z2;
            if (z2) {
                return;
            }
            h();
            setActionBarHideOffset(0);
        }
    }

    public void setIcon(int i6) {
        k();
        s4 s4Var = (s4) this.f759k;
        s4Var.f1294d = i6 != 0 ? k9.c.E(s4Var.a(), i6) : null;
        s4Var.d();
    }

    public void setLogo(int i6) {
        k();
        s4 s4Var = (s4) this.f759k;
        s4Var.f1295e = i6 != 0 ? k9.c.E(s4Var.a(), i6) : null;
        s4Var.d();
    }

    public void setOverlayMode(boolean z2) {
        this.f762n = z2;
        this.f761m = z2 && getContext().getApplicationInfo().targetSdkVersion < 19;
    }

    public void setShowingForActionMode(boolean z2) {
    }

    public void setUiOptions(int i6) {
    }

    @Override // androidx.appcompat.widget.e1
    public void setWindowCallback(Window.Callback callback) {
        k();
        ((s4) this.f759k).f1301k = callback;
    }

    @Override // androidx.appcompat.widget.e1
    public void setWindowTitle(CharSequence charSequence) {
        k();
        s4 s4Var = (s4) this.f759k;
        if (s4Var.f1297g) {
            return;
        }
        s4Var.f1298h = charSequence;
        if ((s4Var.f1292b & 8) != 0) {
            Toolbar toolbar = s4Var.f1291a;
            toolbar.setTitle(charSequence);
            if (s4Var.f1297g) {
                y0.y0.k(toolbar.getRootView(), charSequence);
            }
        }
    }

    @Override // android.view.ViewGroup
    public final boolean shouldDelayChildPressedState() {
        return false;
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return new h(layoutParams);
    }

    public void setIcon(Drawable drawable) {
        k();
        s4 s4Var = (s4) this.f759k;
        s4Var.f1294d = drawable;
        s4Var.d();
    }
}
