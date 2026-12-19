package com.google.android.material.tabs;

import a4.v;
import android.animation.Animator;
import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.text.TextUtils;
import android.util.AttributeSet;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityNodeInfo;
import android.widget.FrameLayout;
import android.widget.HorizontalScrollView;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import androidx.appcompat.widget.v1;
import androidx.viewpager.widget.ViewPager;
import com.android.systemui.unfold.compat.ScreenSizeFoldProviderKt;
import com.google.api.client.http.HttpStatusCodes;
import com.sec.android.app.launcher.R;
import e0.f;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.WeakHashMap;
import u3.a;
import u3.b;
import u4.b1;
import x0.e;
import y0.k0;
import y0.l0;
import y0.n0;
import y0.q0;
import y0.y0;
import z6.c;
import z6.d;
import z6.g;
import z6.h;
import z6.i;
import z6.j;

/* JADX INFO: loaded from: classes.dex */
@b
public class TabLayout extends HorizontalScrollView {

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public static final e f5244r0 = new e(16);
    public int A;
    public final int B;
    public int C;
    public int D;
    public boolean E;
    public boolean F;
    public int G;
    public int H;
    public boolean I;
    public b1 J;
    public d K;
    public final ArrayList L;
    public j M;
    public ValueAnimator N;
    public ViewPager O;
    public a P;
    public v1 Q;
    public h R;
    public c S;
    public boolean T;
    public final f U;
    public int V;
    public final Typeface W;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public final Typeface f5245a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public final boolean f5246b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public final int f5247c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public final int f5248d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f5249e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public final int f5250e0;
    public final int f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public boolean f5251g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f5252h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public int f5253h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f5254i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public int f5255i0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final ArrayList f5256j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public final int f5257j0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public g f5258k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public final int f5259k0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final z6.f f5260l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public final int f5261l0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f5262m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public final int f5263m0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f5264n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public final int f5265n0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f5266o;

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public final int f5267o0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public ColorStateList f5268p;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public final ColorStateList f5269p0;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public ColorStateList f5270q;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public final int f5271q0;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public ColorStateList f5272r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public Drawable f5273s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final PorterDuff.Mode f5274t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final float f5275u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final float f5276v;
    public final int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f5277x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final int f5278y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final int f5279z;

