package com.google.android.material.appbar;

import android.animation.AnimatorInflater;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Insets;
import android.graphics.Rect;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.CancellationSignal;
import android.os.Parcelable;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.view.AbsSavedState;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.WindowInsets;
import android.view.WindowInsetsAnimationController;
import android.view.animation.Interpolator;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.OverScroller;
import android.widget.ScrollView;
import androidx.appcompat.widget.ActionBarContextView;
import androidx.appcompat.widget.AppCompatTextView;
import androidx.appcompat.widget.Toolbar;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.recyclerview.widget.m;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;
import f.u0;
import f6.h;
import f6.i;
import f6.n;
import j3.g;
import java.lang.ref.WeakReference;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.WeakHashMap;
import q0.k;
import q0.p;
import y0.k0;
import y0.l0;
import y0.m0;
import y0.n0;
import y0.q0;
import y0.r;
import y0.s;
import y0.v0;
import y0.y0;
import y0.y1;

/* JADX INFO: loaded from: classes.dex */
public class AppBarLayout extends LinearLayout implements k0.b, k0.a {
    public static final /* synthetic */ int U = 0;
    public final float A;
    public final boolean B;
    public final boolean C;
    public final boolean D;
    public float E;
    public int F;
    public int G;
    public Drawable H;
    public int I;
    public boolean J;
    public final Resources K;
    public boolean L;
    public final g M;
    public boolean N;
    public boolean O;
    public boolean P;
    public boolean Q;
    public int R;
    public r0.c S;
    public r0.c T;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f4941e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f4942h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f4943i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f4944j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f4945k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f4946l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public y1 f4947m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public ArrayList f4948n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f4949o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f4950p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f4951q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f4952r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f4953s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public WeakReference f4954t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public ValueAnimator f4955u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final ArrayList f4956v;
    public int[] w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public Drawable f4957x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public Behavior f4958y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public float f4959z;

    public static class Behavior extends BaseBehavior<AppBarLayout> {
        public Behavior() {
        }

        public Behavior(Context context, AttributeSet attributeSet) {
            super(context, attributeSet);
        }
    }

    public static class ScrollingViewBehavior extends h {
        public ScrollingViewBehavior() {
        }

        public static AppBarLayout w(List list) {
            int size = list.size();
            for (int i6 = 0; i6 < size; i6++) {
                View view = (View) list.get(i6);
                if (view instanceof AppBarLayout) {
                    return (AppBarLayout) view;
                }
            }
            return null;
        }

        @Override // k0.c
        public final boolean c(View view, View view2) {
            return view2 instanceof AppBarLayout;
        }

        @Override // k0.c
        public final boolean e(CoordinatorLayout coordinatorLayout, View view, View view2) {
            k0.c cVar = ((k0.f) view2.getLayoutParams()).f15998a;
            if (cVar instanceof BaseBehavior) {
                int bottom = (((view2.getBottom() - view.getTop()) + ((BaseBehavior) cVar).f4960m) + this.f10358e) - v(view2);
                WeakHashMap weakHashMap = y0.f25901a;
                view.offsetTopAndBottom(bottom);
            }
            if (!(view2 instanceof AppBarLayout)) {
                return false;
            }
            AppBarLayout appBarLayout = (AppBarLayout) view2;
            if (!appBarLayout.f4952r) {
                return false;
            }
            appBarLayout.j(appBarLayout.k(view), !appBarLayout.f4949o);
            return false;
        }

        @Override // k0.c
        public final void f(CoordinatorLayout coordinatorLayout, View view) {
            if (view instanceof AppBarLayout) {
                y0.h(z0.f.f26191f.a(), coordinatorLayout);
                y0.f(0, coordinatorLayout);
                y0.h(z0.f.f26192g.a(), coordinatorLayout);
                y0.f(0, coordinatorLayout);
                y0.j(coordinatorLayout, null);
            }
        }

        @Override // k0.c
        public final boolean n(CoordinatorLayout coordinatorLayout, View view, Rect rect, boolean z2) {
            AppBarLayout appBarLayoutW = w(coordinatorLayout.k(view));
            if (appBarLayoutW != null) {
                rect.offset(view.getLeft(), view.getTop());
                int width = coordinatorLayout.getWidth();
                int height = coordinatorLayout.getHeight();
                Rect rect2 = this.f10356c;
                rect2.set(0, 0, width, height);
                if (!rect2.contains(rect)) {
                    appBarLayoutW.i(false, !z2, true);
                    return true;
                }
            }
            return false;
        }