    public TabLayout(Context context, AttributeSet attributeSet) {
        super(k9.a.x0(context, attributeSet, R.attr.tabStyle, 2132018428), attributeSet, R.attr.tabStyle);
        this.f5256j = new ArrayList();
        this.f5277x = Integer.MAX_VALUE;
        this.G = -1;
        this.L = new ArrayList();
        this.U = new f(12, 1);
        this.V = 1;
        this.f5246b0 = false;
        this.f5248d0 = -1;
        this.f5250e0 = -1;
        this.f5251g0 = false;
        this.f5253h0 = -1;
        this.f5257j0 = -1;
        this.f5259k0 = -1;
        this.f5261l0 = -1;
        this.f5263m0 = 1;
        this.f5265n0 = 1;
        Context context2 = getContext();
        setHorizontalScrollBarEnabled(false);
        z6.f fVar = new z6.f(this, context2);
        this.f5260l = fVar;
        super.addView(fVar, 0, new FrameLayout.LayoutParams(-2, -1));
        TypedArray typedArrayObtainStyledAttributes = context2.obtainStyledAttributes(attributeSet, d6.a.F, R.attr.tabStyle, k9.a.a0(context2) ? 2132018429 : 2132018428);
        if (getBackground() instanceof ColorDrawable) {
            ColorDrawable colorDrawable = (ColorDrawable) getBackground();
            w6.h hVar = new w6.h();
            hVar.k(ColorStateList.valueOf(colorDrawable.getColor()));
            hVar.i(context2);
            WeakHashMap weakHashMap = y0.f25901a;
            hVar.j(q0.i(this));
            k0.q(this, hVar);
        }
        setSelectedTabIndicator(k9.a.I(context2, typedArrayObtainStyledAttributes, 8));
        setSelectedTabIndicatorColor(typedArrayObtainStyledAttributes.getColor(11, 0));
        fVar.a(typedArrayObtainStyledAttributes.getDimensionPixelSize(14, -1));
        this.f5255i0 = typedArrayObtainStyledAttributes.getColor(11, 0);
        setSelectedTabIndicatorGravity(typedArrayObtainStyledAttributes.getInt(13, 0));
        setTabIndicatorAnimationMode(typedArrayObtainStyledAttributes.getInt(10, 0));
        setTabIndicatorFullWidth(typedArrayObtainStyledAttributes.getBoolean(12, true));
        int dimensionPixelSize = typedArrayObtainStyledAttributes.getDimensionPixelSize(19, 0);
        this.f5264n = dimensionPixelSize;
        this.f5262m = dimensionPixelSize;
        typedArrayObtainStyledAttributes.getDimensionPixelSize(22, dimensionPixelSize);
        this.f5262m = typedArrayObtainStyledAttributes.getDimensionPixelSize(23, dimensionPixelSize);
        typedArrayObtainStyledAttributes.getDimensionPixelSize(21, dimensionPixelSize);
        this.f5264n = typedArrayObtainStyledAttributes.getDimensionPixelSize(20, dimensionPixelSize);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(26, 2132017975);
        this.f5266o = resourceId;
        int[] iArr = d.a.f8229z;
        TypedArray typedArrayObtainStyledAttributes2 = context2.obtainStyledAttributes(resourceId, iArr);
        this.f5275u = typedArrayObtainStyledAttributes2.getDimensionPixelSize(0, 0);
        this.f5246b0 = typedArrayObtainStyledAttributes2.getText(0).toString().contains("sp");
        this.f5268p = k9.a.E(context2, typedArrayObtainStyledAttributes2, 3);
        Resources resources = getResources();
        this.f5254i = resources.getDisplayMetrics().widthPixels;
        int scaledTouchSlop = ViewConfiguration.get(context2).getScaledTouchSlop();
        this.f5249e = scaledTouchSlop;
        this.f5252h = scaledTouchSlop;
        if (Build.VERSION.SDK_INT >= 34) {
            Typeface typefaceCreate = Typeface.create("sec", 0);
            this.W = Typeface.create(typefaceCreate, ScreenSizeFoldProviderKt.INNER_SCREEN_SMALLEST_SCREEN_WIDTH_THRESHOLD_DP, false);
            this.f5245a0 = Typeface.create(typefaceCreate, HttpStatusCodes.STATUS_CODE_BAD_REQUEST, false);
        } else {
            String string = resources.getString(R.string.sesl_font_family_regular);
            this.W = Typeface.create(string, 1);
            this.f5245a0 = Typeface.create(string, 0);
        }
        this.f5263m0 = resources.getDimensionPixelSize(R.dimen.sesl_tablayout_subtab_indicator_height);
        this.f5265n0 = resources.getDimensionPixelSize(R.dimen.sesl_tablayout_subtab_indicator_2nd_height);
        this.f0 = resources.getDimensionPixelSize(R.dimen.sesl_tab_min_side_space);
        int resourceId2 = typedArrayObtainStyledAttributes.getResourceId(1, 2132017977);
        this.f5267o0 = resourceId2;
        TypedArray typedArrayObtainStyledAttributes3 = context2.obtainStyledAttributes(resourceId2, iArr);
        try {
            this.f5269p0 = k9.a.E(context2, typedArrayObtainStyledAttributes3, 3);
            this.f5271q0 = typedArrayObtainStyledAttributes3.getDimensionPixelSize(0, 0);
            typedArrayObtainStyledAttributes2.recycle();
            typedArrayObtainStyledAttributes3.recycle();
            if (typedArrayObtainStyledAttributes.hasValue(2)) {
                this.f5269p0 = k9.a.E(context2, typedArrayObtainStyledAttributes, 2);
            }
            if (typedArrayObtainStyledAttributes.hasValue(0)) {
                this.f5269p0 = j(this.f5269p0.getDefaultColor(), typedArrayObtainStyledAttributes.getColor(0, 0));
            }
            if (typedArrayObtainStyledAttributes.hasValue(27)) {
                this.f5268p = k9.a.E(context2, typedArrayObtainStyledAttributes, 27);
            }
            if (typedArrayObtainStyledAttributes.hasValue(25)) {
                this.f5268p = j(this.f5268p.getDefaultColor(), typedArrayObtainStyledAttributes.getColor(25, 0));
            }
            this.f5270q = k9.a.E(context2, typedArrayObtainStyledAttributes, 6);
            this.f5274t = k9.a.k0(typedArrayObtainStyledAttributes.getInt(7, -1), null);
            this.f5272r = k9.a.E(context2, typedArrayObtainStyledAttributes, 24);
            this.B = typedArrayObtainStyledAttributes.getInt(9, 300);
            this.f5278y = typedArrayObtainStyledAttributes.getDimensionPixelSize(17, -1);
            this.f5279z = typedArrayObtainStyledAttributes.getDimensionPixelSize(16, -1);
            this.w = typedArrayObtainStyledAttributes.getResourceId(3, 0);
            typedArrayObtainStyledAttributes.getDimensionPixelSize(4, 0);
            this.D = typedArrayObtainStyledAttributes.getInt(18, 1);
            int i6 = typedArrayObtainStyledAttributes.getInt(5, 0);
            this.A = i6;
            this.f5247c0 = i6;
            this.E = typedArrayObtainStyledAttributes.getBoolean(15, false);
            this.I = typedArrayObtainStyledAttributes.getBoolean(28, false);
            typedArrayObtainStyledAttributes.recycle();
            this.f5276v = resources.getDimensionPixelSize(R.dimen.sesl_tab_text_size_2line);
            resources.getDimensionPixelSize(R.dimen.sesl_tab_scrollable_min_width);
            g();
        } catch (Throwable th2) {
            typedArrayObtainStyledAttributes2.recycle();
            typedArrayObtainStyledAttributes3.recycle();
            throw th2;
        }
    }

    public static void a(TabLayout tabLayout, TextView textView, int i6) {
        float f10 = tabLayout.getResources().getConfiguration().fontScale;
        if (textView == null || !tabLayout.f5246b0 || f10 <= 1.3f) {
            return;
        }
        textView.setTextSize(0, (i6 / f10) * 1.3f);
    }

    private int getDefaultHeight() {
        return this.V == 2 ? 56 : 60;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public int getSelectedTabTextColor() {
        ColorStateList colorStateList = this.f5268p;
        if (colorStateList != null) {
            return colorStateList.getColorForState(new int[]{android.R.attr.state_selected, android.R.attr.state_enabled}, colorStateList.getDefaultColor());
        }
        return -1;
    }

    private int getTabMinWidth() {
        int i6 = this.f5278y;
        if (i6 != -1) {
            return i6;
        }
        return 0;
    }

    private int getTabScrollRange() {
        return Math.max(0, ((this.f5260l.getWidth() - getWidth()) - getPaddingLeft()) - getPaddingRight());
    }

    public static ColorStateList j(int i6, int i10) {
        return new ColorStateList(new int[][]{HorizontalScrollView.SELECTED_STATE_SET, HorizontalScrollView.EMPTY_STATE_SET}, new int[]{i10, i6});
    }

    public static void v(TextView textView, int i6) {
        if (textView != null) {
            textView.setTextColor(i6);
        }
    }

    @Override // android.widget.HorizontalScrollView, android.view.ViewGroup
    public final void addView(View view) {
        e(view);
    }

    public final void c(d dVar) {
        ArrayList arrayList = this.L;
        if (arrayList.contains(dVar)) {
            return;
        }
        arrayList.add(dVar);
    }

    public final void d(g gVar, int i6, boolean z2) {
        if (gVar.f26225g != this) {
            throw new IllegalArgumentException("Tab belongs to a different TabLayout.");
        }
        gVar.f26223e = i6;
        ArrayList arrayList = this.f5256j;
        arrayList.add(i6, gVar);
        int size = arrayList.size();
        while (true) {
            i6++;
            if (i6 >= size) {
                break;
            } else {
                ((g) arrayList.get(i6)).f26223e = i6;
            }
        }
        i iVar = gVar.f26226h;
        iVar.setSelected(false);
        iVar.setActivated(false);
        int i10 = gVar.f26223e;
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-2, -1);
        x(layoutParams);
        this.f5260l.addView(iVar, i10, layoutParams);
        if (z2) {
            gVar.a();
        }
    }

    public final void e(View view) {
        if (!(view instanceof TabItem)) {
            throw new IllegalArgumentException("Only TabItem instances can be added to TabLayout");
        }
        TabItem tabItem = (TabItem) view;
        g gVarM = m();
        CharSequence charSequence = tabItem.f5241e;
        if (charSequence != null) {
            gVarM.b(charSequence);
        }
        Drawable drawable = tabItem.f5242h;
        if (drawable != null) {
            gVarM.f26220b = drawable;
            TabLayout tabLayout = gVarM.f26225g;
            if (tabLayout.A == 1 || tabLayout.D == 2) {
                tabLayout.y(true);
            }
            i iVar = gVarM.f26226h;
            if (iVar != null) {
                iVar.f();
            }
        }
        int i6 = tabItem.f5243i;
        if (i6 != 0) {
            View viewInflate = LayoutInflater.from(gVarM.f26226h.getContext()).inflate(i6, (ViewGroup) gVarM.f26226h, false);
            i iVar2 = gVarM.f26226h;
            if (iVar2.f26234h != null) {
                iVar2.removeAllViews();
            }
            gVarM.f26224f = viewInflate;
            i iVar3 = gVarM.f26226h;
            if (iVar3 != null) {
                iVar3.f();
            }
        }
        if (!TextUtils.isEmpty(tabItem.getContentDescription())) {
            gVarM.f26222d = tabItem.getContentDescription();
            i iVar4 = gVarM.f26226h;
            if (iVar4 != null) {
                iVar4.f();
            }
        }
        ArrayList arrayList = this.f5256j;
        d(gVarM, arrayList.size(), arrayList.isEmpty());
    }

    public final void f(int i6) {
        boolean z2;
        if (i6 == -1) {
            return;
        }
        if (getWindowToken() != null) {
            WeakHashMap weakHashMap = y0.f25901a;
            if (n0.c(this)) {
                z6.f fVar = this.f5260l;
                int childCount = fVar.getChildCount();
                int i10 = 0;
                while (true) {
                    if (i10 >= childCount) {
                        z2 = false;
                        break;
                    } else {
                        if (fVar.getChildAt(i10).getWidth() <= 0) {
                            z2 = true;
                            break;
                        }
                        i10++;
                    }
                }
                if (!z2) {
                    int scrollX = getScrollX();
                    int iH = h(0.0f, i6);
                    if (scrollX != iH) {
                        k();
                        this.N.setIntValues(scrollX, iH);
                        this.N.start();
                    }
                    fVar.getClass();
                    return;
                }
            }
        }
        s(i6, 0.0f, true, true);
    }

    /* JADX WARN: Code duplicated, block: B:15:0x002a  */
    /* JADX WARN: Code duplicated, block: B:17:0x002e A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:18:0x0030 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:20:0x0033  */
    /* JADX WARN: Code duplicated, block: B:21:0x0037  */
    public final void g() {
        int i6;
        WeakHashMap weakHashMap = y0.f25901a;
        z6.f fVar = this.f5260l;
        l0.k(fVar, 0, 0, 0, 0);
        int i10 = this.D;
        if (i10 == 0) {
            i6 = this.A;
            if (i6 != 0) {
                Log.w("TabLayout", "MODE_SCROLLABLE + GRAVITY_FILL is not supported, GRAVITY_START will be used instead");
            } else if (i6 != 1) {
                fVar.setGravity(1);
            } else if (i6 == 2) {
            }
            fVar.setGravity(8388611);
        } else if (i10 == 1 || i10 == 2) {
            if (this.A == 2) {
                Log.w("TabLayout", "GRAVITY_START is not supported with the current tab mode, GRAVITY_CENTER will be used instead");
            }
            fVar.setGravity(1);
        } else if (i10 == 11 || i10 == 12) {
            i6 = this.A;
            if (i6 != 0) {
                Log.w("TabLayout", "MODE_SCROLLABLE + GRAVITY_FILL is not supported, GRAVITY_START will be used instead");
            } else if (i6 != 1) {
                fVar.setGravity(1);
            } else if (i6 == 2) {
            }
            fVar.setGravity(8388611);
        }
        y(true);
    }

    public int getSelectedTabPosition() {
        g gVar = this.f5258k;
        if (gVar != null) {
            return gVar.f26223e;
        }
        return -1;
    }

    public int getTabCount() {
        return this.f5256j.size();
    }

    public int getTabGravity() {
        return this.A;
    }

    public ColorStateList getTabIconTint() {
        return this.f5270q;
    }

    public int getTabIndicatorAnimationMode() {
        return this.H;
    }

    public int getTabIndicatorGravity() {
        return this.C;
    }