        public ScrollingViewBehavior(Context context, AttributeSet attributeSet) {
            super(0);
            TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, d6.a.B);
            this.f10359f = typedArrayObtainStyledAttributes.getDimensionPixelSize(0, 0);
            typedArrayObtainStyledAttributes.recycle();
        }
    }

    public AppBarLayout(Context context, AttributeSet attributeSet) {
        super(k9.a.x0(context, attributeSet, R.attr.appBarLayoutStyle, 2132018412), attributeSet, R.attr.appBarLayoutStyle);
        this.f4942h = -1;
        this.f4943i = -1;
        this.f4944j = -1;
        this.f4946l = 0;
        this.f4951q = false;
        this.f4956v = new ArrayList();
        this.I = 0;
        this.J = false;
        this.L = false;
        this.N = false;
        this.O = false;
        this.P = false;
        this.Q = false;
        this.R = 0;
        this.S = null;
        this.T = null;
        Context context2 = getContext();
        setOrientation(1);
        Context context3 = getContext();
        TypedArray typedArrayC0 = tm.a.c0(context3, attributeSet, tm.a.f23323h, R.attr.appBarLayoutStyle, 2132018412, new int[0]);
        try {
            if (typedArrayC0.hasValue(0)) {
                setStateListAnimator(AnimatorInflater.loadStateListAnimator(context3, typedArrayC0.getResourceId(0, 0)));
            }
            typedArrayC0.recycle();
            TypedArray typedArrayC1 = tm.a.c0(context2, attributeSet, d6.a.f8335a, R.attr.appBarLayoutStyle, 2132018412, new int[0]);
            this.M = new g(2, 0);
            Resources resources = getResources();
            this.K = resources;
            boolean zA0 = k9.a.a0(context2);
            if (typedArrayC1.hasValue(0)) {
                Drawable drawable = typedArrayC1.getDrawable(0);
                this.H = drawable;
                WeakHashMap weakHashMap = y0.f25901a;
                k0.q(this, drawable);
            } else {
                this.H = null;
                setBackgroundColor(resources.getColor(zA0 ? R.color.sesl_action_bar_background_color_light : R.color.sesl_action_bar_background_color_dark));
            }
            if (getBackground() instanceof ColorDrawable) {
                ColorDrawable colorDrawable = (ColorDrawable) getBackground();
                w6.h hVar = new w6.h();
                hVar.k(ColorStateList.valueOf(colorDrawable.getColor()));
                hVar.i(context2);
                WeakHashMap weakHashMap2 = y0.f25901a;
                k0.q(this, hVar);
            }
            if (typedArrayC1.hasValue(5)) {
                i(typedArrayC1.getBoolean(5, false), false, false);
            }
            if (typedArrayC1.hasValue(4)) {
                tm.a.q0(this, typedArrayC1.getDimensionPixelSize(4, 0));
            }
            if (typedArrayC1.hasValue(9)) {
                this.C = typedArrayC1.getBoolean(9, false);
            }
            if (typedArrayC1.hasValue(8)) {
                this.B = true;
                this.A = typedArrayC1.getFloat(8, 0.39f);
            } else {
                this.B = false;
                this.A = 0.39f;
            }
            ThreadLocal threadLocal = p.f20480a;
            this.E = k.a(resources, R.dimen.sesl_appbar_height_proportion);
            if (typedArrayC1.hasValue(10)) {
                this.D = typedArrayC1.getBoolean(10, false);
            }
            if (this.D) {
                this.I = typedArrayC1.getDimensionPixelSize(1, 0);
            } else {
                this.I = resources.getDimensionPixelOffset(R.dimen.sesl_extended_appbar_bottom_padding);
            }
            setPadding(0, 0, 0, this.I);
            float dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.sesl_action_bar_height_with_padding) + this.I;
            this.J = false;
            this.f4959z = dimensionPixelSize;
            if (typedArrayC1.hasValue(4)) {
                tm.a.q0(this, typedArrayC1.getDimensionPixelSize(4, 0));
            }
            if (typedArrayC1.hasValue(3)) {
                setKeyboardNavigationCluster(typedArrayC1.getBoolean(3, false));
            }
            if (typedArrayC1.hasValue(2)) {
                setTouchscreenBlocksFocus(typedArrayC1.getBoolean(2, false));
            }
            this.f4952r = typedArrayC1.getBoolean(6, false);
            this.f4953s = typedArrayC1.getResourceId(7, -1);
            setStatusBarForeground(typedArrayC1.getDrawable(11));
            typedArrayC1.recycle();
            u0 u0Var = new u0(25, this);
            WeakHashMap weakHashMap3 = y0.f25901a;
            q0.u(this, u0Var);
            this.F = resources.getConfiguration().orientation;
            this.G = resources.getConfiguration().screenHeightDp;
        } catch (Throwable th2) {
            typedArrayC0.recycle();
            throw th2;
        }
    }

    public static f6.b c(ViewGroup.LayoutParams layoutParams) {
        if (layoutParams instanceof LinearLayout.LayoutParams) {
            return new f6.b((LinearLayout.LayoutParams) layoutParams);
        }
        return layoutParams instanceof ViewGroup.MarginLayoutParams ? new f6.b((ViewGroup.MarginLayoutParams) layoutParams) : new f6.b(layoutParams);
    }

    private float getDifferImmHeightRatio() {
        float windowHeight = getWindowHeight();
        float immersiveTopInset = getImmersiveTopInset();
        if (windowHeight == 0.0f) {
            windowHeight = 1.0f;
        }
        return immersiveTopInset / windowHeight;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public SeslImmersiveScrollBehavior getImmBehavior() {
        ViewGroup.LayoutParams layoutParams = getLayoutParams();
        if (!(layoutParams instanceof k0.f)) {
            return null;
        }
        k0.c cVar = ((k0.f) layoutParams).f15998a;
        if (cVar instanceof SeslImmersiveScrollBehavior) {
            return (SeslImmersiveScrollBehavior) cVar;
        }
        return null;
    }

    private int getWindowHeight() {
        return this.K.getDisplayMetrics().heightPixels;
    }

    public final void b(f6.c cVar) {
        if (this.f4948n == null) {
            this.f4948n = new ArrayList();
        }
        if (cVar == null || this.f4948n.contains(cVar)) {
            return;
        }
        this.f4948n.add(cVar);
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    public final boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof f6.b;
    }

    public final void d() {
        this.O = true;
        this.P = false;
        SeslImmersiveScrollBehavior immBehavior = getImmBehavior();
        if (immBehavior == null || !immBehavior.R()) {
            return;
        }
        immBehavior.V(false);
    }

    @Override // android.view.View
    public final boolean dispatchGenericMotionEvent(MotionEvent motionEvent) {
        if (motionEvent.getAction() == 8) {
            if (this.f4954t != null) {
                if (motionEvent.getAxisValue(9) < 0.0f) {
                    setExpanded(false);
                } else if (motionEvent.getAxisValue(9) > 0.0f && !canScrollVertically(-1)) {
                    setExpanded(true);
                }
            } else if (motionEvent.getAxisValue(9) < 0.0f) {
                setExpanded(false);
            } else if (motionEvent.getAxisValue(9) > 0.0f) {
                setExpanded(true);
            }
        }
        return super.dispatchGenericMotionEvent(motionEvent);
    }

    @Override // android.view.View
    public final void draw(Canvas canvas) {
        super.draw(canvas);
        if (this.f4957x != null && getTopInset() > 0) {
            int iSave = canvas.save();
            canvas.translate(0.0f, -this.f4941e);
            this.f4957x.draw(canvas);
            canvas.restoreToCount(iSave);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        int[] drawableState = getDrawableState();
        Drawable drawable = this.f4957x;
        if (drawable != null && drawable.isStateful() && drawable.setState(drawableState)) {
            invalidateDrawable(drawable);
        }
    }

    public final void e() {
        Behavior behavior = this.f4958y;
        f fVarH = (behavior == null || this.f4942h == -1 || this.f4946l != 0) ? null : behavior.H(f1.b.f10139h, this);
        this.f4942h = -1;
        this.f4943i = -1;
        this.f4944j = -1;
        if (fVarH != null) {
            Behavior behavior2 = this.f4958y;
            if (behavior2.f4963p != null) {
                return;
            }
            behavior2.f4963p = fVarH;
        }
    }

    /* JADX WARN: Code duplicated, block: B:106:0x01cc  */
    /* JADX WARN: Code duplicated, block: B:107:0x01d1  */
    /* JADX WARN: Code duplicated, block: B:110:0x01db  */
    /* JADX WARN: Code duplicated, block: B:113:0x01e8  */
    /* JADX WARN: Code duplicated, block: B:115:0x01ec  */
    /* JADX WARN: Code duplicated, block: B:116:0x01f1  */
    /* JADX WARN: Code duplicated, block: B:216:0x03b2  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v3, types: [androidx.appcompat.widget.Toolbar] */
    /* JADX WARN: Type inference failed for: r5v38, types: [android.view.View, android.view.ViewGroup] */
    /* JADX WARN: Type inference failed for: r7v0 */
    /* JADX WARN: Type inference failed for: r7v1, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r7v2 */
    /* JADX WARN: Type inference failed for: r7v24 */
    /* JADX WARN: Type inference failed for: r7v25 */
    /* JADX WARN: Type inference failed for: r7v26 */
    /* JADX WARN: Type inference failed for: r7v27 */
    /* JADX WARN: Type inference failed for: r7v28 */
    /* JADX WARN: Type inference failed for: r7v29 */
    /* JADX WARN: Type inference failed for: r7v30 */
    /* JADX WARN: Type inference failed for: r7v6 */
    /* JADX WARN: Type inference failed for: r7v7 */
    /* JADX WARN: Type inference failed for: r9v12 */
    /* JADX WARN: Type inference failed for: r9v5 */
    /* JADX WARN: Type inference failed for: r9v6 */
    public final void f(int i6) {
        int i10;
        int i11;
        AppCompatTextView appCompatTextView;
        int currentTextColor;
        int iJ;
        AppCompatTextView appCompatTextView2;
        int currentTextColor2;
        char c3;
        View view;
        boolean z2;
        float f10;
        int iP;
        int i12;
        this.f4941e = i6;
        int totalScrollRange = getTotalScrollRange();
        int height = getHeight() - ((int) g());
        int iAbs = Math.abs(i6);
        char c7 = 2;
        int i13 = 0;
        ?? r10 = 1;
        g gVar = this.M;
        if (iAbs >= totalScrollRange) {
            if (getCanScroll()) {
                if (gVar.a() != 2) {
                    gVar.b(2);
                }
            } else if (gVar.a() != 0) {
                gVar.b(0);
            }
        } else if (Math.abs(i6) >= height) {
            if (gVar.a() != 0) {
                gVar.b(0);
            }
        } else if (Math.abs(i6) == 0) {
            if (gVar.a() != 1) {
                gVar.b(1);
            }
        } else if (gVar.a() != 3) {
            gVar.b(3);
        }
        if (!willNotDraw()) {
            WeakHashMap weakHashMap = y0.f25901a;
            k0.k(this);
        }
        ArrayList arrayList = this.f4948n;
        if (arrayList != null) {
            int size = arrayList.size();
            int i14 = 0;
            while (i14 < size) {
                f6.a aVar = (f6.a) this.f4948n.get(i14);
                if (aVar != null) {
                    f6.e eVar = (f6.e) aVar;
                    int i15 = eVar.f10344a;
                    Object obj = eVar.f10345b;
                    switch (i15) {
                        case 0:
                            CollapsingToolbarLayout collapsingToolbarLayout = (CollapsingToolbarLayout) obj;
                            collapsingToolbarLayout.C = i6;
                            LinearLayout linearLayout = collapsingToolbarLayout.J;
                            int i16 = -i6;
                            linearLayout.setTranslationY(i16 / 3);
                            y1 y1Var = collapsingToolbarLayout.E;
                            int iD = y1Var != null ? y1Var.d() : i13;
                            int childCount = collapsingToolbarLayout.getChildCount();
                            int i17 = i13;
                            while (i17 < childCount) {
                                View childAt = collapsingToolbarLayout.getChildAt(i17);
                                f6.d dVar = (f6.d) childAt.getLayoutParams();
                                n nVarB = CollapsingToolbarLayout.b(childAt);
                                if (collapsingToolbarLayout.f4975i != null && (childAt instanceof ActionBarContextView)) {
                                    if (((ActionBarContextView) childAt).getIsActionModeAccessibilityOn()) {
                                        collapsingToolbarLayout.f4975i.setImportantForAccessibility(4);
                                    } else {
                                        collapsingToolbarLayout.f4975i.setImportantForAccessibility(r10);
                                    }
                                }
                                int i18 = dVar.f10341a;
                                if (i18 != r10) {
                                    c3 = 2;
                                    if (i18 == 2) {
                                        nVarB.b(Math.round(i16 * dVar.f10342b));
                                    }
                                } else {
                                    c3 = 2;
                                    nVarB.b(k9.c.k(i16, 0, ((collapsingToolbarLayout.getHeight() - CollapsingToolbarLayout.b(childAt).f10370b) - childAt.getHeight()) - ((FrameLayout.LayoutParams) ((f6.d) childAt.getLayoutParams())).bottomMargin));
                                }
                                i17++;
                                c7 = c3;
                            }
                            collapsingToolbarLayout.e();
                            if (collapsingToolbarLayout.f4988v != null && iD > 0) {
                                WeakHashMap weakHashMap2 = y0.f25901a;
                                k0.k(collapsingToolbarLayout);
                            }
                            if (collapsingToolbarLayout.N) {
                                getWindowVisibleDisplayFrame(new Rect());
                                int iAbs2 = Math.abs(getTop());
                                float height2 = collapsingToolbarLayout.getHeight() * 0.143f;
                                float f11 = iAbs2;
                                float f12 = 255.0f - ((f11 - 0.0f) * (100.0f / height2));
                                if (f12 < 0.0f) {
                                    f12 = 0.0f;
                                } else if (f12 > 255.0f || (i6 == 0 && f12 < 255.0f)) {
                                    f12 = 255.0f;
                                }
                                float f13 = f12 / 255.0f;
                                ?? r11 = (getBottom() <= ((int) collapsingToolbarLayout.Q) || this.f4951q) ? r10 : 0;
                                if (r11 != 0) {
                                    linearLayout.setAlpha(0.0f);
                                } else {
                                    linearLayout.setAlpha(f13);
                                }
                                ViewGroup viewGroup = collapsingToolbarLayout.f4975i;
                                if (viewGroup instanceof Toolbar) {
                                    ?? r12 = (Toolbar) viewGroup;
                                    if (f13 == 1.0f) {
                                        r12.setTitleAccessibilityEnabled(false);
                                    } else if (f13 == 0.0f) {
                                        r12.setTitleAccessibilityEnabled(r10);
                                    }
                                    double d3 = 255.0d;
                                    if (r11 != 0) {
                                        r12.setTitleAccessibilityEnabled(r10);
                                    } else {
                                        double height3 = (f11 - (collapsingToolbarLayout.getHeight() * 0.35f)) * (150.0f / height2);
                                        if (height3 >= 0.0d && height3 <= 255.0d) {
                                            i11 = (int) height3;
                                            d3 = height3;
                                        } else if (height3 < 0.0d) {
                                            d3 = 0.0d;
                                            i11 = 0;
                                        }
                                        appCompatTextView = r12.f922h;
                                        if (appCompatTextView != null) {
                                            currentTextColor = appCompatTextView.getCurrentTextColor();
                                        } else {
                                            currentTextColor = 0;
                                        }
                                        iJ = r0.a.j(currentTextColor, (int) d3);
                                        if (collapsingToolbarLayout.S) {
                                            r12.setTitleTextColor(iJ);
                                        }
                                        if (!TextUtils.isEmpty(r12.getSubtitle())) {
                                            appCompatTextView2 = r12.f923i;
                                            if (appCompatTextView2 != null) {
                                                currentTextColor2 = appCompatTextView2.getCurrentTextColor();
                                            } else {
                                                currentTextColor2 = 0;
                                            }
                                            r12.setSubtitleTextColor(r0.a.j(currentTextColor2, i11));
                                        }
                                    }
                                    i11 = ScoverState.TYPE_NFC_SMART_COVER;
                                    appCompatTextView = r12.f922h;
                                    if (appCompatTextView != null) {
                                        currentTextColor = appCompatTextView.getCurrentTextColor();
                                    } else {
                                        currentTextColor = 0;
                                    }
                                    iJ = r0.a.j(currentTextColor, (int) d3);
                                    if (collapsingToolbarLayout.S) {
                                        r12.setTitleTextColor(iJ);
                                    }
                                    if (!TextUtils.isEmpty(r12.getSubtitle())) {
                                        appCompatTextView2 = r12.f923i;
                                        if (appCompatTextView2 != null) {
                                            currentTextColor2 = appCompatTextView2.getCurrentTextColor();
                                        } else {
                                            currentTextColor2 = 0;
                                        }
                                        r12.setSubtitleTextColor(r0.a.j(currentTextColor2, i11));
                                    }
                                }
                            } else if (collapsingToolbarLayout.f4985s) {
                                int height4 = collapsingToolbarLayout.getHeight();
                                WeakHashMap weakHashMap3 = y0.f25901a;
                                collapsingToolbarLayout.f4983q.p(Math.abs(i6) / ((height4 - k0.d(collapsingToolbarLayout)) - iD));
                            }
                            i10 = 0;
                            break;
                        default:
                            SeslImmersiveScrollBehavior seslImmersiveScrollBehavior = (SeslImmersiveScrollBehavior) obj;
                            AppBarLayout appBarLayout = seslImmersiveScrollBehavior.D;
                            if (appBarLayout != null && appBarLayout.N) {
                                Log.e("SeslImmersiveScrollBehavior", "AppBarLayout was DetachedState. Skip onOffsetChanged");
                            } else if (seslImmersiveScrollBehavior.Q) {
                                View view2 = seslImmersiveScrollBehavior.M;
                                int height5 = view2 != null ? view2.getHeight() : 0;
                                float fG = g();
                                float f14 = (seslImmersiveScrollBehavior.O + height5) / (fG == 0.0f ? 1.0f : fG);
                                float totalScrollRange2 = ((getTotalScrollRange() - 0) + i6) - fG;
                                float f15 = seslImmersiveScrollBehavior.N;
                                float f16 = f15 + totalScrollRange2;
                                float f17 = (f14 + 1.0f) * totalScrollRange2;
                                float fMin = Math.min(f15, f16);
                                float f18 = seslImmersiveScrollBehavior.O;
                                float fMax = Math.max(Math.min(f18, f18 + f17), 0.0f);
                                int i19 = seslImmersiveScrollBehavior.O;
                                float f19 = i19 - fMax;
                                if (i19 == 0) {
                                    i19 = 1;
                                }
                                float f20 = f19 / i19;
                                if (getBottom() <= fG) {
                                    if (seslImmersiveScrollBehavior.M()) {
                                        View view3 = seslImmersiveScrollBehavior.M;
                                        if (view3 == null || view3.getVisibility() == 8 || height5 == 0) {
                                            Math.max(fMax, 0.0f);
                                            getTotalScrollRange();
                                        } else {
                                            float fMin2 = Math.min(height5 + f17, fMax);
                                            seslImmersiveScrollBehavior.M.setTranslationY(-Math.round(fMin2));
                                            if (seslImmersiveScrollBehavior.M.getVisibility() != 0) {
                                                height5 = 0;
                                            }
                                            Math.max(height5 + fMin2, 0.0f);
                                            getTotalScrollRange();
                                        }
                                        if (seslImmersiveScrollBehavior.K == null) {
                                            f10 = 0.0f;
                                            if (seslImmersiveScrollBehavior.O != 0) {
                                                seslImmersiveScrollBehavior.P();
                                                View view4 = seslImmersiveScrollBehavior.K;
                                                if (view4 != null) {
                                                    view4.setTranslationY(0.0f);
                                                }
                                            }
                                        } else if (SeslImmersiveScrollBehavior.S(seslImmersiveScrollBehavior.W)) {
                                            f10 = 0.0f;
                                            seslImmersiveScrollBehavior.K.setTranslationY(0.0f);
                                        } else {
                                            seslImmersiveScrollBehavior.K.setTranslationY(-Math.min(0, Math.round(f17)));
                                            f10 = 0.0f;
                                        }
                                        View view5 = seslImmersiveScrollBehavior.J;
                                        if (view5 != null) {
                                            view5.setTranslationY(Math.min(f10, totalScrollRange2));
                                        }
                                        if (seslImmersiveScrollBehavior.P != f16) {
                                            seslImmersiveScrollBehavior.P = f16;
                                            WindowInsetsAnimationController windowInsetsAnimationController = seslImmersiveScrollBehavior.T;
                                            if (windowInsetsAnimationController != null) {
                                                if (windowInsetsAnimationController.isFinished()) {
                                                    Log.e("SeslImmersiveScrollBehavior", "AnimationController is already finished by App side");
                                                } else {
                                                    int i20 = (int) fMax;
                                                    WindowInsetsAnimationController windowInsetsAnimationController2 = seslImmersiveScrollBehavior.T;
                                                    if (windowInsetsAnimationController2 != null && seslImmersiveScrollBehavior.H != null) {
                                                        boolean z3 = i20 != windowInsetsAnimationController2.getShownStateInsets().bottom;
                                                        if (z3 != seslImmersiveScrollBehavior.f4996e0) {
                                                            seslImmersiveScrollBehavior.f4996e0 = z3;
                                                            View view6 = seslImmersiveScrollBehavior.H;
                                                            Method methodC = k9.c.C(view6.getClass(), "hidden_semSetForceHideRoundedCorner", Boolean.TYPE);
                                                            if (methodC != null) {
                                                                k9.c.m0(view6, methodC, Boolean.valueOf(z3));
                                                            }
                                                        }
                                                    }
                                                    if (k9.a.b0(seslImmersiveScrollBehavior.G)) {
                                                        Insets insets = seslImmersiveScrollBehavior.W.getInsets(WindowInsets.Type.navigationBars());
                                                        iP = k9.a.P(seslImmersiveScrollBehavior.G);
                                                        int i21 = Settings.System.getInt(seslImmersiveScrollBehavior.G.getContentResolver(), "active_edge_area", 1);
                                                        if (iP == insets.left && i21 == 0) {
                                                            i12 = 0;
                                                        } else if (iP == insets.right && i21 == 1) {
                                                            i12 = iP;
                                                            iP = 0;
                                                        } else {
                                                            iP = 0;
                                                            i12 = 0;
                                                        }
                                                    } else {
                                                        iP = 0;
                                                        i12 = 0;
                                                    }
                                                    seslImmersiveScrollBehavior.T.setInsetsAndAlpha(Insets.of(iP, (int) fMin, i12, i20), 1.0f, f20);
                                                }
                                            }
                                        }
                                    } else {
                                        View view7 = seslImmersiveScrollBehavior.J;
                                        if (view7 != null) {
                                            view7.setTranslationY(0.0f);
                                        }
                                        View view8 = seslImmersiveScrollBehavior.K;
                                        if (view8 != null) {
                                            view8.setTranslationY(0.0f);
                                        }
                                        AppBarLayout appBarLayout2 = seslImmersiveScrollBehavior.D;
                                        if (appBarLayout2 != null) {
                                            appBarLayout2.getTotalScrollRange();
                                            if (seslImmersiveScrollBehavior.M != null) {
                                                float f21 = height5;
                                                float bottom = f21 - (seslImmersiveScrollBehavior.D.getBottom() * (f21 / (fG != 0.0f ? fG : 1.0f)));
                                                seslImmersiveScrollBehavior.M.setTranslationY(Math.max(bottom, 0.0f));
                                                seslImmersiveScrollBehavior.M.getHeight();
                                                Math.max(bottom, 0.0f);
                                            }
                                        }
                                        AppBarLayout appBarLayout3 = seslImmersiveScrollBehavior.D;
                                        if (appBarLayout3 != null) {
                                            WindowInsetsAnimationController windowInsetsAnimationController3 = seslImmersiveScrollBehavior.T;
                                            if (seslImmersiveScrollBehavior.I == null) {
                                                View rootView = appBarLayout3.getRootView();
                                                seslImmersiveScrollBehavior.H = rootView;
                                                seslImmersiveScrollBehavior.I = rootView.findViewById(android.R.id.content);
                                            }
                                            if (windowInsetsAnimationController3 == null) {
                                                CancellationSignal cancellationSignal = seslImmersiveScrollBehavior.S;
                                                if (cancellationSignal != null) {
                                                    cancellationSignal.cancel();
                                                }
                                            } else {
                                                int i22 = windowInsetsAnimationController3.getCurrentInsets().bottom;
                                                int i23 = windowInsetsAnimationController3.getShownStateInsets().bottom;
                                                int i24 = windowInsetsAnimationController3.getHiddenStateInsets().bottom;
                                                if (i22 == i23) {
                                                    z2 = true;
                                                    windowInsetsAnimationController3.finish(true);
                                                } else {
                                                    z2 = true;
                                                    r10 = 1;
                                                    if (i22 == i24) {
                                                        i10 = 0;
                                                        windowInsetsAnimationController3.finish(false);
                                                    }
                                                }
                                                i10 = 0;
                                                r10 = z2;
                                            }
                                        }
                                    }
                                    i10 = 0;
                                    r10 = 1;
                                } else {
                                    i10 = 0;
                                    r10 = 1;
                                    r10 = 1;
                                    r10 = 1;
                                    r10 = 1;
                                    AppBarLayout appBarLayout4 = seslImmersiveScrollBehavior.D;
                                    if (appBarLayout4 != null) {
                                        appBarLayout4.getTotalScrollRange();
                                    }
                                    if (seslImmersiveScrollBehavior.Y && (view = seslImmersiveScrollBehavior.M) != null) {
                                        view.setTranslationY(0.0f);
                                        seslImmersiveScrollBehavior.M.getHeight();
                                    }
                                    if (!seslImmersiveScrollBehavior.Y && seslImmersiveScrollBehavior.M != null && seslImmersiveScrollBehavior.W != null) {
                                        if (seslImmersiveScrollBehavior.T()) {
                                            seslImmersiveScrollBehavior.M.setTranslationY(-seslImmersiveScrollBehavior.O);
                                            View view9 = seslImmersiveScrollBehavior.K;
                                            if (view9 != null && view9.getTranslationY() != 0.0f) {
                                                seslImmersiveScrollBehavior.K.setTranslationY(0.0f);
                                            }
                                        } else {
                                            View view10 = seslImmersiveScrollBehavior.K;
                                            if (view10 != null && view10.getTranslationY() != 0.0f) {
                                                seslImmersiveScrollBehavior.M.setTranslationY(0.0f);
                                            }
                                        }
                                        seslImmersiveScrollBehavior.M.getHeight();
                                    }
                                }
                                AppBarLayout appBarLayout5 = seslImmersiveScrollBehavior.D;
                                if (appBarLayout5 != null && !appBarLayout5.willNotDraw()) {
                                    WeakHashMap weakHashMap4 = y0.f25901a;
                                    k0.k(appBarLayout5);
                                }
                            } else {
                                View view11 = seslImmersiveScrollBehavior.J;
                                if (view11 != null) {
                                    view11.setTranslationY(0.0f);
                                }
                                View view12 = seslImmersiveScrollBehavior.K;
                                if (view12 != null) {
                                    view12.setTranslationY(0.0f);
                                }
                                View view13 = seslImmersiveScrollBehavior.M;
                                if (view13 != null) {
                                    view13.setTranslationY(0.0f);
                                }
                                AppBarLayout appBarLayout6 = seslImmersiveScrollBehavior.D;
                                if (appBarLayout6 != null && !appBarLayout6.willNotDraw()) {
                                    WeakHashMap weakHashMap5 = y0.f25901a;
                                    k0.k(appBarLayout6);
                                }
                            }
                            i10 = 0;
                            break;
                    }
                } else {
                    i10 = i13;
                }
                i14++;
                i13 = i10;
                c7 = 2;
                r10 = r10;
            }
        }
    }

    public final float g() {
        return this.f4959z + getImmersiveTopInset();
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    public final ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return new f6.b();
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    public final /* bridge */ /* synthetic */ ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return c(layoutParams);
    }

    @Override // k0.b
    public k0.c getBehavior() {
        Behavior behavior = new Behavior();
        this.f4958y = behavior;
        return behavior;
    }

    public boolean getCanScroll() {
        return this.Q;
    }

    public int getCurrentOrientation() {
        return this.F;
    }

    /* JADX WARN: Code duplicated, block: B:21:0x0050  */
    /* JADX WARN: Code duplicated, block: B:23:0x0058  */
    public int getDownNestedPreScrollRange() {
        int iMin;
        int iD;
        int i6 = this.f4943i;
        if (i6 != -1) {
            return i6;
        }
        int iG = 0;
        for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
            View childAt = getChildAt(childCount);
            if (childAt.getVisibility() != 8) {
                f6.b bVar = (f6.b) childAt.getLayoutParams();
                int measuredHeight = childAt.getMeasuredHeight();
                int i10 = bVar.f10338a;
                if ((i10 & 5) != 5) {
                    if (!getCanScroll()) {
                        break;
                    }
                    iG = (int) (g() + 0 + iG);
                    break;
                }
                int i11 = ((LinearLayout.LayoutParams) bVar).topMargin + ((LinearLayout.LayoutParams) bVar).bottomMargin;
                if ((i10 & 8) != 0) {
                    WeakHashMap weakHashMap = y0.f25901a;
                    iD = k0.d(childAt);
                } else {
                    if ((i10 & 2) != 0) {
                        WeakHashMap weakHashMap2 = y0.f25901a;
                        iD = measuredHeight - k0.d(childAt);
                    } else {
                        iMin = i11 + measuredHeight;
                    }
                    if (childCount == 0) {
                        WeakHashMap weakHashMap3 = y0.f25901a;
                        if (k0.b(childAt)) {
                            iMin = Math.min(iMin, measuredHeight - getTopInset());
                        }
                    }
                    iG += iMin;
                }
                iMin = iD + i11;
                if (childCount == 0) {
                    WeakHashMap weakHashMap4 = y0.f25901a;
                    if (k0.b(childAt)) {
                        iMin = Math.min(iMin, measuredHeight - getTopInset());
                    }
                }
                iG += iMin;
            }
        }
        int iMax = Math.max(0, iG);
        this.f4943i = iMax;
        return iMax;
    }

    /* JADX WARN: Code duplicated, block: B:28:0x005d  */
    public int getDownNestedScrollRange() {
        int iD;
        int i6;
        int i10 = this.f4944j;
        if (i10 != -1) {
            return i10;
        }
        int childCount = getChildCount();
        int i11 = 0;
        for (int i12 = 0; i12 < childCount; i12++) {
            View childAt = getChildAt(i12);
            if (childAt.getVisibility() != 8) {
                f6.b bVar = (f6.b) childAt.getLayoutParams();
                int measuredHeight = ((LinearLayout.LayoutParams) bVar).topMargin + ((LinearLayout.LayoutParams) bVar).bottomMargin + childAt.getMeasuredHeight();
                int i13 = bVar.f10338a;
                if ((i13 & 1) == 0) {
                    break;
                }
                i11 += measuredHeight;
                if ((i13 & 2) != 0) {
                    if (this.Q && (childAt instanceof CollapsingToolbarLayout)) {
                        CollapsingToolbarLayout collapsingToolbarLayout = (CollapsingToolbarLayout) childAt;
                        View view = collapsingToolbarLayout.f4975i;
                        if (view == null) {
                            i6 = 0;
                        } else {
                            View view2 = collapsingToolbarLayout.f4976j;
                            if (view2 != null && view2 != collapsingToolbarLayout) {
                                view = view2;
                            }
                            ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
                            if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
                                ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
                                i6 = marginLayoutParams.topMargin + marginLayoutParams.bottomMargin;
                            } else {
                                i6 = 0;
                            }
                        }
                        WeakHashMap weakHashMap = y0.f25901a;
                        iD = k0.d(collapsingToolbarLayout) - i6;
                    } else {
                        WeakHashMap weakHashMap2 = y0.f25901a;
                        iD = k0.d(childAt);
                    }
                    i11 -= iD;
                    break;
                }
            }
        }
        int iMax = Math.max(0, i11);
        this.f4944j = iMax;
        return iMax;
    }

    public final int getImmersiveTopInset() {
        if (this.Q) {
            return this.R;
        }
        return 0;
    }

    public boolean getIsMouse() {
        return this.L;
    }

    public int getLiftOnScrollTargetViewId() {
        return this.f4953s;
    }

    public final int getMinimumHeightForVisibleOverlappingContent() {
        int topInset = getTopInset();
        WeakHashMap weakHashMap = y0.f25901a;
        int iD = k0.d(this);
        if (iD == 0) {
            int childCount = getChildCount();
            iD = childCount >= 1 ? k0.d(getChildAt(childCount - 1)) : 0;
            if (iD == 0) {
                return getHeight() / 3;
            }
        }
        return (iD * 2) + topInset;
    }

    public int getPendingAction() {
        return this.f4946l;
    }

    public Drawable getStatusBarForeground() {
        return this.f4957x;
    }

    @Deprecated
    public float getTargetElevation() {
        return 0.0f;
    }

    public final int getTopInset() {
        y1 y1Var = this.f4947m;
        if (y1Var != null) {
            return y1Var.d();
        }
        return 0;
    }

    public final int getTotalScrollRange() {
        int i6 = this.f4942h;
        if (i6 != -1) {
            return i6;
        }
        int childCount = getChildCount();
        int iD = 0;
        for (int i10 = 0; i10 < childCount; i10++) {
            View childAt = getChildAt(i10);
            if (childAt.getVisibility() != 8) {
                f6.b bVar = (f6.b) childAt.getLayoutParams();
                int measuredHeight = childAt.getMeasuredHeight();
                int i11 = bVar.f10338a;
                if ((i11 & 1) == 0) {
                    break;
                }
                int topInset = measuredHeight + ((LinearLayout.LayoutParams) bVar).topMargin + ((LinearLayout.LayoutParams) bVar).bottomMargin + iD;
                if (i10 == 0) {
                    WeakHashMap weakHashMap = y0.f25901a;
                    if (k0.b(childAt)) {
                        topInset -= getTopInset();
                    }
                }
                iD = topInset;
                if ((i11 & 2) != 0) {
                    if (!getCanScroll()) {
                        WeakHashMap weakHashMap2 = y0.f25901a;
                        iD -= k0.d(childAt);
                        break;
                    }
                    iD += getTopInset() + this.I + 0;
                    break;
                }
            }
        }
        int iMax = Math.max(0, iD);
        this.f4942h = iMax;
        return iMax;
    }

    public int getUpNestedPreScrollRange() {
        return getTotalScrollRange();
    }

    public final void h() {
        i(false, false, true);
    }

    public final void i(boolean z2, boolean z3, boolean z9) {
        int i6 = 1;
        j(!z2, true);
        if (!z2) {
            i6 = this.O ? AppTransitionParams.TransitionParams.FLAG_ALPHA : 2;
        }
        this.f4946l = (z9 ? 8 : 0) | (z3 ? 4 : 0) | i6;
        requestLayout();
    }

    public final boolean j(boolean z2, boolean z3) {
        if (!z3 || this.f4951q == z2) {
            return false;
        }
        this.f4951q = z2;
        refreshDrawableState();
        int i6 = 1;
        if (this.f4952r && (getBackground() instanceof w6.h)) {
            w6.h hVar = (w6.h) getBackground();
            Resources resources = this.K;
            float dimension = resources.getDimension(R.dimen.sesl_appbar_elevation);
            float f10 = z2 ? 0.0f : dimension;
            if (!z2) {
                dimension = 0.0f;
            }
            ValueAnimator valueAnimator = this.f4955u;
            if (valueAnimator != null) {
                valueAnimator.cancel();
            }
            ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(f10, dimension);
            this.f4955u = valueAnimatorOfFloat;
            valueAnimatorOfFloat.setDuration(resources.getInteger(R.integer.app_bar_elevation_anim_duration));
            this.f4955u.setInterpolator(e6.a.f9219a);
            this.f4955u.addUpdateListener(new m(i6, this, hVar));
            this.f4955u.start();
        }
        return true;
    }

    public final boolean k(View view) {
        int i6;
        if (this.f4954t == null && (i6 = this.f4953s) != -1) {
            View viewFindViewById = view != null ? view.findViewById(i6) : null;
            if (viewFindViewById == null && (getParent() instanceof ViewGroup)) {
                viewFindViewById = ((ViewGroup) getParent()).findViewById(this.f4953s);
            }
            if (viewFindViewById != null) {
                this.f4954t = new WeakReference(viewFindViewById);
            }
        }
        WeakReference weakReference = this.f4954t;
        View view2 = weakReference != null ? (View) weakReference.get() : null;
        if (view2 != null) {
            view = view2;
        }
        return view != null && (view.canScrollVertically(-1) || view.getScrollY() > 0);
    }

    public final boolean l() {
        if (getChildCount() <= 0) {
            return false;
        }
        View childAt = getChildAt(0);
        if (childAt.getVisibility() == 8) {
            return false;
        }
        WeakHashMap weakHashMap = y0.f25901a;
        return !k0.b(childAt);
    }

    public final void m() {
        if (this.J) {
            return;
        }
        if (getImmBehavior() == null || !getCanScroll()) {
            float fG = g();
            float height = getHeight() - getTotalScrollRange();
            if (height == fG || height <= 0.0f) {
                return;
            }
            Log.i("AppBarLayout", "Internal collapsedHeight/ oldCollapsedHeight :" + fG + " newCollapsedHeight :" + height);
            this.J = false;
            this.f4959z = height;
            n();
        }
    }

    public final void n() {
        float differImmHeightRatio;
        k0.f fVar;
        int windowHeight = getWindowHeight();
        float f10 = this.A;
        boolean z2 = this.C;
        if (!z2) {
            differImmHeightRatio = this.E;
        } else if (f10 != 0.0f) {
            differImmHeightRatio = (getCanScroll() ? getDifferImmHeightRatio() : 0.0f) + f10;
        } else {
            differImmHeightRatio = 0.0f;
        }
        float fG = windowHeight * differImmHeightRatio;
        if (fG == 0.0f) {
            if (!this.J && (getImmBehavior() == null || !getCanScroll())) {
                float fG2 = g();
                Log.i("AppBarLayout", "update InternalCollapsedHeight from updateInternalHeight() : " + fG2);
                this.J = false;
                this.f4959z = fG2;
            }
            fG = g();
        }
        try {
            fVar = (k0.f) getLayoutParams();
        } catch (ClassCastException e3) {
            Log.e("AppBarLayout", Log.getStackTraceString(e3));
            fVar = null;
        }
        StringBuilder sb2 = new StringBuilder("[updateInternalHeight] orientation : ");
        Resources resources = this.K;
        sb2.append(resources.getConfiguration().orientation);
        sb2.append(", density : ");
        sb2.append(resources.getConfiguration().densityDpi);
        sb2.append(", windowHeight : ");
        sb2.append(windowHeight);
        String string = sb2.toString();
        if (z2) {
            if (this.B && fVar != null) {
                ((ViewGroup.MarginLayoutParams) fVar).height = (int) fG;
                setLayoutParams(fVar);
                string = string + ", [1]updateInternalHeight: lp.height : " + ((ViewGroup.MarginLayoutParams) fVar).height + ", mCustomHeightProportion : " + f10;
            }
        } else if (fVar != null) {
            ((ViewGroup.MarginLayoutParams) fVar).height = (int) fG;
            setLayoutParams(fVar);
            string = string + ", [3]updateInternalHeight: lp.height : " + ((ViewGroup.MarginLayoutParams) fVar).height + ", mHeightProportion : " + this.E;
        }
        StringBuilder sbQ = com.honeyspace.ui.common.parser.a.q(string, " , mIsImmersiveScroll : ");
        sbQ.append(this.O);
        sbQ.append(" , mIsSetByUser : ");
        sbQ.append(this.P);
        sbQ.append(" , mImmersiveTopInset : ");
        sbQ.append(this.R);
        String string2 = sbQ.toString();
        WindowInsets rootWindowInsets = getRootView().getRootWindowInsets();
        if (rootWindowInsets != null) {
            string2 = string2 + ParserConstants.NEW_LINE + rootWindowInsets;
        }
        Log.i("AppBarLayout", string2);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.N = false;
        Drawable background = getBackground();
        if (background instanceof w6.h) {
            k9.a.q0(this, (w6.h) background);
        }
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        Drawable drawable = this.H;
        Resources resources = this.K;
        if (drawable != null) {
            setBackgroundDrawable(drawable == getBackground() ? this.H : getBackground());
        } else if (getBackground() != null) {
            Drawable background = getBackground();
            this.H = background;
            setBackgroundDrawable(background);
        } else {
            this.H = null;
            setBackgroundColor(resources.getColor(k9.a.a0(getContext()) ? R.color.sesl_action_bar_background_color_light : R.color.sesl_action_bar_background_color_dark));
        }
        if (this.G != configuration.screenHeightDp || this.F != configuration.orientation) {
            boolean z2 = this.D;
            if (!z2 && !this.J) {
                Log.i("AppBarLayout", "Update bottom padding");
                int dimensionPixelSize = resources.getDimensionPixelSize(R.dimen.sesl_extended_appbar_bottom_padding);
                this.I = dimensionPixelSize;
                setPadding(0, 0, 0, dimensionPixelSize);
                float dimensionPixelSize2 = resources.getDimensionPixelSize(R.dimen.sesl_action_bar_height_with_padding) + this.I;
                this.J = false;
                this.f4959z = dimensionPixelSize2;
            } else if (z2 && this.I == 0 && !this.J) {
                float dimensionPixelSize3 = resources.getDimensionPixelSize(R.dimen.sesl_action_bar_height_with_padding);
                this.J = false;
                this.f4959z = dimensionPixelSize3;
            }
        }
        if (!this.B) {
            ThreadLocal threadLocal = p.f20480a;
            this.E = k.a(resources, R.dimen.sesl_appbar_height_proportion);
        }
        n();
        if (this.f4951q || (this.F == 1 && configuration.orientation == 2)) {
            i(false, false, true);
        } else {
            i(true, false, true);
        }
        this.F = configuration.orientation;
        this.G = configuration.screenHeightDp;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final int[] onCreateDrawableState(int i6) {
        if (this.w == null) {
            this.w = new int[4];
        }
        int[] iArr = this.w;
        int[] iArrOnCreateDrawableState = super.onCreateDrawableState(i6 + iArr.length);
        boolean z2 = this.f4950p;
        iArr[0] = z2 ? R.attr.state_liftable : -2130969836;
        iArr[1] = (z2 && this.f4951q) ? R.attr.state_lifted : -2130969837;
        iArr[2] = z2 ? R.attr.state_collapsible : -2130969830;
        iArr[3] = (z2 && this.f4951q) ? R.attr.state_collapsed : -2130969829;
        return View.mergeDrawableStates(iArrOnCreateDrawableState, iArr);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        this.N = true;
        SeslImmersiveScrollBehavior immBehavior = getImmBehavior();
        if (immBehavior != null) {
            Log.i("SeslImmersiveScrollBehavior", "DetachedFromWindow");
            i iVar = immBehavior.V;
            if (iVar != null) {
                immBehavior.U.removeOnControllableInsetsChangedListener(iVar);
                immBehavior.V = null;
            }
            immBehavior.T = null;
            immBehavior.S = null;
            immBehavior.X = false;
        }
        super.onDetachedFromWindow();
        WeakReference weakReference = this.f4954t;
        if (weakReference != null) {
            weakReference.clear();
        }
        this.f4954t = null;
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        boolean z3;
        super.onLayout(z2, i6, i10, i11, i12);
        WeakHashMap weakHashMap = y0.f25901a;
        boolean z9 = true;
        if (k0.b(this) && l()) {
            int topInset = getTopInset();
            for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
                getChildAt(childCount).offsetTopAndBottom(topInset);
            }
        }
        e();
        this.f4945k = false;
        int childCount2 = getChildCount();
        for (int i13 = 0; i13 < childCount2; i13++) {
            if (((f6.b) getChildAt(i13).getLayoutParams()).f10340c != null) {
                this.f4945k = true;
                break;
            }
        }
        Drawable drawable = this.f4957x;
        if (drawable != null) {
            drawable.setBounds(0, 0, getWidth(), getTopInset());
        }
        if (this.f4949o) {
            return;
        }
        if (!this.f4952r) {
            int childCount3 = getChildCount();
            int i14 = 0;
            while (true) {
                if (i14 >= childCount3) {
                    z3 = false;
                    break;
                }
                int i15 = ((f6.b) getChildAt(i14).getLayoutParams()).f10338a;
                if ((i15 & 1) == 1 && (i15 & 10) != 0) {
                    z3 = true;
                    break;
                }
                i14++;
            }
            if (!z3) {
                z9 = false;
            }
        }
        if (this.f4950p != z9) {
            this.f4950p = z9;
            refreshDrawableState();
        }
    }

    @Override // android.widget.LinearLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        n();
        super.onMeasure(i6, i10);
        int mode = View.MeasureSpec.getMode(i10);
        if (mode != 1073741824) {
            WeakHashMap weakHashMap = y0.f25901a;
            if (k0.b(this) && l()) {
                int measuredHeight = getMeasuredHeight();
                if (mode == Integer.MIN_VALUE) {
                    measuredHeight = k9.c.k(getTopInset() + getMeasuredHeight(), 0, View.MeasureSpec.getSize(i10));
                } else if (mode == 0) {
                    measuredHeight += getTopInset();
                }
                setMeasuredDimension(getMeasuredWidth(), measuredHeight);
            }
        }
        e();
    }

    public void setCanScroll(boolean z2) {
        if (this.Q != z2) {
            this.Q = z2;
            e();
            requestLayout();
        }
    }

    @Override // android.view.View
    public void setElevation(float f10) {
        super.setElevation(f10);
        Drawable background = getBackground();
        if (background instanceof w6.h) {
            ((w6.h) background).j(f10);
        }
    }

    public void setExpanded(boolean z2) {
        WeakHashMap weakHashMap = y0.f25901a;
        i(z2, n0.c(this), true);
    }

    public void setImmersiveTopInset(int i6) {
        this.R = i6;
    }

    public void setLiftOnScroll(boolean z2) {
        this.f4952r = z2;
    }

    public void setLiftOnScrollTargetView(View view) {
        this.f4953s = -1;
        if (view != null) {
            this.f4954t = new WeakReference(view);
            return;
        }
        WeakReference weakReference = this.f4954t;
        if (weakReference != null) {
            weakReference.clear();
        }
        this.f4954t = null;
    }

    public void setLiftOnScrollTargetViewId(int i6) {
        this.f4953s = i6;
        WeakReference weakReference = this.f4954t;
        if (weakReference != null) {
            weakReference.clear();
        }
        this.f4954t = null;
    }

    public void setLiftableOverrideEnabled(boolean z2) {
        this.f4949o = z2;
    }

    @Override // android.widget.LinearLayout
    public void setOrientation(int i6) {
        if (i6 != 1) {
            throw new IllegalArgumentException("AppBarLayout is always vertical and does not support horizontal orientation");
        }
        super.setOrientation(i6);
    }

    public void setStatusBarForeground(Drawable drawable) {
        Drawable drawable2 = this.f4957x;
        if (drawable2 != drawable) {
            if (drawable2 != null) {
                drawable2.setCallback(null);
            }
            Drawable drawableMutate = drawable != null ? drawable.mutate() : null;
            this.f4957x = drawableMutate;
            boolean z2 = false;
            if (drawableMutate != null) {
                if (drawableMutate.isStateful()) {
                    this.f4957x.setState(getDrawableState());
                }
                Drawable drawable3 = this.f4957x;
                WeakHashMap weakHashMap = y0.f25901a;
                s0.c.b(drawable3, l0.d(this));
                this.f4957x.setVisible(getVisibility() == 0, false);
                this.f4957x.setCallback(this);
            }
            if (this.f4957x != null && getTopInset() > 0) {
                z2 = true;
            }
            setWillNotDraw(!z2);
            WeakHashMap weakHashMap2 = y0.f25901a;
            k0.k(this);
        }
    }

    public void setStatusBarForegroundColor(int i6) {
        setStatusBarForeground(new ColorDrawable(i6));
    }

    public void setStatusBarForegroundResource(int i6) {
        setStatusBarForeground(k9.c.E(getContext(), i6));
    }

    @Deprecated
    public void setTargetElevation(float f10) {
        tm.a.q0(this, f10);
    }

    @Override // android.view.View
    public void setVisibility(int i6) {
        super.setVisibility(i6);
        boolean z2 = i6 == 0;
        Drawable drawable = this.f4957x;
        if (drawable != null) {
            drawable.setVisible(z2, false);
        }
    }

    @Override // android.view.View
    public final boolean verifyDrawable(Drawable drawable) {
        return super.verifyDrawable(drawable) || drawable == this.f4957x;
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    public final LinearLayout.LayoutParams generateDefaultLayoutParams() {
        return new f6.b();
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    public final /* bridge */ /* synthetic */ LinearLayout.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return c(layoutParams);
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new f6.b(getContext(), attributeSet);
    }

    @Override // android.widget.LinearLayout, android.view.ViewGroup
    public final LinearLayout.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new f6.b(getContext(), attributeSet);
    }

    public static class BaseBehavior<T extends AppBarLayout> extends f6.g {
        public float A;
        public boolean B;
        public boolean C;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public int f4960m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public int f4961n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public ValueAnimator f4962o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public f f4963p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public WeakReference f4964q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public boolean f4965r;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public boolean f4966s;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        public boolean f4967t;

        /* JADX INFO: renamed from: u, reason: collision with root package name */
        public boolean f4968u;

        /* JADX INFO: renamed from: v, reason: collision with root package name */
        public float f4969v;
        public float w;

        /* JADX INFO: renamed from: x, reason: collision with root package name */
        public boolean f4970x;

        /* JADX INFO: renamed from: y, reason: collision with root package name */
        public boolean f4971y;

        /* JADX INFO: renamed from: z, reason: collision with root package name */
        public int f4972z;

        public BaseBehavior() {
            this.f4967t = false;
            this.f4968u = false;
            this.f4970x = false;
            this.f4972z = -1;
            this.A = 0.0f;
            this.B = false;
            this.C = false;
        }

        public static View A(CoordinatorLayout coordinatorLayout) {
            int childCount = coordinatorLayout.getChildCount();
            for (int i6 = 0; i6 < childCount; i6++) {
                View childAt = coordinatorLayout.getChildAt(i6);
                if ((childAt instanceof s) || (childAt instanceof ListView) || (childAt instanceof ScrollView)) {
                    return childAt;
                }
            }
            return null;
        }

        public static int B(AppBarLayout appBarLayout, int i6) {
            int paddingBottom = i6 + (appBarLayout.f4951q ? appBarLayout.getPaddingBottom() : 0);
            int childCount = appBarLayout.getChildCount();
            for (int i10 = 0; i10 < childCount; i10++) {
                View childAt = appBarLayout.getChildAt(i10);
                int top = childAt.getTop();
                int bottom = childAt.getBottom();
                f6.b bVar = (f6.b) childAt.getLayoutParams();
                if ((bVar.f10338a & 32) == 32) {
                    top -= ((LinearLayout.LayoutParams) bVar).topMargin;
                    bottom += ((LinearLayout.LayoutParams) bVar).bottomMargin;
                }
                int i11 = -paddingBottom;
                if (top <= i11 && bottom >= i11) {
                    return i10;
                }
            }
            return -1;
        }

        /* JADX WARN: Code duplicated, block: B:28:0x0068  */
        public static void L(CoordinatorLayout coordinatorLayout, AppBarLayout appBarLayout, int i6, int i10) {
            View childAt;
            boolean zK;
            int iAbs = Math.abs(i6);
            int childCount = appBarLayout.getChildCount();
            boolean z2 = false;
            int i11 = 0;
            while (true) {
                if (i11 >= childCount) {
                    childAt = null;
                    break;
                }
                childAt = appBarLayout.getChildAt(i11);
                if (iAbs >= childAt.getTop() && iAbs <= childAt.getBottom()) {
                    break;
                } else {
                    i11++;
                }
            }
            if (childAt != null) {
                int i12 = ((f6.b) childAt.getLayoutParams()).f10338a;
                if ((i12 & 1) != 0) {
                    WeakHashMap weakHashMap = y0.f25901a;
                    int iD = k0.d(childAt);
                    if (i10 <= 0 || (i12 & 12) == 0 ? (i12 & 2) == 0 || (-i6) < ((childAt.getBottom() - iD) - appBarLayout.getTopInset()) - appBarLayout.getImmersiveTopInset() : (-i6) < ((childAt.getBottom() - iD) - appBarLayout.getTopInset()) - appBarLayout.getImmersiveTopInset()) {
                        zK = false;
                    } else {
                        zK = true;
                    }
                } else {
                    zK = false;
                }
            } else {
                zK = false;
            }
            if (appBarLayout.f4952r) {
                zK = appBarLayout.k(A(coordinatorLayout));
            }
            if (appBarLayout.j(zK, !appBarLayout.f4949o)) {
                ArrayList arrayList = (ArrayList) ((androidx.collection.k) coordinatorLayout.f1646h.f24861b).get(appBarLayout);
                List arrayList2 = arrayList != null ? new ArrayList(arrayList) : null;
                if (arrayList2 == null) {
                    arrayList2 = Collections.emptyList();
                }
                int size = arrayList2.size();
                for (int i13 = 0; i13 < size; i13++) {
                    k0.c cVar = ((k0.f) ((View) arrayList2.get(i13)).getLayoutParams()).f15998a;
                    if (cVar instanceof ScrollingViewBehavior) {
                        if (((ScrollingViewBehavior) cVar).f10359f == 0) {
                            break;
                        }
                        z2 = true;
                        break;
                    }
                }
                if (z2) {
                    appBarLayout.jumpDrawablesToCurrentState();
                }
            }
        }

        @Override // k0.c
        /* JADX INFO: renamed from: C, reason: merged with bridge method [inline-methods] */
        public boolean j(CoordinatorLayout coordinatorLayout, AppBarLayout appBarLayout, int i6, int i10, int i11) {
            if (((ViewGroup.MarginLayoutParams) ((k0.f) appBarLayout.getLayoutParams())).height != -2) {
                return false;
            }
            coordinatorLayout.s(appBarLayout, i6, i10, View.MeasureSpec.makeMeasureSpec(0, 0));
            return true;
        }

        @Override // k0.c
        /* JADX INFO: renamed from: D, reason: merged with bridge method [inline-methods] */
        public void l(CoordinatorLayout coordinatorLayout, AppBarLayout appBarLayout, View view, int i6, int i10, int[] iArr, int i11) {
            int i12;
            int i13;
            OverScroller overScroller;
            if (i10 != 0) {
                if (i10 < 0) {
                    int i14 = -appBarLayout.getTotalScrollRange();
                    int downNestedPreScrollRange = appBarLayout.getDownNestedPreScrollRange() + i14;
                    this.f4967t = true;
                    this.f4968u = false;
                    if (appBarLayout.getBottom() >= ((double) appBarLayout.getHeight()) * 0.52d) {
                        this.B = true;
                    }
                    if (i10 < -30) {
                        this.f4967t = true;
                    } else {
                        this.A = 0.0f;
                        this.f4967t = false;
                    }
                    i13 = i14;
                    i12 = downNestedPreScrollRange;
                } else {
                    int i15 = -appBarLayout.getUpNestedPreScrollRange();
                    this.f4967t = false;
                    this.f4968u = true;
                    if (appBarLayout.getBottom() <= ((double) appBarLayout.getHeight()) * 0.43d) {
                        this.B = true;
                    }
                    if (i10 > 30) {
                        this.f4968u = true;
                    } else {
                        this.A = 0.0f;
                        this.f4968u = false;
                    }
                    if (t() == i15) {
                        this.C = true;
                    }
                    i12 = 0;
                    i13 = i15;
                }
                if ((this.f10346c != null) && (overScroller = this.f10347d) != null) {
                    overScroller.forceFinished(true);
                }
                if (i13 != i12) {
                    iArr[1] = w(coordinatorLayout, appBarLayout, i10, i13, i12);
                }
            }
            if (appBarLayout.f4952r) {
                appBarLayout.j(appBarLayout.k(view), !appBarLayout.f4949o);
            }
            J(i10, appBarLayout, view, i11);
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // k0.c
        /* JADX INFO: renamed from: E, reason: merged with bridge method [inline-methods] */
        public void m(CoordinatorLayout coordinatorLayout, AppBarLayout appBarLayout, View view, int i6, int i10, int i11, int i12, int i13, int[] iArr) {
            int iB;
            if (!this.f4971y && ((iB = B(appBarLayout, v())) < 0 || (((f6.b) appBarLayout.getChildAt(iB).getLayoutParams()).f10338a & AppTransitionParams.TransitionParams.FLAG_WIDGET) != 65536)) {
                if (i12 >= 0 || this.C) {
                    WeakHashMap weakHashMap = y0.f25901a;
                    if (view instanceof r) {
                        ((r) view).stopNestedScroll(1);
                    }
                } else {
                    iArr[1] = w(coordinatorLayout, appBarLayout, i12, -appBarLayout.getDownNestedScrollRange(), 0);
                    J(i12, appBarLayout, view, i13);
                }
            } else if (i12 < 0) {
                iArr[1] = w(coordinatorLayout, appBarLayout, i12, -appBarLayout.getDownNestedScrollRange(), 0);
                J(i12, appBarLayout, view, i13);
            }
            if (i12 == 0) {
                K(coordinatorLayout, appBarLayout);
            }
        }

        /* JADX WARN: Code duplicated, block: B:17:0x002b  */
        @Override // k0.c
        /* JADX INFO: renamed from: F, reason: merged with bridge method [inline-methods] */
        public boolean q(CoordinatorLayout coordinatorLayout, AppBarLayout appBarLayout, View view, View view2, int i6, int i10) {
            boolean z2;
            ValueAnimator valueAnimator;
            if ((i6 & 2) == 0) {
                z2 = false;
            } else {
                if (!appBarLayout.f4952r) {
                    if (!((appBarLayout.getTotalScrollRange() != 0) && coordinatorLayout.getHeight() - view.getHeight() <= appBarLayout.getHeight())) {
                        z2 = false;
                    }
                }
                z2 = true;
            }
            if (z2 && (valueAnimator = this.f4962o) != null) {
                valueAnimator.cancel();
            }
            if (appBarLayout.getBottom() <= appBarLayout.g()) {
                this.f4966s = true;
                appBarLayout.j(true, true);
                this.f4969v = 0.0f;
            } else {
                this.f4966s = false;
                appBarLayout.j(false, true);
            }
            appBarLayout.m();
            this.f4964q = null;
            this.f4961n = i10;
            this.f4971y = appBarLayout.getIsMouse();
            return z2;
        }

        @Override // k0.c
        /* JADX INFO: renamed from: G, reason: merged with bridge method [inline-methods] */
        public void r(CoordinatorLayout coordinatorLayout, AppBarLayout appBarLayout, View view, int i6) {
            int i10;
            int i11 = this.f10354k;
            if (i11 == 3 || i11 == 1 || (i10 = this.f10353j) == 3 || i10 == 1) {
                I(coordinatorLayout, appBarLayout);
            }
            if (this.f4961n == 0 || i6 == 1) {
                if (appBarLayout.f4952r) {
                    appBarLayout.j(appBarLayout.k(view), !appBarLayout.f4949o);
                }
                if (this.C) {
                    this.C = false;
                }
            }
            this.f4964q = new WeakReference(view);
        }

        public final f H(Parcelable parcelable, AppBarLayout appBarLayout) {
            int iT = t();
            int childCount = appBarLayout.getChildCount();
            for (int i6 = 0; i6 < childCount; i6++) {
                View childAt = appBarLayout.getChildAt(i6);
                int bottom = childAt.getBottom() + iT;
                if (childAt.getTop() + iT <= 0 && bottom >= 0) {
                    if (parcelable == null) {
                        parcelable = f1.b.f10139h;
                    }
                    f fVar = new f(parcelable);
                    boolean z2 = iT == 0;
                    fVar.f5013j = z2;
                    fVar.f5012i = !z2 && (-iT) >= appBarLayout.getTotalScrollRange();
                    fVar.f5014k = i6;
                    WeakHashMap weakHashMap = y0.f25901a;
                    fVar.f5016m = bottom == appBarLayout.getTopInset() + k0.d(childAt);
                    fVar.f5015l = bottom / childAt.getHeight();
                    return fVar;
                }
            }
            return null;
        }

        public final void I(CoordinatorLayout coordinatorLayout, AppBarLayout appBarLayout) {
            int iV = v() - (appBarLayout.getPaddingTop() + appBarLayout.getTopInset());
            int iB = B(appBarLayout, iV);
            View childAt = coordinatorLayout.getChildAt(1);
            if (iB >= 0) {
                View childAt2 = appBarLayout.getChildAt(iB);
                f6.b bVar = (f6.b) childAt2.getLayoutParams();
                int i6 = bVar.f10338a;
                if ((i6 & AppTransitionParams.TransitionParams.FLAG_SCALE) == 4096) {
                    this.f10355l = true;
                    return;
                }
                this.f10355l = false;
                appBarLayout.getCanScroll();
                if (appBarLayout.getBottom() < appBarLayout.g()) {
                    if (appBarLayout.getCanScroll()) {
                        int iG = (((int) appBarLayout.g()) - appBarLayout.getTotalScrollRange()) + 0;
                        int i10 = -appBarLayout.getTotalScrollRange();
                        int i11 = ((double) (appBarLayout.getBottom() + 0)) >= ((double) appBarLayout.g()) * 0.48d ? iG : i10;
                        if (!this.f4968u) {
                            i10 = i11;
                        }
                        if (!this.f4967t) {
                            iG = i10;
                        }
                        z(coordinatorLayout, appBarLayout, k9.c.k(iG, -appBarLayout.getTotalScrollRange(), 0));
                        return;
                    }
                    return;
                }
                int topInset = -childAt2.getTop();
                int iD = -childAt2.getBottom();
                if (iB == 0) {
                    WeakHashMap weakHashMap = y0.f25901a;
                    if (k0.b(appBarLayout) && k0.b(childAt2)) {
                        topInset -= appBarLayout.getTopInset();
                    }
                }
                if (!((i6 & 2) == 2)) {
                    if ((i6 & 5) == 5) {
                        WeakHashMap weakHashMap2 = y0.f25901a;
                        int iD2 = k0.d(childAt2) + iD;
                        if (iV < iD2) {
                            topInset = iD2;
                        } else {
                            iD = iD2;
                        }
                    }
                } else if (appBarLayout.getCanScroll()) {
                    iD = (int) ((appBarLayout.g() - appBarLayout.getPaddingBottom()) + iD);
                } else {
                    WeakHashMap weakHashMap3 = y0.f25901a;
                    iD += k0.d(childAt2);
                }
                if ((i6 & 32) == 32) {
                    topInset += ((LinearLayout.LayoutParams) bVar).topMargin;
                    iD -= ((LinearLayout.LayoutParams) bVar).bottomMargin;
                }
                int i12 = (!this.f4966s ? ((double) iV) < ((double) (iD + topInset)) * 0.43d : ((double) iV) < ((double) (iD + topInset)) * 0.52d) ? topInset : iD;
                if (childAt == null) {
                    int i13 = AppBarLayout.U;
                    Log.w("AppBarLayout", "coordinatorLayout.getChildAt(1) is null");
                    topInset = i12;
                } else {
                    if (this.f4968u) {
                        this.f4968u = false;
                        this.f4967t = false;
                    } else {
                        iD = i12;
                    }
                    if (!this.f4967t || childAt.getTop() <= appBarLayout.g()) {
                        topInset = iD;
                    } else {
                        this.f4967t = false;
                    }
                }
                z(coordinatorLayout, appBarLayout, k9.c.k(topInset, -appBarLayout.getTotalScrollRange(), 0));
            }
        }

        /* JADX WARN: Multi-variable type inference failed */
        public final void J(int i6, AppBarLayout appBarLayout, View view, int i10) {
            if (i10 == 1) {
                int iV = v();
                if ((i6 >= 0 || iV != 0) && (i6 <= 0 || iV != (-appBarLayout.getDownNestedScrollRange()))) {
                    return;
                }
                WeakHashMap weakHashMap = y0.f25901a;
                if (view instanceof r) {
                    ((r) view).stopNestedScroll(1);
                }
            }
        }

        /* JADX WARN: Code duplicated, block: B:35:0x009d  */
        public final void K(CoordinatorLayout coordinatorLayout, AppBarLayout appBarLayout) {
            View viewA;
            boolean z2;
            boolean z3;
            y0.h(z0.f.f26191f.a(), coordinatorLayout);
            boolean z9 = false;
            y0.f(0, coordinatorLayout);
            y0.h(z0.f.f26192g.a(), coordinatorLayout);
            y0.f(0, coordinatorLayout);
            if (appBarLayout.getTotalScrollRange() == 0 || (viewA = A(coordinatorLayout)) == null) {
                return;
            }
            int childCount = appBarLayout.getChildCount();
            int i6 = 0;
            while (true) {
                z2 = true;
                if (i6 >= childCount) {
                    z3 = false;
                    break;
                } else {
                    if (((f6.b) appBarLayout.getChildAt(i6).getLayoutParams()).f10338a != 0) {
                        z3 = true;
                        break;
                    }
                    i6++;
                }
            }
            if (z3) {
                if (!(v0.a(coordinatorLayout) != null)) {
                    y0.j(coordinatorLayout, new b(this));
                }
                if (v() != (-appBarLayout.getTotalScrollRange())) {
                    y0.i(coordinatorLayout, z0.f.f26191f, new d(appBarLayout, false));
                    z9 = true;
                }
                if (v() == 0) {
                    z2 = z9;
                } else if (viewA.canScrollVertically(-1)) {
                    int i10 = -appBarLayout.getDownNestedPreScrollRange();
                    if (i10 != 0) {
                        y0.i(coordinatorLayout, z0.f.f26192g, new c(this, coordinatorLayout, appBarLayout, viewA, i10));
                    } else {
                        z2 = z9;
                    }
                } else {
                    y0.i(coordinatorLayout, z0.f.f26192g, new d(appBarLayout, true));
                }
                this.f4965r = z2;
            }
        }

        @Override // f6.m, k0.c
        public final boolean i(CoordinatorLayout coordinatorLayout, View view, int i6) {
            int iRound;
            AppBarLayout appBarLayout = (AppBarLayout) view;
            super.i(coordinatorLayout, appBarLayout, i6);
            int pendingAction = appBarLayout.getPendingAction();
            f fVar = this.f4963p;
            if (fVar == null || (pendingAction & 8) != 0) {
                if (pendingAction != 0) {
                    boolean z2 = (pendingAction & 4) != 0;
                    if ((pendingAction & 2) != 0) {
                        float fG = (((appBarLayout.getCanScroll() && (((Behavior) ((k0.f) appBarLayout.getLayoutParams()).f15998a) instanceof SeslImmersiveScrollBehavior)) ? ((int) appBarLayout.g()) + 0 : 0) + (-appBarLayout.getTotalScrollRange())) - appBarLayout.getImmersiveTopInset();
                        if (z2) {
                            z(coordinatorLayout, appBarLayout, (int) fG);
                        } else {
                            y(coordinatorLayout, appBarLayout, (int) fG);
                        }
                    } else if ((pendingAction & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0) {
                        float fG2 = ((appBarLayout.getCanScroll() && (((Behavior) ((k0.f) appBarLayout.getLayoutParams()).f15998a) instanceof SeslImmersiveScrollBehavior)) ? ((int) appBarLayout.g()) + 0 : 0) + (-appBarLayout.getTotalScrollRange());
                        if (coordinatorLayout.getContext().getResources().getConfiguration().orientation == 1 && appBarLayout.getImmersiveTopInset() == 0 && appBarLayout.E == 0.0f) {
                            fG2 = 0.0f;
                        }
                        if (z2) {
                            z(coordinatorLayout, appBarLayout, (int) fG2);
                        } else {
                            y(coordinatorLayout, appBarLayout, (int) fG2);
                        }
                    } else if ((pendingAction & 1) != 0) {
                        if (z2) {
                            z(coordinatorLayout, appBarLayout, 0);
                        } else {
                            y(coordinatorLayout, appBarLayout, 0);
                        }
                    }
                }
            } else if (fVar.f5012i) {
                y(coordinatorLayout, appBarLayout, -appBarLayout.getTotalScrollRange());
            } else if (fVar.f5013j) {
                y(coordinatorLayout, appBarLayout, 0);
            } else {
                View childAt = appBarLayout.getChildAt(fVar.f5014k);
                int i10 = -childAt.getBottom();
                if (this.f4963p.f5016m) {
                    WeakHashMap weakHashMap = y0.f25901a;
                    iRound = appBarLayout.getTopInset() + k0.d(childAt) + i10;
                } else {
                    iRound = Math.round(childAt.getHeight() * this.f4963p.f5015l) + i10;
                }
                y(coordinatorLayout, appBarLayout, iRound);
            }
            appBarLayout.f4946l = 0;
            this.f4963p = null;
            int iK = k9.c.k(t(), -appBarLayout.getTotalScrollRange(), 0);
            n nVar = this.f10367a;
            if (nVar != null) {
                nVar.b(iK);
            } else {
                this.f10368b = iK;
            }
            L(coordinatorLayout, appBarLayout, t(), 0);
            appBarLayout.f(t());
            K(coordinatorLayout, appBarLayout);
            return true;
        }

        @Override // k0.c
        public final boolean k(View view, View view2, float f10) {
            this.A = f10;
            if (f10 < -300.0f) {
                this.f4967t = true;
                this.f4968u = false;
            } else {
                if (f10 <= 300.0f) {
                    this.A = 0.0f;
                    this.f4967t = false;
                    this.f4968u = false;
                    return true;
                }
                this.f4967t = false;
                this.f4968u = true;
            }
            return false;
        }

        @Override // k0.c
        public final void o(View view, Parcelable parcelable) {
            if (!(parcelable instanceof f)) {
                this.f4963p = null;
            } else {
                f fVar = this.f4963p;
                this.f4963p = (f) parcelable;
            }
        }

        @Override // k0.c
        public final Parcelable p(View view) {
            AbsSavedState absSavedState = View.BaseSavedState.EMPTY_STATE;
            f fVarH = H(absSavedState, (AppBarLayout) view);
            return fVarH == null ? absSavedState : fVarH;
        }

        /* JADX WARN: Code duplicated, block: B:17:0x0054  */
        /* JADX WARN: Code duplicated, block: B:19:0x0060  */
        /* JADX WARN: Code duplicated, block: B:21:0x0066  */
        /* JADX WARN: Code duplicated, block: B:22:0x006b  */
        /* JADX WARN: Code duplicated, block: B:24:0x006f  */
        /* JADX WARN: Code duplicated, block: B:25:0x0074  */
        /* JADX WARN: Code duplicated, block: B:28:0x007e  */
        /* JADX WARN: Code duplicated, block: B:66:0x0160  */
        @Override // k0.c
        public final boolean s(CoordinatorLayout coordinatorLayout, View view, MotionEvent motionEvent) {
            VelocityTracker velocityTracker;
            VelocityTracker velocityTracker2;
            float f10;
            AppBarLayout appBarLayout = (AppBarLayout) view;
            if (this.f4972z < 0) {
                this.f4972z = ViewConfiguration.get(coordinatorLayout.getContext()).getScaledTouchSlop();
            }
            int action = motionEvent.getAction();
            this.f4971y = appBarLayout.getIsMouse();
            if (action == 0) {
                this.f4970x = true;
                motionEvent.getX();
                this.w = motionEvent.getY();
                this.f4969v = 0.0f;
            } else if (action == 1) {
                if (Math.abs(this.f4969v) > 21.0f) {
                    f10 = this.f4969v;
                    if (f10 < 0.0f) {
                        this.f4968u = true;
                        this.f4967t = false;
                    } else if (f10 > 0.0f) {
                        this.f4968u = false;
                        this.f4967t = true;
                    }
                } else {
                    this.f4968u = false;
                    this.f4967t = false;
                    this.w = 0.0f;
                }
                if (this.f4970x) {
                    this.f4970x = false;
                    I(coordinatorLayout, appBarLayout);
                }
            } else if (action == 2) {
                this.f4970x = true;
                float y2 = motionEvent.getY();
                float f11 = y2 - this.w;
                if (f11 != 0.0f) {
                    this.f4969v = f11;
                }
                if (Math.abs(this.f4969v) > this.f4972z) {
                    this.w = y2;
                }
            } else if (action == 3) {
                if (Math.abs(this.f4969v) > 21.0f) {
                    f10 = this.f4969v;
                    if (f10 < 0.0f) {
                        this.f4968u = true;
                        this.f4967t = false;
                    } else if (f10 > 0.0f) {
                        this.f4968u = false;
                        this.f4967t = true;
                    }
                } else {
                    this.f4968u = false;
                    this.f4967t = false;
                    this.w = 0.0f;
                }
                if (this.f4970x) {
                    this.f4970x = false;
                    I(coordinatorLayout, appBarLayout);
                }
            }
            this.f10354k = motionEvent.getAction();
            int actionMasked = motionEvent.getActionMasked();
            int i6 = 6;
            if (actionMasked != 1) {
                if (actionMasked == 2) {
                    int iFindPointerIndex = motionEvent.findPointerIndex(this.f10349f);
                    if (iFindPointerIndex == -1) {
                        return false;
                    }
                    int y10 = (int) motionEvent.getY(iFindPointerIndex);
                    int i10 = this.f10350g - y10;
                    this.f10350g = y10;
                    w(coordinatorLayout, appBarLayout, i10, -appBarLayout.getDownNestedScrollRange(), 0);
                } else if (actionMasked != 3) {
                    if (actionMasked == 6) {
                        int i11 = motionEvent.getActionIndex() != 0 ? 0 : 1;
                        this.f10349f = motionEvent.getPointerId(i11);
                        this.f10350g = (int) (motionEvent.getY(i11) + 0.5f);
                    }
                }
                velocityTracker2 = this.f10352i;
                if (velocityTracker2 != null) {
                    velocityTracker2.addMovement(motionEvent);
                }
                return this.f10348e;
            }
            if (this.f10355l && (velocityTracker = this.f10352i) != null) {
                velocityTracker.addMovement(motionEvent);
                this.f10352i.computeCurrentVelocity(1000);
                float yVelocity = this.f10352i.getYVelocity(this.f10349f);
                int i12 = -appBarLayout.getTotalScrollRange();
                android.support.v4.media.i iVar = this.f10346c;
                if (iVar != null) {
                    appBarLayout.removeCallbacks(iVar);
                    this.f10346c = null;
                }
                if (this.f10347d == null) {
                    this.f10347d = new OverScroller(appBarLayout.getContext());
                }
                this.f10347d.fling(0, t(), 0, Math.round(yVelocity), 0, 0, i12, 0);
                if (this.f10347d.computeScrollOffset()) {
                    android.support.v4.media.i iVar2 = new android.support.v4.media.i(this, coordinatorLayout, i6, appBarLayout);
                    this.f10346c = iVar2;
                    WeakHashMap weakHashMap = y0.f25901a;
                    k0.m(appBarLayout, iVar2);
                } else {
                    OverScroller overScroller = this.f10347d;
                    if (overScroller != null) {
                        overScroller.forceFinished(true);
                    }
                }
            }
            this.f10348e = false;
            this.f10349f = -1;
            VelocityTracker velocityTracker3 = this.f10352i;
            if (velocityTracker3 != null) {
                velocityTracker3.recycle();
                this.f10352i = null;
            }
            velocityTracker2 = this.f10352i;
            if (velocityTracker2 != null) {
                velocityTracker2.addMovement(motionEvent);
            }
            return this.f10348e;
        }

        @Override // f6.g
        public final int v() {
            return t() + this.f4960m;
        }

        @Override // f6.g
        public final int x(CoordinatorLayout coordinatorLayout, View view, int i6, int i10, int i11) {
            int top;
            boolean zB;
            int topInset;
            AppBarLayout appBarLayout = (AppBarLayout) view;
            int iV = v();
            int i12 = 0;
            if (i10 == 0 || iV < i10 || iV > i11) {
                this.f4960m = 0;
            } else {
                int iK = k9.c.k(i6, i10, i11);
                if (iV != iK) {
                    if (!appBarLayout.f4945k) {
                        top = iK;
                        break;
                    }
                    int iAbs = Math.abs(iK);
                    int childCount = appBarLayout.getChildCount();
                    int i13 = 0;
                    while (true) {
                        if (i13 < childCount) {
                            View childAt = appBarLayout.getChildAt(i13);
                            f6.b bVar = (f6.b) childAt.getLayoutParams();
                            Interpolator interpolator = bVar.f10340c;
                            if (iAbs < childAt.getTop() || iAbs > childAt.getBottom()) {
                                i13++;
                            } else if (interpolator != null) {
                                int i14 = bVar.f10338a;
                                if ((i14 & 1) != 0) {
                                    topInset = childAt.getHeight() + ((LinearLayout.LayoutParams) bVar).topMargin + ((LinearLayout.LayoutParams) bVar).bottomMargin + 0;
                                    if ((i14 & 2) != 0) {
                                        WeakHashMap weakHashMap = y0.f25901a;
                                        topInset -= k0.d(childAt);
                                    }
                                } else {
                                    topInset = 0;
                                }
                                WeakHashMap weakHashMap2 = y0.f25901a;
                                if (k0.b(childAt)) {
                                    topInset -= appBarLayout.getTopInset();
                                }
                                if (topInset > 0) {
                                    float f10 = topInset;
                                    top = (childAt.getTop() + Math.round(interpolator.getInterpolation((iAbs - childAt.getTop()) / f10) * f10)) * Integer.signum(iK);
                                    break;
                                }
                            }
                        }
                        top = iK;
                        break;
                    }
                    n nVar = this.f10367a;
                    if (nVar != null) {
                        zB = nVar.b(top);
                    } else {
                        this.f10368b = top;
                        zB = false;
                    }
                    int i15 = iV - iK;
                    this.f4960m = iK - top;
                    if (zB) {
                        for (int i16 = 0; i16 < appBarLayout.getChildCount(); i16++) {
                            f6.b bVar2 = (f6.b) appBarLayout.getChildAt(i16).getLayoutParams();
                            android.support.v4.media.n nVar2 = bVar2.f10339b;
                            if (nVar2 != null && (bVar2.f10338a & 1) != 0) {
                                View childAt2 = appBarLayout.getChildAt(i16);
                                float fT = t();
                                Rect rect = (Rect) nVar2.f587h;
                                childAt2.getDrawingRect(rect);
                                appBarLayout.offsetDescendantRectToMyCoords(childAt2, rect);
                                rect.offset(0, -appBarLayout.getTopInset());
                                float fAbs = ((Rect) nVar2.f587h).top - Math.abs(fT);
                                if (fAbs <= 0.0f) {
                                    float fJ = 1.0f - k9.c.j(Math.abs(fAbs / ((Rect) nVar2.f587h).height()), 0.0f, 1.0f);
                                    float fHeight = (-fAbs) - ((((Rect) nVar2.f587h).height() * 0.3f) * (1.0f - (fJ * fJ)));
                                    childAt2.setTranslationY(fHeight);
                                    childAt2.getDrawingRect((Rect) nVar2.f588i);
                                    ((Rect) nVar2.f588i).offset(0, (int) (-fHeight));
                                    Rect rect2 = (Rect) nVar2.f588i;
                                    WeakHashMap weakHashMap3 = y0.f25901a;
                                    m0.c(childAt2, rect2);
                                } else {
                                    WeakHashMap weakHashMap4 = y0.f25901a;
                                    m0.c(childAt2, null);
                                    childAt2.setTranslationY(0.0f);
                                }
                            }
                        }
                    }
                    if (!zB && appBarLayout.f4945k) {
                        coordinatorLayout.i(appBarLayout);
                    }
                    appBarLayout.f(t());
                    L(coordinatorLayout, appBarLayout, iK, iK < iV ? -1 : 1);
                    i12 = i15;
                }
            }
            K(coordinatorLayout, appBarLayout);
            return i12;
        }

        public final void z(CoordinatorLayout coordinatorLayout, AppBarLayout appBarLayout, int i6) {
            float fAbs = Math.abs(this.A);
            int i10 = AppTransitionParams.TransitionParams.CLOSING_TRANSITION_DURATION_MS;
            int iAbs = (fAbs <= 0.0f || Math.abs(this.A) > 3000.0f) ? 250 : (int) (((double) (3000.0f - Math.abs(this.A))) * 0.4d);
            if (iAbs <= 250) {
                iAbs = 250;
            }
            if (this.B) {
                this.B = false;
            } else {
                i10 = iAbs;
            }
            if (Math.abs(this.A) < 2000.0f) {
                int iV = v();
                if (iV == i6) {
                    ValueAnimator valueAnimator = this.f4962o;
                    if (valueAnimator != null && valueAnimator.isRunning()) {
                        this.f4962o.cancel();
                    }
                } else {
                    ValueAnimator valueAnimator2 = this.f4962o;
                    if (valueAnimator2 == null) {
                        ValueAnimator valueAnimator3 = new ValueAnimator();
                        this.f4962o = valueAnimator3;
                        valueAnimator3.setInterpolator(e.a.f9127d);
                        this.f4962o.addUpdateListener(new a(this, coordinatorLayout, appBarLayout));
                    } else {
                        valueAnimator2.cancel();
                    }
                    this.f4962o.setDuration(Math.min(i10, 450));
                    this.f4962o.setIntValues(iV, i6);
                    this.f4962o.start();
                }
            }
            this.A = 0.0f;
        }

        public BaseBehavior(Context context, AttributeSet attributeSet) {
            super(0);
            this.f4967t = false;
            this.f4968u = false;
            this.f4970x = false;
            this.f4972z = -1;
            this.A = 0.0f;
            this.B = false;
            this.C = false;
        }
    }
}