    public int getTabMaxWidth() {
        return this.f5277x;
    }

    public int getTabMode() {
        return this.D;
    }

    public ColorStateList getTabRippleColor() {
        return this.f5272r;
    }

    public Drawable getTabSelectedIndicator() {
        return this.f5273s;
    }

    public ColorStateList getTabTextColors() {
        return this.f5268p;
    }

    public final int h(float f10, int i6) {
        z6.f fVar;
        View childAt;
        int i10 = this.D;
        if ((i10 != 0 && i10 != 2 && i10 != 11 && i10 != 12) || (childAt = (fVar = this.f5260l).getChildAt(i6)) == null) {
            return 0;
        }
        int i11 = i6 + 1;
        View childAt2 = i11 < fVar.getChildCount() ? fVar.getChildAt(i11) : null;
        int width = childAt.getWidth();
        int width2 = childAt2 != null ? childAt2.getWidth() : 0;
        int left = ((width / 2) + childAt.getLeft()) - (getWidth() / 2);
        int i12 = (int) ((width + width2) * 0.5f * f10);
        WeakHashMap weakHashMap = y0.f25901a;
        return l0.d(this) == 0 ? left + i12 : left - i12;
    }

    public final void i() {
        int measuredWidth = getMeasuredWidth();
        if (measuredWidth <= ((int) ((getContext().getResources().getDisplayMetrics().densityDpi / 160.0f) * getResources().getInteger(R.integer.sesl_tablayout_over_screen_width_dp)))) {
            this.f5251g0 = false;
        } else {
            this.f5251g0 = true;
            this.f5253h0 = (int) (getResources().getFloat(R.dimen.sesl_tablayout_over_screen_max_width_rate) * measuredWidth);
        }
    }

    public final void k() {
        if (this.N == null) {
            ValueAnimator valueAnimator = new ValueAnimator();
            this.N = valueAnimator;
            valueAnimator.setInterpolator(e6.a.f9220b);
            this.N.setDuration(this.B);
            this.N.addUpdateListener(new v(4, this));
        }
    }

    public final g l(int i6) {
        if (i6 < 0 || i6 >= getTabCount()) {
            return null;
        }
        return (g) this.f5256j.get(i6);
    }

    public final g m() {
        g gVar = (g) f5244r0.a();
        if (gVar == null) {
            gVar = new g();
        }
        gVar.f26225g = this;
        f fVar = this.U;
        i iVar = fVar != null ? (i) fVar.a() : null;
        if (iVar == null) {
            iVar = new i(this, getContext());
        }
        View view = iVar.f26247u;
        if (view != null) {
            view.setAlpha(0.0f);
        }
        iVar.setTab(gVar);
        iVar.setFocusable(true);
        iVar.setMinimumWidth(getTabMinWidth());
        if (TextUtils.isEmpty(gVar.f26222d)) {
            iVar.setContentDescription(gVar.f26221c);
        } else {
            iVar.setContentDescription(gVar.f26222d);
        }
        gVar.f26226h = iVar;
        int i6 = gVar.f26227i;
        if (i6 != -1) {
            iVar.setId(i6);
        }
        return gVar;
    }

    public final void n() {
        int currentItem;
        o();
        a aVar = this.P;
        if (aVar != null) {
            int iB = aVar.b();
            for (int i6 = 0; i6 < iB; i6++) {
                g gVarM = m();
                this.P.getClass();
                gVarM.b(null);
                d(gVarM, this.f5256j.size(), false);
            }
            ViewPager viewPager = this.O;
            if (viewPager == null || iB <= 0 || (currentItem = viewPager.getCurrentItem()) == getSelectedTabPosition() || currentItem >= getTabCount()) {
                return;
            }
            q(l(currentItem), true);
        }
    }

    public final void o() {
        for (int childCount = this.f5260l.getChildCount() - 1; childCount >= 0; childCount--) {
            p(childCount);
        }
        Iterator it = this.f5256j.iterator();
        while (it.hasNext()) {
            g gVar = (g) it.next();
            it.remove();
            gVar.f26225g = null;
            gVar.f26226h = null;
            gVar.f26219a = null;
            gVar.f26220b = null;
            gVar.f26227i = -1;
            gVar.f26221c = null;
            gVar.f26222d = null;
            gVar.f26223e = -1;
            gVar.f26224f = null;
            gVar.f26228j = null;
            f5244r0.b(gVar);
        }
        this.f5258k = null;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        i iVar;
        super.onAttachedToWindow();
        for (int i6 = 0; i6 < getTabCount(); i6++) {
            g gVarL = l(i6);
            if (gVarL != null && (iVar = gVarL.f26226h) != null) {
                View view = iVar.f26247u;
                if (view != null) {
                    view.setAlpha(0.0f);
                }
                if (gVarL.f26226h.f26246t != null) {
                    if (getSelectedTabPosition() == i6) {
                        gVarL.f26226h.f26246t.b();
                    } else {
                        gVarL.f26226h.f26246t.a();
                    }
                }
            }
        }
        Drawable background = getBackground();
        if (background instanceof w6.h) {
            k9.a.q0(this, (w6.h) background);
        }
        if (this.O == null) {
            ViewParent parent = getParent();
            if (parent instanceof ViewPager) {
                u((ViewPager) parent, true);
            }
        }
    }

    @Override // android.view.View
    public final void onConfigurationChanged(Configuration configuration) {
        i iVar;
        View view;
        super.onConfigurationChanged(configuration);
        for (int i6 = 0; i6 < getTabCount(); i6++) {
            g gVarL = l(i6);
            if (gVarL != null && (iVar = gVarL.f26226h) != null && (view = iVar.f26247u) != null) {
                view.setAlpha(0.0f);
            }
        }
        w();
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        if (this.T) {
            setupWithViewPager(null);
            this.T = false;
        }
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        i iVar;
        Drawable drawable;
        int i6 = 0;
        while (true) {
            z6.f fVar = this.f5260l;
            if (i6 >= fVar.getChildCount()) {
                super.onDraw(canvas);
                return;
            }
            View childAt = fVar.getChildAt(i6);
            if ((childAt instanceof i) && (drawable = (iVar = (i) childAt).f26241o) != null) {
                drawable.setBounds(iVar.getLeft(), iVar.getTop(), iVar.getRight(), iVar.getBottom());
                iVar.f26241o.draw(canvas);
            }
            i6++;
        }
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        accessibilityNodeInfo.setCollectionInfo((AccessibilityNodeInfo.CollectionInfo) androidx.recyclerview.widget.y0.b(1, getTabCount(), 1).f3551e);
    }

    @Override // android.widget.HorizontalScrollView, android.view.ViewGroup
    public boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        return (getTabMode() == 0 || getTabMode() == 2) && super.onInterceptTouchEvent(motionEvent);
    }

    @Override // android.widget.HorizontalScrollView, android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        super.onLayout(z2, i6, i10, i11, i12);
        w();
        if (z2) {
            this.f5254i = Math.max(this.f5254i, i11 - i6);
        }
        int i13 = (this.D == 1 || !(canScrollHorizontally(1) || canScrollHorizontally(-1))) ? this.f5254i : this.f5249e;
        if (this.f5252h != i13) {
            Method methodC = k9.c.C(HorizontalScrollView.class, "hidden_setTouchSlop", Integer.TYPE);
            if (methodC != null) {
                k9.c.m0(this, methodC, Integer.valueOf(i13));
            }
            this.f5252h = i13;
        }
    }

    /* JADX WARN: Code duplicated, block: B:29:0x007d  */
    /* JADX WARN: Code duplicated, block: B:33:0x008a  */
    @Override // android.widget.HorizontalScrollView, android.widget.FrameLayout, android.view.View
    public final void onMeasure(int i6, int i10) {
        int iRound = Math.round(k9.a.v(getContext(), getDefaultHeight()));
        int mode = View.MeasureSpec.getMode(i10);
        boolean z2 = true;
        if (mode != Integer.MIN_VALUE) {
            if (mode == 0) {
                i10 = View.MeasureSpec.makeMeasureSpec(getPaddingBottom() + getPaddingTop() + iRound, 1073741824);
            }
        } else if (getChildCount() == 1 && View.MeasureSpec.getSize(i10) >= iRound) {
            getChildAt(0).setMinimumHeight(iRound);
        }
        int size = View.MeasureSpec.getSize(i6);
        if (View.MeasureSpec.getMode(i6) != 0) {
            int iV = this.f5279z;
            if (iV <= 0) {
                iV = (int) (size - k9.a.v(getContext(), 56));
            }
            this.f5277x = iV;
        }
        super.onMeasure(i6, i10);
        if (getChildCount() == 1) {
            View childAt = getChildAt(0);
            int i11 = this.D;
            if (i11 == 0) {
                if (childAt.getMeasuredWidth() >= getMeasuredWidth()) {
                    z2 = false;
                }
            } else if (i11 != 1) {
                if (i11 != 2) {
                    if (i11 != 11 && i11 != 12) {
                        z2 = false;
                    }
                } else if (childAt.getMeasuredWidth() >= getMeasuredWidth()) {
                    z2 = false;
                }
            } else if (childAt.getMeasuredWidth() == getMeasuredWidth()) {
                z2 = false;
            }
            if (z2) {
                childAt.measure(View.MeasureSpec.makeMeasureSpec(getMeasuredWidth(), 1073741824), ViewGroup.getChildMeasureSpec(i10, getPaddingBottom() + getPaddingTop(), childAt.getLayoutParams().height));
            }
            i();
            if (!this.f5251g0 || getChildAt(0).getMeasuredWidth() >= getMeasuredWidth()) {
                setPaddingRelative(0, 0, 0, 0);
            } else {
                setPaddingRelative((getMeasuredWidth() - getChildAt(0).getMeasuredWidth()) / 2, 0, 0, 0);
            }
        }
    }

    @Override // android.widget.HorizontalScrollView, android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getActionMasked() == 8) {
            if (!(getTabMode() == 0 || getTabMode() == 2)) {
                return false;
            }
        }
        return super.onTouchEvent(motionEvent);
    }

    @Override // android.view.View
    public final void onVisibilityChanged(View view, int i6) {
        i iVar;
        View view2;
        super.onVisibilityChanged(view, i6);
        for (int i10 = 0; i10 < getTabCount(); i10++) {
            g gVarL = l(i10);
            if (gVarL != null && (iVar = gVarL.f26226h) != null && (view2 = iVar.f26247u) != null) {
                view2.setAlpha(0.0f);
            }
        }
    }

    public final void p(int i6) {
        z6.f fVar = this.f5260l;
        i iVar = (i) fVar.getChildAt(i6);
        fVar.removeViewAt(i6);
        if (iVar != null) {
            iVar.setTab(null);
            iVar.setSelected(false);
            this.U.b(iVar);
        }
        requestLayout();
    }

    public final void q(g gVar, boolean z2) {
        ViewPager viewPager;
        if (gVar != null && !gVar.f26226h.isEnabled() && (viewPager = this.O) != null) {
            viewPager.setCurrentItem(getSelectedTabPosition());
            return;
        }
        g gVar2 = this.f5258k;
        ArrayList arrayList = this.L;
        if (gVar2 == gVar) {
            if (gVar2 != null) {
                for (int size = arrayList.size() - 1; size >= 0; size--) {
                    ((d) arrayList.get(size)).a();
                }
                f(gVar.f26223e);
                return;
            }
            return;
        }
        int i6 = gVar != null ? gVar.f26223e : -1;
        if (z2) {
            if ((gVar2 == null || gVar2.f26223e == -1) && i6 != -1) {
                s(i6, 0.0f, true, true);
            } else {
                f(i6);
            }
            if (i6 != -1) {
                t(i6);
            }
        }
        this.f5258k = gVar;
        if (gVar2 != null) {
            for (int size2 = arrayList.size() - 1; size2 >= 0; size2--) {
                ((d) arrayList.get(size2)).c();
            }
        }
        if (gVar != null) {
            for (int size3 = arrayList.size() - 1; size3 >= 0; size3--) {
                ((d) arrayList.get(size3)).b(gVar);
            }
        }
    }

    public final void r(a aVar, boolean z2) {
        v1 v1Var;
        a aVar2 = this.P;
        if (aVar2 != null && (v1Var = this.Q) != null) {
            aVar2.f23491a.unregisterObserver(v1Var);
        }
        this.P = aVar;
        if (z2 && aVar != null) {
            if (this.Q == null) {
                this.Q = new v1(3, this);
            }
            aVar.f23491a.registerObserver(this.Q);
        }
        n();
    }

    public final void s(int i6, float f10, boolean z2, boolean z3) {
        int iRound = Math.round(i6 + f10);
        if (iRound >= 0) {
            z6.f fVar = this.f5260l;
            if (iRound >= fVar.getChildCount()) {
                return;
            }
            if (z3) {
                View childAt = fVar.getChildAt(i6);
                View childAt2 = fVar.getChildAt(i6 + 1);
                boolean z9 = childAt != null && childAt.getWidth() > 0;
                TabLayout tabLayout = fVar.f26218e;
                if (z9) {
                    tabLayout.J.c(tabLayout, childAt, childAt2, f10, tabLayout.f5273s);
                } else {
                    Drawable drawable = tabLayout.f5273s;
                    drawable.setBounds(-1, drawable.getBounds().top, -1, tabLayout.f5273s.getBounds().bottom);
                }
                WeakHashMap weakHashMap = y0.f25901a;
                k0.k(fVar);
            }
            ValueAnimator valueAnimator = this.N;
            if (valueAnimator != null && valueAnimator.isRunning()) {
                this.N.cancel();
            }
            scrollTo(i6 < 0 ? 0 : h(f10, i6), 0);
            if (z2) {
                t(iRound);
            }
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

    public void setInlineLabel(boolean z2) {
        if (this.E == z2) {
            return;
        }
        this.E = z2;
        int i6 = 0;
        while (true) {
            z6.f fVar = this.f5260l;
            if (i6 >= fVar.getChildCount()) {
                g();
                return;
            }
            View childAt = fVar.getChildAt(i6);
            if (childAt instanceof i) {
                i iVar = (i) childAt;
                iVar.setOrientation(!iVar.f26249x.E ? 1 : 0);
                TextView textView = iVar.f26239m;
                if (textView == null && iVar.f26240n == null) {
                    iVar.h(iVar.f26235i, iVar.f26234h);
                } else {
                    iVar.h(iVar.f26240n, textView);
                }
            }
            i6++;
        }
    }

    public void setInlineLabelResource(int i6) {
        setInlineLabel(getResources().getBoolean(i6));
    }

    @Deprecated
    public void setOnTabSelectedListener(z6.e eVar) {
        setOnTabSelectedListener((d) eVar);
    }

    public void setScrollAnimatorListener(Animator.AnimatorListener animatorListener) {
        k();
        this.N.addListener(animatorListener);
    }

    public void setSelectedTabIndicator(Drawable drawable) {
        if (drawable == null) {
            drawable = new GradientDrawable();
        }
        Drawable drawableMutate = drawable.mutate();
        this.f5273s = drawableMutate;
        s0.b.h(drawableMutate, null);
        int intrinsicHeight = this.G;
        if (intrinsicHeight == -1) {
            intrinsicHeight = this.f5273s.getIntrinsicHeight();
        }
        this.f5260l.a(intrinsicHeight);
    }

    public void setSelectedTabIndicatorColor(int i6) {
        int i10;
        y(false);
        this.f5255i0 = i6;
        Iterator it = this.f5256j.iterator();
        while (it.hasNext()) {
            z6.b bVar = ((g) it.next()).f26226h.f26246t;
            if (bVar != null) {
                if (this.V != 2 || (i10 = this.f5261l0) == -1) {
                    bVar.setSelectedIndicatorColor(i6);
                } else {
                    bVar.setSelectedIndicatorColor(i10);
                }
                bVar.invalidate();
            }
        }
    }

    public void setSelectedTabIndicatorGravity(int i6) {
        if (this.C != i6) {
            this.C = i6;
            WeakHashMap weakHashMap = y0.f25901a;
            k0.k(this.f5260l);
        }
    }

    @Deprecated
    public void setSelectedTabIndicatorHeight(int i6) {
        this.G = i6;
        this.f5260l.a(i6);
    }

    public void setTabGravity(int i6) {
        if (this.A != i6) {
            this.A = i6;
            g();
        }
    }

    public void setTabIconTint(ColorStateList colorStateList) {
        if (this.f5270q != colorStateList) {
            this.f5270q = colorStateList;
            ArrayList arrayList = this.f5256j;
            int size = arrayList.size();
            for (int i6 = 0; i6 < size; i6++) {
                i iVar = ((g) arrayList.get(i6)).f26226h;
                if (iVar != null) {
                    iVar.f();
                }
            }
        }
    }

    public void setTabIconTintResource(int i6) {
        setTabIconTint(n0.g.c(getContext(), i6));
    }

    public void setTabIndicatorAnimationMode(int i6) {
        this.H = i6;
        if (i6 == 0) {
            this.J = new b1(12);
            return;
        }
        int i10 = 1;
        if (i6 == 1) {
            this.J = new z6.a(0);
        } else {
            if (i6 == 2) {
                this.J = new z6.a(i10);
                return;
            }
            throw new IllegalArgumentException(i6 + " is not a valid TabIndicatorAnimationMode");
        }
    }

    public void setTabIndicatorFullWidth(boolean z2) {
        this.F = z2;
        int i6 = z6.f.f26217h;
        z6.f fVar = this.f5260l;
        fVar.getClass();
        WeakHashMap weakHashMap = y0.f25901a;
        k0.k(fVar);
    }

    public void setTabMode(int i6) {
        if (i6 != this.D) {
            this.D = i6;
            g();
            w();
        }
    }

    public void setTabRippleColor(ColorStateList colorStateList) {
        if (this.f5272r == colorStateList) {
            return;
        }
        this.f5272r = colorStateList;
        int i6 = 0;
        while (true) {
            z6.f fVar = this.f5260l;
            if (i6 >= fVar.getChildCount()) {
                return;
            }
            View childAt = fVar.getChildAt(i6);
            if (childAt instanceof i) {
                Context context = getContext();
                int i10 = i.f26232y;
                ((i) childAt).g(context);
            }
            i6++;
        }
    }

    public void setTabRippleColorResource(int i6) {
        setTabRippleColor(n0.g.c(getContext(), i6));
    }

    public void setTabTextColors(ColorStateList colorStateList) {
        if (this.f5268p != colorStateList) {
            this.f5268p = colorStateList;
            ArrayList arrayList = this.f5256j;
            int size = arrayList.size();
            for (int i6 = 0; i6 < size; i6++) {
                i iVar = ((g) arrayList.get(i6)).f26226h;
                if (iVar != null) {
                    iVar.f();
                }
            }
        }
    }

    @Deprecated
    public void setTabsFromPagerAdapter(a aVar) {
        r(aVar, false);
    }

    public void setUnboundedRipple(boolean z2) {
        if (this.I == z2) {
            return;
        }
        this.I = z2;
        int i6 = 0;
        while (true) {
            z6.f fVar = this.f5260l;
            if (i6 >= fVar.getChildCount()) {
                return;
            }
            View childAt = fVar.getChildAt(i6);
            if (childAt instanceof i) {
                Context context = getContext();
                int i10 = i.f26232y;
                ((i) childAt).g(context);
            }
            i6++;
        }
    }

    public void setUnboundedRippleResource(int i6) {
        setUnboundedRipple(getResources().getBoolean(i6));
    }

    public void setupWithViewPager(ViewPager viewPager) {
        u(viewPager, false);
    }

    @Override // android.widget.HorizontalScrollView, android.widget.FrameLayout, android.view.ViewGroup
    public final boolean shouldDelayChildPressedState() {
        return getTabScrollRange() > 0;
    }

    public final void t(int i6) {
        TextView textView;
        TextView textView2;
        z6.f fVar = this.f5260l;
        int childCount = fVar.getChildCount();
        if (i6 < childCount) {
            int i10 = 0;
            while (true) {
                boolean z2 = true;
                if (i10 >= childCount) {
                    break;
                }
                View childAt = fVar.getChildAt(i10);
                childAt.setSelected(i10 == i6);
                if (i10 != i6) {
                    z2 = false;
                }
                childAt.setActivated(z2);
                i10++;
            }
            ArrayList arrayList = this.f5256j;
            ((g) arrayList.get(i6)).f26226h.setSelected(true);
            for (int i11 = 0; i11 < getTabCount(); i11++) {
                i iVar = ((g) arrayList.get(i11)).f26226h;
                ColorStateList colorStateList = this.f5269p0;
                if (i11 == i6) {
                    TextView textView3 = iVar.f26234h;
                    if (textView3 != null) {
                        v(textView3, getSelectedTabTextColor());
                        iVar.f26234h.setTypeface(this.W);
                        iVar.f26234h.setSelected(true);
                    }
                    if (this.V == 2 && (textView2 = iVar.w) != null) {
                        v(textView2, colorStateList != null ? colorStateList.getColorForState(new int[]{android.R.attr.state_selected, android.R.attr.state_enabled}, colorStateList.getDefaultColor()) : -1);
                        iVar.w.setSelected(true);
                    }
                    z6.b bVar = iVar.f26246t;
                    if (bVar != null && bVar.getAlpha() != 1.0f) {
                        iVar.f26246t.b();
                    }
                } else {
                    z6.b bVar2 = iVar.f26246t;
                    if (bVar2 != null) {
                        bVar2.a();
                    }
                    TextView textView4 = iVar.f26234h;
                    if (textView4 != null) {
                        textView4.setTypeface(this.f5245a0);
                        v(iVar.f26234h, this.f5268p.getDefaultColor());
                        iVar.f26234h.setSelected(false);
                    }
                    if (this.V == 2 && (textView = iVar.w) != null) {
                        v(textView, colorStateList.getDefaultColor());
                        iVar.w.setSelected(false);
                    }
                }
            }
        }
    }

    public final void u(ViewPager viewPager, boolean z2) {
        ArrayList arrayList;
        ArrayList arrayList2;
        ViewPager viewPager2 = this.O;
        if (viewPager2 != null) {
            h hVar = this.R;
            if (hVar != null && (arrayList2 = viewPager2.W) != null) {
                arrayList2.remove(hVar);
            }
            c cVar = this.S;
            if (cVar != null && (arrayList = this.O.f3572b0) != null) {
                arrayList.remove(cVar);
            }
        }
        j jVar = this.M;
        if (jVar != null) {
            this.L.remove(jVar);
            this.M = null;
        }
        int i6 = 0;
        if (viewPager != null) {
            this.O = viewPager;
            if (this.R == null) {
                this.R = new h(this);
            }
            h hVar2 = this.R;
            hVar2.f26231c = 0;
            hVar2.f26230b = 0;
            if (viewPager.W == null) {
                viewPager.W = new ArrayList();
            }
            viewPager.W.add(hVar2);
            j jVar2 = new j(i6, viewPager);
            this.M = jVar2;
            c(jVar2);
            a adapter = viewPager.getAdapter();
            if (adapter != null) {
                r(adapter, true);
            }
            if (this.S == null) {
                this.S = new c(this);
            }
            c cVar2 = this.S;
            cVar2.f26215a = true;
            if (viewPager.f3572b0 == null) {
                viewPager.f3572b0 = new ArrayList();
            }
            viewPager.f3572b0.add(cVar2);
            s(viewPager.getCurrentItem(), 0.0f, true, true);
        } else {
            this.O = null;
            r(null, false);
        }
        this.T = z2;
    }

    public final void w() {
        int dimensionPixelSize;
        TextView textView;
        byte b3;
        int right;
        ArrayList arrayList = this.f5256j;
        if (arrayList == null || arrayList.size() == 0) {
            return;
        }
        for (int i6 = 0; i6 < arrayList.size(); i6++) {
            g gVar = (g) arrayList.get(i6);
            i iVar = ((g) arrayList.get(i6)).f26226h;
            if (gVar != null && iVar != null) {
                View view = iVar.f26234h;
                ImageView imageView = iVar.f26235i;
                if (iVar.getWidth() <= 0) {
                    continue;
                } else {
                    TextView textView2 = iVar.f26248v;
                    if (textView2 == null || textView2.getVisibility() != 0) {
                        dimensionPixelSize = getContext().getResources().getDimensionPixelSize(R.dimen.sesl_tablayout_subtab_n_badge_xoffset);
                        textView = null;
                        b3 = -1;
                        right = 0;
                    } else {
                        textView = iVar.f26248v;
                        int marginStart = ((RelativeLayout.LayoutParams) textView.getLayoutParams()).getMarginStart();
                        dimensionPixelSize = getContext().getResources().getDimensionPixelSize(R.dimen.sesl_tablayout_subtab_n_badge_xoffset);
                        right = marginStart;
                        b3 = 1;
                    }
                    if (textView != null && textView.getVisibility() == 0) {
                        textView.measure(0, 0);
                        int measuredWidth = b3 == 1 ? textView.getMeasuredWidth() : getResources().getDimensionPixelSize(R.dimen.sesl_tab_badge_dot_size);
                        if (view == null || view.getWidth() <= 0) {
                            view = imageView;
                        }
                        if (view == null) {
                            return;
                        }
                        int width = iVar.getWidth();
                        if (right == 0 || right < view.getRight()) {
                            right = view.getRight() + dimensionPixelSize;
                        }
                        if (right > width) {
                            right = width - measuredWidth;
                        } else {
                            int i10 = right + measuredWidth;
                            if (i10 > width) {
                                right -= i10 - width;
                            } else if (right > view.getRight() + dimensionPixelSize) {
                                right = view.getRight() + dimensionPixelSize;
                            }
                        }
                        int iMax = Math.max(0, right);
                        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams) textView.getLayoutParams();
                        int i11 = layoutParams.width;
                        if (layoutParams.getMarginStart() != iMax || i11 != measuredWidth) {
                            layoutParams.setMarginStart(iMax);
                            layoutParams.width = measuredWidth;
                            textView.setLayoutParams(layoutParams);
                        }
                    }
                }
            }
        }
    }

    public final void x(LinearLayout.LayoutParams layoutParams) {
        int i6 = this.D;
        if (i6 == 1 && this.A == 0) {
            layoutParams.width = 0;
            layoutParams.weight = 1.0f;
        } else if (i6 == 11 || i6 == 12) {
            layoutParams.width = -2;
            layoutParams.weight = 0.0f;
        } else {
            layoutParams.width = -2;
            layoutParams.weight = 0.0f;
        }
    }

    public final void y(boolean z2) {
        int i6 = 0;
        while (true) {
            z6.f fVar = this.f5260l;
            if (i6 >= fVar.getChildCount()) {
                w();
                return;
            }
            View childAt = fVar.getChildAt(i6);
            childAt.setMinimumWidth(getTabMinWidth());
            x((LinearLayout.LayoutParams) childAt.getLayoutParams());
            if (z2) {
                childAt.requestLayout();
            }
            i6++;
        }
    }

    @Override // android.widget.HorizontalScrollView, android.view.ViewGroup
    public final void addView(View view, int i6) {
        e(view);
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup
    public final FrameLayout.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return generateDefaultLayoutParams();
    }

    @Deprecated
    public void setOnTabSelectedListener(d dVar) {
        d dVar2 = this.K;
        if (dVar2 != null) {
            this.L.remove(dVar2);
        }
        this.K = dVar;
        if (dVar != null) {
            c(dVar);
        }
    }

    @Override // android.widget.HorizontalScrollView, android.view.ViewGroup, android.view.ViewManager
    public final void addView(View view, ViewGroup.LayoutParams layoutParams) {
        e(view);
    }

    @Override // android.widget.HorizontalScrollView, android.view.ViewGroup
    public final void addView(View view, int i6, ViewGroup.LayoutParams layoutParams) {
        e(view);
    }

    public void setSelectedTabIndicator(int i6) {
        if (i6 != 0) {
            setSelectedTabIndicator(k9.c.E(getContext(), i6));
        } else {
            setSelectedTabIndicator((Drawable) null);
        }
    }
}
