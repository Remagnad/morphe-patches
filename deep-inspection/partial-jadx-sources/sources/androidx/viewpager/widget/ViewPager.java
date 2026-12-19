package androidx.viewpager.widget;

import android.R;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Parcelable;
import android.support.v4.media.n;
import android.util.AttributeSet;
import android.util.Log;
import android.view.FocusFinder;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.SoundEffectConstants;
import android.view.VelocityTracker;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.accessibility.AccessibilityEvent;
import android.view.animation.PathInterpolator;
import android.widget.EdgeEffect;
import android.widget.Scroller;
import androidx.appcompat.widget.b3;
import androidx.appcompat.widget.v1;
import androidx.customview.widget.f;
import androidx.picker.widget.SeslDatePicker;
import androidx.picker.widget.h0;
import androidx.picker.widget.j1;
import com.android.systemui.unfold.compat.ScreenSizeFoldProviderKt;
import com.google.android.material.tabs.TabLayout;
import com.samsung.android.sdk.cover.ScoverState;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Collections;
import java.util.WeakHashMap;
import k0.i;
import n0.g;
import s2.a0;
import u3.a;
import u3.c;
import u3.d;
import u3.e;
import y0.k0;
import y0.l0;
import y0.q0;
import y0.y0;
import zl.b;

/* JADX INFO: loaded from: classes.dex */
public class ViewPager extends ViewGroup {

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public static final int[] f3568j0 = {R.attr.layout_gravity};

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public static final i f3569k0 = new i(3);

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public static final f f3570l0 = new f(4);
    public int A;
    public boolean B;
    public boolean C;
    public int D;
    public int E;
    public int F;
    public boolean G;
    public float H;
    public float I;
    public float J;
    public float K;
    public int L;
    public VelocityTracker M;
    public int N;
    public int O;
    public int P;
    public int Q;
    public EdgeEffect R;
    public EdgeEffect S;
    public boolean T;
    public boolean U;
    public int V;
    public ArrayList W;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public e f3571a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public ArrayList f3572b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public final androidx.activity.e f3573c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public int f3574d0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f3575e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public boolean f3576e0;
    public boolean f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public final float f3577g0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ArrayList f3578h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public int f3579h0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final c f3580i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public boolean f3581i0;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Rect f3582j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public a f3583k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f3584l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f3585m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Parcelable f3586n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Scroller f3587o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f3588p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public v1 f3589q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f3590r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public Drawable f3591s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f3592t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f3593u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public float f3594v;
    public float w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f3595x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f3596y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f3597z;

    public ViewPager(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f3578h = new ArrayList();
        this.f3580i = new c();
        this.f3582j = new Rect();
        this.f3585m = -1;
        this.f3586n = null;
        this.f3594v = -3.4028235E38f;
        this.w = Float.MAX_VALUE;
        this.A = 1;
        this.G = true;
        this.L = -1;
        this.T = true;
        this.f3573c0 = new androidx.activity.e(17, this);
        this.f3574d0 = 0;
        this.f3576e0 = false;
        this.f0 = false;
        this.f3577g0 = 0.5f;
        this.f3579h0 = -1;
        this.f3581i0 = false;
        setWillNotDraw(false);
        setDescendantFocusability(262144);
        setFocusable(true);
        this.f3587o = new Scroller(context, f3570l0);
        ViewConfiguration viewConfiguration = ViewConfiguration.get(context);
        float f10 = context.getResources().getDisplayMetrics().density;
        this.F = viewConfiguration.getScaledPagingTouchSlop();
        viewConfiguration.getScaledTouchSlop();
        viewConfiguration.getScaledPagingTouchSlop();
        this.N = (int) (400.0f * f10);
        this.O = viewConfiguration.getScaledMaximumFlingVelocity();
        this.R = new EdgeEffect(context);
        this.S = new EdgeEffect(context);
        this.P = (int) (25.0f * f10);
        this.Q = (int) (2.0f * f10);
        this.D = (int) (f10 * 16.0f);
        y0.j(this, new a0(1, this));
        if (k0.c(this) == 0) {
            k0.s(this, 1);
        }
        q0.u(this, new n(this));
    }

    public static boolean c(int i6, int i10, int i11, View view, boolean z2) {
        int i12;
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            int scrollX = view.getScrollX();
            int scrollY = view.getScrollY();
            for (int childCount = viewGroup.getChildCount() - 1; childCount >= 0; childCount--) {
                View childAt = viewGroup.getChildAt(childCount);
                int i13 = i10 + scrollX;
                if (i13 >= childAt.getLeft() && i13 < childAt.getRight() && (i12 = i11 + scrollY) >= childAt.getTop() && i12 < childAt.getBottom() && c(i6, i13 - childAt.getLeft(), i12 - childAt.getTop(), childAt, true)) {
                    return true;
                }
            }
        }
        return z2 && view.canScrollHorizontally(-i6);
    }

    private int getClientWidth() {
        return (getMeasuredWidth() - getPaddingLeft()) - getPaddingRight();
    }

    private int getScrollStart() {
        return u() ? 16777216 - getScrollX() : getScrollX();
    }

    private void setScrollingCacheEnabled(boolean z2) {
        if (this.f3596y != z2) {
            this.f3596y = z2;
        }
    }

    public final c a(int i6, int i10) {
        int i11;
        c cVar = new c();
        cVar.f23494b = i6;
        a aVar = this.f3583k;
        aVar.getClass();
        h0 h0Var = (h0) aVar;
        SeslDatePicker seslDatePicker = h0Var.f2615d;
        j1 j1Var = new j1(seslDatePicker.f2431h);
        j1Var.setClickable(true);
        j1Var.f2629c0 = seslDatePicker;
        j1Var.f2635h0 = seslDatePicker;
        String strL = seslDatePicker.S;
        if (strL == null) {
            strL = b.L();
        }
        int i12 = 0;
        while (true) {
            i11 = j1Var.L;
            if (i12 >= i11) {
                break;
            }
            char cCharAt = strL.charAt(i12);
            int i13 = (i12 + 2) % i11;
            int[] iArr = j1Var.F;
            if (cCharAt == 'R') {
                iArr[i13] = j1Var.B;
            } else if (cCharAt == 'B') {
                iArr[i13] = j1Var.C;
            } else {
                iArr[i13] = j1Var.A;
            }
            i12++;
        }
        int minMonth = seslDatePicker.getMinMonth() + i6;
        int minYear = (minMonth / 12) + seslDatePicker.getMinYear();
        int i14 = minMonth % 12;
        Calendar calendar = seslDatePicker.f2449q;
        int i15 = (calendar.get(1) == minYear && calendar.get(2) == i14) ? calendar.get(5) : -1;
        Calendar calendar2 = seslDatePicker.f2451r;
        int i16 = calendar2.get(1);
        int i17 = calendar2.get(2);
        int i18 = calendar2.get(5);
        Calendar calendar3 = seslDatePicker.f2453s;
        j1Var.k(i15, i14, minYear, seslDatePicker.getFirstDayOfWeek(), 1, 31, seslDatePicker.f2457u, seslDatePicker.f2459v, i16, i17, i18, 0, calendar3.get(1), calendar3.get(2), calendar3.get(5), 0, seslDatePicker.Q);
        if (i6 == 0) {
            j1Var.f2637i0 = true;
        }
        if (i6 == seslDatePicker.P - 1) {
            j1Var.f2639j0 = true;
        }
        seslDatePicker.B = i11;
        seslDatePicker.C = j1Var.K;
        addView(j1Var, 0);
        h0Var.f2614c.put(i6, j1Var);
        cVar.f23493a = j1Var;
        this.f3583k.getClass();
        cVar.f23496d = 1.0f;
        ArrayList arrayList = this.f3578h;
        if (i10 < 0 || i10 >= arrayList.size()) {
            arrayList.add(cVar);
        } else {
            arrayList.add(i10, cVar);
        }
        return cVar;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void addFocusables(ArrayList arrayList, int i6, int i10) {
        c cVarH;
        if (arrayList == null) {
            return;
        }
        int size = arrayList.size();
        int descendantFocusability = getDescendantFocusability();
        if (descendantFocusability != 393216) {
            for (int i11 = 0; i11 < getChildCount(); i11++) {
                View childAt = getChildAt(i11);
                if (childAt.getVisibility() == 0 && (cVarH = h(childAt)) != null && cVarH.f23494b == this.f3584l) {
                    childAt.addFocusables(arrayList, i6, i10);
                }
            }
        }
        if ((descendantFocusability != 262144 || size == arrayList.size()) && isFocusable()) {
            if ((i10 & 1) == 1 && isInTouchMode() && !isFocusableInTouchMode()) {
                return;
            }
            arrayList.add(this);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void addTouchables(ArrayList arrayList) {
        c cVarH;
        for (int i6 = 0; i6 < getChildCount(); i6++) {
            View childAt = getChildAt(i6);
            if (childAt.getVisibility() == 0 && (cVarH = h(childAt)) != null && cVarH.f23494b == this.f3584l) {
                childAt.addTouchables(arrayList);
            }
        }
    }

    @Override // android.view.ViewGroup
    public final void addView(View view, int i6, ViewGroup.LayoutParams layoutParams) {
        if (!checkLayoutParams(layoutParams)) {
            layoutParams = generateLayoutParams(layoutParams);
        }
        d dVar = (d) layoutParams;
        if (dVar != null) {
            boolean z2 = dVar.f23498a | (view.getClass().getAnnotation(u3.b.class) != null);
            dVar.f23498a = z2;
            if (!this.f3595x) {
                super.addView(view, i6, layoutParams);
            } else {
                if (z2) {
                    throw new IllegalStateException("Cannot add pager decor view during layout");
                }
                dVar.f23501d = true;
                addViewInLayout(view, i6, layoutParams);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:49:0x00cf  */
    public final boolean b(int i6) {
        boolean zRequestFocus;
        boolean z2;
        View viewFindFocus = findFocus();
        boolean z3 = true;
        boolean zM = false;
        if (viewFindFocus == this) {
            viewFindFocus = null;
        } else if (viewFindFocus != null) {
            ViewParent parent = viewFindFocus.getParent();
            while (true) {
                if (!(parent instanceof ViewGroup)) {
                    z2 = false;
                    break;
                }
                if (parent == this) {
                    z2 = true;
                    break;
                }
                parent = parent.getParent();
            }
            if (!z2) {
                StringBuilder sb2 = new StringBuilder();
                sb2.append(viewFindFocus.getClass().getSimpleName());
                for (ViewParent parent2 = viewFindFocus.getParent(); parent2 instanceof ViewGroup; parent2 = parent2.getParent()) {
                    sb2.append(" => ");
                    sb2.append(parent2.getClass().getSimpleName());
                }
                Log.e("ViewPager", "arrowScroll tried to find focus based on non-child current focused view " + sb2.toString());
                viewFindFocus = null;
            }
        }
        View viewFindNextFocus = FocusFinder.getInstance().findNextFocus(this, viewFindFocus, i6);
        if (viewFindNextFocus != null && viewFindNextFocus != viewFindFocus) {
            Rect rect = this.f3582j;
            if (i6 == 17) {
                int i10 = g(rect, viewFindNextFocus).left;
                int i11 = g(rect, viewFindFocus).left;
                if (viewFindFocus == null || i10 < i11) {
                    zRequestFocus = viewFindNextFocus.requestFocus();
                } else {
                    int i12 = this.f3584l;
                    if (i12 > 0) {
                        v(i12 + this.f3579h0, true);
                    } else {
                        z3 = false;
                    }
                    zM = z3;
                }
            } else if (i6 == 66) {
                zRequestFocus = (viewFindFocus == null || g(rect, viewFindNextFocus).left > g(rect, viewFindFocus).left) ? viewFindNextFocus.requestFocus() : m();
            }
            zM = zRequestFocus;
        } else if (i6 == 17 || i6 == 1) {
            int i13 = this.f3584l;
            if (i13 > 0) {
                v(i13 + this.f3579h0, true);
            } else {
                z3 = false;
            }
            zM = z3;
        } else if (i6 == 66 || i6 == 2) {
            zM = m();
        }
        if (zM) {
            playSoundEffect(SoundEffectConstants.getContantForFocusDirection(i6));
        }
        return zM;
    }

    @Override // android.view.View
    public final boolean canScrollHorizontally(int i6) {
        if (this.f3583k == null) {
            return false;
        }
        int clientWidth = getClientWidth();
        int scrollX = getScrollX();
        if (i6 < 0) {
            return scrollX > ((int) (((float) clientWidth) * this.f3594v));
        }
        return i6 > 0 && scrollX < ((int) (((float) clientWidth) * this.w));
    }

    @Override // android.view.ViewGroup
    public final boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return (layoutParams instanceof d) && super.checkLayoutParams(layoutParams);
    }

    @Override // android.view.View
    public final void computeScroll() {
        this.f3588p = true;
        if (this.f3587o.isFinished() || !this.f3587o.computeScrollOffset()) {
            d(true);
            return;
        }
        int scrollX = getScrollX();
        int scrollY = getScrollY();
        int currX = this.f3587o.getCurrX();
        int currY = this.f3587o.getCurrY();
        if (scrollX != currX || scrollY != currY) {
            scrollTo(currX, currY);
            if (!n(currX)) {
                this.f3587o.abortAnimation();
                scrollTo(0, currY);
            }
        }
        WeakHashMap weakHashMap = y0.f25901a;
        k0.k(this);
    }

    public final void d(boolean z2) {
        boolean z3 = this.f3574d0 == 2;
        if (z3) {
            setScrollingCacheEnabled(false);
            if (!this.f3587o.isFinished()) {
                this.f3587o.abortAnimation();
                int scrollX = getScrollX();
                int scrollY = getScrollY();
                int currX = this.f3587o.getCurrX();
                int currY = this.f3587o.getCurrY();
                if (scrollX != currX || scrollY != currY) {
                    scrollTo(currX, currY);
                    if (currX != scrollX) {
                        n(currX);
                    }
                }
            }
        }
        this.f3597z = false;
        int i6 = 0;
        while (true) {
            ArrayList arrayList = this.f3578h;
            if (i6 >= arrayList.size()) {
                break;
            }
            c cVar = (c) arrayList.get(i6);
            if (cVar.f23495c) {
                cVar.f23495c = false;
                z3 = true;
            }
            i6++;
        }
        if (z3) {
            androidx.activity.e eVar = this.f3573c0;
            if (!z2) {
                eVar.run();
            } else {
                WeakHashMap weakHashMap = y0.f25901a;
                k0.m(this, eVar);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:29:0x0061  */
    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        boolean zB;
        if (super.dispatchKeyEvent(keyEvent)) {
            return true;
        }
        if (keyEvent.getAction() != 0) {
            zB = false;
        } else {
            int keyCode = keyEvent.getKeyCode();
            if (keyCode != 21) {
                if (keyCode == 22) {
                    zB = keyEvent.hasModifiers(2) ? m() : b(66);
                } else if (keyCode != 61) {
                    zB = false;
                } else if (keyEvent.hasNoModifiers()) {
                    zB = b(2);
                } else if (keyEvent.hasModifiers(1)) {
                    zB = b(1);
                } else {
                    zB = false;
                }
            } else if (keyEvent.hasModifiers(2)) {
                int i6 = this.f3584l;
                if (i6 > 0) {
                    v(i6 + this.f3579h0, true);
                    zB = true;
                } else {
                    zB = false;
                }
            } else {
                zB = b(17);
            }
        }
        return zB;
    }

    @Override // android.view.View
    public final boolean dispatchPopulateAccessibilityEvent(AccessibilityEvent accessibilityEvent) {
        c cVarH;
        if (accessibilityEvent.getEventType() == 4096) {
            return super.dispatchPopulateAccessibilityEvent(accessibilityEvent);
        }
        int childCount = getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = getChildAt(i6);
            if (childAt.getVisibility() == 0 && (cVarH = h(childAt)) != null && cVarH.f23494b == this.f3584l && childAt.dispatchPopulateAccessibilityEvent(accessibilityEvent)) {
                return true;
            }
        }
        return false;
    }

    @Override // android.view.View
    public final void draw(Canvas canvas) {
        a aVar;
        super.draw(canvas);
        int overScrollMode = getOverScrollMode();
        boolean zDraw = false;
        if (overScrollMode == 0 || (overScrollMode == 1 && (aVar = this.f3583k) != null && aVar.b() > 1)) {
            if (!this.R.isFinished()) {
                int iSave = canvas.save();
                int height = (getHeight() - getPaddingTop()) - getPaddingBottom();
                int width = getWidth();
                canvas.rotate(270.0f);
                if (u()) {
                    canvas.translate(getPaddingTop() + (-height), ((-(this.w + 1.0f)) * width) + 1.6777216E7f);
                } else {
                    canvas.translate(getPaddingTop() + (-height), this.f3594v * width);
                }
                this.R.setSize(height, width);
                zDraw = false | this.R.draw(canvas);
                canvas.restoreToCount(iSave);
            }
            if (!this.S.isFinished()) {
                int iSave2 = canvas.save();
                int width2 = getWidth();
                int height2 = (getHeight() - getPaddingTop()) - getPaddingBottom();
                canvas.rotate(90.0f);
                if (u()) {
                    canvas.translate(-getPaddingTop(), (this.f3594v * width2) - 1.6777216E7f);
                } else {
                    canvas.translate(-getPaddingTop(), (-(this.w + 1.0f)) * width2);
                }
                this.S.setSize(height2, width2);
                zDraw |= this.S.draw(canvas);
                canvas.restoreToCount(iSave2);
            }
        } else {
            this.R.finish();
            this.S.finish();
        }
        if (zDraw) {
            WeakHashMap weakHashMap = y0.f25901a;
            k0.k(this);
        }
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        Drawable drawable = this.f3591s;
        if (drawable == null || !drawable.isStateful()) {
            return;
        }
        drawable.setState(getDrawableState());
    }

    public final void e() {
        int iB = this.f3583k.b();
        this.f3575e = iB;
        ArrayList arrayList = this.f3578h;
        boolean z2 = arrayList.size() < (this.A * 2) + 1 && arrayList.size() < iB;
        int iMax = this.f3584l;
        boolean z3 = false;
        while (arrayList.size() > 0) {
            c cVar = (c) arrayList.get(0);
            a aVar = this.f3583k;
            j1 j1Var = cVar.f23493a;
            aVar.getClass();
            arrayList.remove(0);
            if (!z3) {
                a aVar2 = this.f3583k;
                aVar2.getClass();
                PathInterpolator pathInterpolator = SeslDatePicker.f2423x0;
                ((h0) aVar2).f2615d.getClass();
                z3 = true;
            }
            this.f3583k.a(this, cVar.f23494b, cVar.f23493a);
            int i6 = this.f3584l;
            if (i6 == cVar.f23494b) {
                iMax = Math.max(0, Math.min(i6, iB - 1));
            }
            z2 = true;
        }
        if (z3) {
            a aVar3 = this.f3583k;
            aVar3.getClass();
            PathInterpolator pathInterpolator2 = SeslDatePicker.f2423x0;
            ((h0) aVar3).f2615d.getClass();
        }
        Collections.sort(arrayList, f3569k0);
        if (z2) {
            int childCount = getChildCount();
            for (int i10 = 0; i10 < childCount; i10++) {
                d dVar = (d) getChildAt(i10).getLayoutParams();
                if (!dVar.f23498a) {
                    dVar.f23500c = 0.0f;
                }
            }
            w(iMax, 0, false, true);
            requestLayout();
        }
    }

    public final void f(int i6) {
        e eVar;
        e eVar2 = this.f3571a0;
        if (eVar2 != null) {
            eVar2.b(i6);
        }
        ArrayList arrayList = this.W;
        if (arrayList != null) {
            int size = arrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                try {
                    eVar = (e) this.W.get(i10);
                } catch (IndexOutOfBoundsException unused) {
                    StringBuilder sbF = b3.f("IndexOutOfBoundsException: Index: ", i10, ", Size: ");
                    sbF.append(this.W.size());
                    Log.e("ViewPager", sbF.toString());
                    eVar = null;
                }
                if (eVar != null) {
                    eVar.b(i6);
                }
            }
        }
    }

    public final Rect g(Rect rect, View view) {
        if (rect == null) {
            rect = new Rect();
        }
        if (view == null) {
            rect.set(0, 0, 0, 0);
            return rect;
        }
        rect.left = view.getLeft();
        rect.right = view.getRight();
        rect.top = view.getTop();
        rect.bottom = view.getBottom();
        ViewParent parent = view.getParent();
        while ((parent instanceof ViewGroup) && parent != this) {
            ViewGroup viewGroup = (ViewGroup) parent;
            rect.left = viewGroup.getLeft() + rect.left;
            rect.right = viewGroup.getRight() + rect.right;
            rect.top = viewGroup.getTop() + rect.top;
            rect.bottom = viewGroup.getBottom() + rect.bottom;
            parent = viewGroup.getParent();
        }
        return rect;
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return new d();
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return generateDefaultLayoutParams();
    }

    public a getAdapter() {
        return this.f3583k;
    }

    @Override // android.view.ViewGroup
    public final int getChildDrawingOrder(int i6, int i10) {
        throw null;
    }

    public int getCurrentItem() {
        return this.f3584l;
    }

    public int getOffscreenPageLimit() {
        return this.A;
    }

    public int getPageMargin() {
        return this.f3590r;
    }

    public final c h(View view) {
        int i6 = 0;
        while (true) {
            ArrayList arrayList = this.f3578h;
            if (i6 >= arrayList.size()) {
                return null;
            }
            c cVar = (c) arrayList.get(i6);
            a aVar = this.f3583k;
            j1 j1Var = cVar.f23493a;
            ((h0) aVar).getClass();
            if (view != null && view.equals(j1Var)) {
                return cVar;
            }
            i6++;
        }
    }

    public final c i() {
        c cVar;
        int i6;
        int scrollStart = getScrollStart();
        int clientWidth = getClientWidth();
        float f10 = 0.0f;
        float f11 = clientWidth > 0 ? scrollStart / clientWidth : 0.0f;
        float f12 = clientWidth > 0 ? this.f3590r / clientWidth : 0.0f;
        int i10 = 0;
        boolean z2 = true;
        c cVar2 = null;
        int i11 = -1;
        float f13 = 0.0f;
        while (true) {
            ArrayList arrayList = this.f3578h;
            if (i10 >= arrayList.size()) {
                return cVar2;
            }
            c cVar3 = (c) arrayList.get(i10);
            if (z2 || cVar3.f23494b == (i6 = i11 + 1)) {
                cVar = cVar3;
            } else {
                float f14 = f10 + f13 + f12;
                c cVar4 = this.f3580i;
                cVar4.f23497e = f14;
                cVar4.f23494b = i6;
                this.f3583k.getClass();
                cVar4.f23496d = 1.0f;
                i10--;
                cVar = cVar4;
            }
            f10 = cVar.f23497e;
            float f15 = cVar.f23496d + f10 + f12;
            if (!z2 && f11 < f10) {
                return cVar2;
            }
            if (f11 < f15 || i10 == arrayList.size() - 1) {
                return cVar;
            }
            int i12 = cVar.f23494b;
            float f16 = cVar.f23496d;
            i10++;
            z2 = false;
            c cVar5 = cVar;
            i11 = i12;
            f13 = f16;
            cVar2 = cVar5;
        }
    }

    public final c j(int i6) {
        int i10 = 0;
        while (true) {
            ArrayList arrayList = this.f3578h;
            if (i10 >= arrayList.size()) {
                return null;
            }
            c cVar = (c) arrayList.get(i10);
            if (cVar.f23494b == i6) {
                return cVar;
            }
            i10++;
        }
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0064  */
    public final void k(int i6, float f10, int i10) {
        e eVar;
        int iMax;
        int width;
        int left;
        if (this.V > 0) {
            int scrollX = getScrollX();
            int paddingLeft = getPaddingLeft();
            int paddingRight = getPaddingRight();
            int width2 = getWidth();
            int childCount = getChildCount();
            for (int i11 = 0; i11 < childCount; i11++) {
                View childAt = getChildAt(i11);
                d dVar = (d) childAt.getLayoutParams();
                if (dVar.f23498a) {
                    int i12 = dVar.f23499b & 7;
                    if (i12 != 1) {
                        if (i12 == 3) {
                            width = childAt.getWidth() + paddingLeft;
                        } else if (i12 != 5) {
                            width = paddingLeft;
                        } else {
                            iMax = (width2 - paddingRight) - childAt.getMeasuredWidth();
                            paddingRight += childAt.getMeasuredWidth();
                        }
                        left = (paddingLeft + scrollX) - childAt.getLeft();
                        if (left != 0) {
                            childAt.offsetLeftAndRight(left);
                        }
                        paddingLeft = width;
                    } else {
                        iMax = Math.max((width2 - childAt.getMeasuredWidth()) / 2, paddingLeft);
                    }
                    int i13 = iMax;
                    width = paddingLeft;
                    paddingLeft = i13;
                    left = (paddingLeft + scrollX) - childAt.getLeft();
                    if (left != 0) {
                        childAt.offsetLeftAndRight(left);
                    }
                    paddingLeft = width;
                }
            }
        }
        e eVar2 = this.f3571a0;
        if (eVar2 != null) {
            eVar2.c(i6, f10);
        }
        ArrayList arrayList = this.W;
        if (arrayList != null) {
            int size = arrayList.size();
            for (int i14 = 0; i14 < size; i14++) {
                try {
                    eVar = (e) this.W.get(i14);
                } catch (IndexOutOfBoundsException unused) {
                    StringBuilder sbF = b3.f("IndexOutOfBoundsException: Index: ", i14, ", Size: ");
                    sbF.append(this.W.size());
                    Log.e("ViewPager", sbF.toString());
                    eVar = null;
                }
                if (eVar != null) {
                    eVar.c(i6, f10);
                }
            }
        }
        this.U = true;
    }

    public final void l(MotionEvent motionEvent) {
        int actionIndex = motionEvent.getActionIndex();
        if (motionEvent.getPointerId(actionIndex) == this.L) {
            int i6 = actionIndex == 0 ? 1 : 0;
            this.H = motionEvent.getX(i6);
            this.L = motionEvent.getPointerId(i6);
            VelocityTracker velocityTracker = this.M;
            if (velocityTracker != null) {
                velocityTracker.clear();
            }
        }
    }

    public final boolean m() {
        a aVar = this.f3583k;
        if (aVar == null || this.f3584l >= aVar.b() - 1) {
            return false;
        }
        v(this.f3584l - this.f3579h0, true);
        return true;
    }

    public final boolean n(int i6) {
        if (this.f3578h.size() == 0) {
            if (this.T) {
                return false;
            }
            this.U = false;
            k(0, 0.0f, 0);
            if (this.U) {
                return false;
            }
            throw new IllegalStateException("onPageScrolled did not call superclass implementation");
        }
        if (u()) {
            i6 = 16777216 - i6;
        }
        c cVarI = i();
        int clientWidth = getClientWidth();
        int i10 = this.f3590r;
        int i11 = clientWidth + i10;
        float f10 = clientWidth;
        int i12 = cVarI.f23494b;
        float f11 = ((i6 / f10) - cVarI.f23497e) / (cVarI.f23496d + (i10 / f10));
        this.U = false;
        k(i12, f11, (int) (i11 * f11));
        if (this.U) {
            return true;
        }
        throw new IllegalStateException("onPageScrolled did not call superclass implementation");
    }

    /* JADX WARN: Code duplicated, block: B:39:0x00bf  */
    /* JADX WARN: Code duplicated, block: B:41:0x00c2  */
    /* JADX WARN: Code duplicated, block: B:43:0x00c8  */
    /* JADX WARN: Code duplicated, block: B:44:0x00ce  */
    /* JADX WARN: Code duplicated, block: B:45:0x00d2  */
    /* JADX WARN: Code duplicated, block: B:49:0x00da A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:50:0x00dc  */
    /* JADX WARN: Code duplicated, block: B:51:0x00eb  */
    /* JADX WARN: Code duplicated, block: B:53:0x00ef  */
    /* JADX WARN: Code duplicated, block: B:55:0x00f3 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:56:0x00f5  */
    /* JADX WARN: Code duplicated, block: B:57:0x0102  */
    /* JADX WARN: Code duplicated, block: B:61:0x010b  */
    public final boolean o(float f10, float f11) {
        EdgeEffect edgeEffect;
        EdgeEffect edgeEffect2;
        float fR;
        float f12;
        float f13;
        float f14;
        boolean z2;
        float f15;
        float f16;
        float f17;
        if (u()) {
            this.f0 = false;
        }
        if (u()) {
            edgeEffect = this.S;
            edgeEffect2 = this.R;
        } else {
            edgeEffect = this.R;
            edgeEffect2 = this.S;
        }
        float f18 = this.H - f10;
        this.H = f10;
        float height = f11 / getHeight();
        float width = f18 / getWidth();
        if (zn.a.t(this.R) != 0.0f) {
            fR = -zn.a.R(this.R, -width, 1.0f - height);
        } else {
            fR = zn.a.t(this.S) != 0.0f ? zn.a.R(this.S, width, height) : 0.0f;
        }
        float width2 = fR * getWidth();
        float f19 = f18 - width2;
        boolean z3 = true;
        boolean z9 = width2 != 0.0f;
        if (Math.abs(f19) < 1.0E-4f) {
            return z9;
        }
        float scrollX = getScrollX() + f19;
        if (u()) {
            scrollX = 1.6777216E7f - scrollX;
        }
        int clientWidth = getClientWidth();
        ArrayList arrayList = this.f3578h;
        c cVar = (c) arrayList.get(0);
        c cVar2 = (c) arrayList.get(arrayList.size() - 1);
        boolean z10 = cVar.f23494b == 0;
        if (z10) {
            if (u()) {
                float f20 = clientWidth;
                f14 = (this.f3594v * f20) + f20;
            } else {
                f12 = clientWidth;
                f13 = this.f3594v;
            }
            z2 = cVar2.f23494b == this.f3583k.b() - 1;
            if (z2) {
                if (u()) {
                    float f21 = clientWidth;
                    f17 = (this.w * f21) + f21;
                } else {
                    f15 = clientWidth;
                    f16 = this.w;
                }
                if (scrollX < f14) {
                    if (z10) {
                        zn.a.R(edgeEffect, (f14 - scrollX) / clientWidth, 1.0f - (f11 / getHeight()));
                    } else {
                        z3 = z9;
                    }
                    z9 = z3;
                    scrollX = f14;
                } else if (scrollX > f17) {
                    if (z2) {
                        zn.a.R(edgeEffect2, (scrollX - f17) / clientWidth, f11 / getHeight());
                    } else {
                        z3 = z9;
                    }
                    z9 = z3;
                    scrollX = f17;
                }
                if (u()) {
                    scrollX = 1.6777216E7f - scrollX;
                }
                int i6 = (int) scrollX;
                this.H = (scrollX - i6) + this.H;
                scrollTo(i6, getScrollY());
                n(i6);
                return z9;
            }
            f15 = cVar2.f23497e;
            f16 = clientWidth;
            f17 = f16 * f15;
            if (scrollX < f14) {
                if (z10) {
                    zn.a.R(edgeEffect, (f14 - scrollX) / clientWidth, 1.0f - (f11 / getHeight()));
                } else {
                    z3 = z9;
                }
                z9 = z3;
                scrollX = f14;
            } else if (scrollX > f17) {
                if (z2) {
                    zn.a.R(edgeEffect2, (scrollX - f17) / clientWidth, f11 / getHeight());
                } else {
                    z3 = z9;
                }
                z9 = z3;
                scrollX = f17;
            }
            if (u()) {
                scrollX = 1.6777216E7f - scrollX;
            }
            int i10 = (int) scrollX;
            this.H = (scrollX - i10) + this.H;
            scrollTo(i10, getScrollY());
            n(i10);
            return z9;
        }
        f12 = cVar.f23497e;
        f13 = clientWidth;
        f14 = f13 * f12;
        if (cVar2.f23494b == this.f3583k.b() - 1) {
        }
        if (z2) {
            if (u()) {
                float f22 = clientWidth;
                f17 = (this.w * f22) + f22;
            } else {
                f15 = clientWidth;
                f16 = this.w;
            }
            if (scrollX < f14) {
                if (z10) {
                    zn.a.R(edgeEffect, (f14 - scrollX) / clientWidth, 1.0f - (f11 / getHeight()));
                } else {
                    z3 = z9;
                }
                z9 = z3;
                scrollX = f14;
            } else if (scrollX > f17) {
                if (z2) {
                    zn.a.R(edgeEffect2, (scrollX - f17) / clientWidth, f11 / getHeight());
                } else {
                    z3 = z9;
                }
                z9 = z3;
                scrollX = f17;
            }
            if (u()) {
                scrollX = 1.6777216E7f - scrollX;
            }
            int i11 = (int) scrollX;
            this.H = (scrollX - i11) + this.H;
            scrollTo(i11, getScrollY());
            n(i11);
            return z9;
        }
        f15 = cVar2.f23497e;
        f16 = clientWidth;
        f17 = f16 * f15;
        if (scrollX < f14) {
            if (z10) {
                zn.a.R(edgeEffect, (f14 - scrollX) / clientWidth, 1.0f - (f11 / getHeight()));
            } else {
                z3 = z9;
            }
            z9 = z3;
            scrollX = f14;
        } else if (scrollX > f17) {
            if (z2) {
                zn.a.R(edgeEffect2, (scrollX - f17) / clientWidth, f11 / getHeight());
            } else {
                z3 = z9;
            }
            z9 = z3;
            scrollX = f17;
        }
        if (u()) {
            scrollX = 1.6777216E7f - scrollX;
        }
        int i12 = (int) scrollX;
        this.H = (scrollX - i12) + this.H;
        scrollTo(i12, getScrollY());
        n(i12);
        return z9;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        this.T = true;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        removeCallbacks(this.f3573c0);
        Scroller scroller = this.f3587o;
        if (scroller != null && !scroller.isFinished()) {
            this.f3587o.abortAnimation();
        }
        super.onDetachedFromWindow();
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        int i6;
        float f10;
        super.onDraw(canvas);
        if (this.f3590r <= 0 || this.f3591s == null) {
            return;
        }
        ArrayList arrayList = this.f3578h;
        if (arrayList.size() <= 0 || this.f3583k == null) {
            return;
        }
        int scrollX = getScrollX();
        int width = getWidth();
        float f11 = width;
        float f12 = this.f3590r / f11;
        int i10 = 0;
        c cVar = (c) arrayList.get(0);
        float f13 = cVar.f23497e;
        int size = arrayList.size();
        int i11 = cVar.f23494b;
        int i12 = ((c) arrayList.get(size - 1)).f23494b;
        while (i11 < i12) {
            while (true) {
                i6 = cVar.f23494b;
                if (i11 <= i6 || i10 >= size) {
                    break;
                }
                i10++;
                cVar = (c) arrayList.get(i10);
            }
            if (i11 == i6) {
                f10 = u() ? 1.6777216E7f - cVar.f23497e : (cVar.f23497e + cVar.f23496d) * f11;
                f13 = cVar.f23497e + cVar.f23496d + f12;
            } else {
                this.f3583k.getClass();
                f10 = u() ? 1.6777216E7f - f13 : (f13 + 1.0f) * f11;
                f13 = 1.0f + f12 + f13;
            }
            if (this.f3590r + f10 > scrollX) {
                this.f3591s.setBounds(Math.round(f10), this.f3592t, Math.round(this.f3590r + f10), this.f3593u);
                this.f3591s.draw(canvas);
            }
            if (f10 > scrollX + width) {
                return;
            }
            i11++;
            arrayList = arrayList;
            f12 = f12;
        }
    }

    @Override // android.view.View
    public final boolean onGenericMotionEvent(MotionEvent motionEvent) {
        if (this.f3576e0 && (motionEvent.getSource() & 2) != 0 && motionEvent.getAction() == 8) {
            float axisValue = motionEvent.getAxisValue(9);
            if (axisValue > 0.0f) {
                v(this.f3584l - 1, true);
                return true;
            }
            if (axisValue < 0.0f) {
                v(this.f3584l + 1, true);
                return true;
            }
        }
        return super.onGenericMotionEvent(motionEvent);
    }

    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        int iFindPointerIndex;
        int action = motionEvent.getAction() & ScoverState.TYPE_NFC_SMART_COVER;
        if (action == 3 || action == 1) {
            s();
            return false;
        }
        if (action != 0) {
            if (this.B) {
                return true;
            }
            if (this.C) {
                return false;
            }
        }
        if (action == 0) {
            float x2 = motionEvent.getX();
            this.J = x2;
            this.H = x2;
            float y2 = motionEvent.getY();
            this.K = y2;
            this.I = y2;
            this.L = motionEvent.getPointerId(0);
            this.C = false;
            this.f3588p = true;
            this.f3587o.computeScrollOffset();
            if (this.f3574d0 == 2 && Math.abs(this.f3587o.getFinalX() - this.f3587o.getCurrX()) > this.Q) {
                this.f3587o.abortAnimation();
                this.f3597z = false;
                p();
                this.B = true;
                ViewParent parent = getParent();
                if (parent != null) {
                    parent.requestDisallowInterceptTouchEvent(true);
                }
                setScrollState(1);
            } else if (zn.a.t(this.R) == 0.0f && zn.a.t(this.S) == 0.0f) {
                d(false);
                this.B = false;
            } else {
                this.B = true;
                setScrollState(1);
                if (zn.a.t(this.R) != 0.0f) {
                    zn.a.R(this.R, 0.0f, 1.0f - (this.I / getHeight()));
                }
                if (zn.a.t(this.S) != 0.0f) {
                    zn.a.R(this.S, 0.0f, this.I / getHeight());
                }
            }
        } else if (action == 2) {
            int i6 = this.L;
            if (i6 != -1 && (iFindPointerIndex = motionEvent.findPointerIndex(i6)) != -1) {
                float x10 = motionEvent.getX(iFindPointerIndex);
                float f10 = x10 - this.H;
                float fAbs = Math.abs(f10);
                float y10 = motionEvent.getY(iFindPointerIndex);
                float fAbs2 = Math.abs(y10 - this.K);
                if (f10 != 0.0f) {
                    float f11 = this.H;
                    if (!(!this.G && ((f11 < ((float) this.E) && f10 > 0.0f) || (f11 > ((float) (getWidth() - this.E)) && f10 < 0.0f))) && c((int) f10, (int) x10, (int) y10, this, false)) {
                        this.H = x10;
                        this.I = y10;
                        this.C = true;
                        return false;
                    }
                }
                float f12 = this.F;
                if (fAbs > f12 && fAbs * this.f3577g0 > fAbs2) {
                    this.B = true;
                    ViewParent parent2 = getParent();
                    if (parent2 != null) {
                        parent2.requestDisallowInterceptTouchEvent(true);
                    }
                    setScrollState(1);
                    this.H = f10 > 0.0f ? this.J + this.F : this.J - this.F;
                    this.I = y10;
                    setScrollingCacheEnabled(true);
                } else if (fAbs2 > f12) {
                    this.C = true;
                }
                if (this.B && o(x10, y10)) {
                    WeakHashMap weakHashMap = y0.f25901a;
                    k0.k(this);
                }
            }
        } else if (action == 6) {
            l(motionEvent);
        }
        if (this.M == null) {
            this.M = VelocityTracker.obtain();
        }
        this.M.addMovement(motionEvent);
        return this.B;
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0071  */
    /* JADX WARN: Code duplicated, block: B:24:0x0075  */
    /* JADX WARN: Code duplicated, block: B:26:0x0079  */
    /* JADX WARN: Code duplicated, block: B:27:0x007b  */
    /* JADX WARN: Code duplicated, block: B:28:0x0088  */
    /* JADX WARN: Code duplicated, block: B:29:0x008e  */
    @Override // android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        boolean z3;
        c cVarH;
        int iMax;
        int measuredWidth;
        int iMax2;
        int measuredHeight;
        int childCount = getChildCount();
        int i13 = i11 - i6;
        int i14 = i12 - i10;
        int paddingLeft = getPaddingLeft();
        int paddingTop = getPaddingTop();
        int paddingRight = getPaddingRight();
        int paddingBottom = getPaddingBottom();
        int scrollX = getScrollX();
        int i15 = 0;
        for (int i16 = 0; i16 < childCount; i16++) {
            View childAt = getChildAt(i16);
            if (childAt.getVisibility() != 8) {
                d dVar = (d) childAt.getLayoutParams();
                if (dVar.f23498a) {
                    int i17 = dVar.f23499b;
                    int i18 = i17 & 7;
                    int i19 = i17 & 112;
                    if (i18 != 1) {
                        if (i18 == 3) {
                            measuredWidth = childAt.getMeasuredWidth() + paddingLeft;
                        } else if (i18 != 5) {
                            measuredWidth = paddingLeft;
                        } else {
                            iMax = (i13 - paddingRight) - childAt.getMeasuredWidth();
                            paddingRight += childAt.getMeasuredWidth();
                        }
                        if (i19 != 16) {
                            if (i19 != 48) {
                                measuredHeight = childAt.getMeasuredHeight() + paddingTop;
                            } else if (i19 != 80) {
                                measuredHeight = paddingTop;
                            } else {
                                iMax2 = (i14 - paddingBottom) - childAt.getMeasuredHeight();
                                paddingBottom += childAt.getMeasuredHeight();
                            }
                            int i20 = paddingLeft + scrollX;
                            childAt.layout(i20, paddingTop, childAt.getMeasuredWidth() + i20, childAt.getMeasuredHeight() + paddingTop);
                            i15++;
                            paddingTop = measuredHeight;
                            paddingLeft = measuredWidth;
                        } else {
                            iMax2 = Math.max((i14 - childAt.getMeasuredHeight()) / 2, paddingTop);
                        }
                        int i21 = iMax2;
                        measuredHeight = paddingTop;
                        paddingTop = i21;
                        int i22 = paddingLeft + scrollX;
                        childAt.layout(i22, paddingTop, childAt.getMeasuredWidth() + i22, childAt.getMeasuredHeight() + paddingTop);
                        i15++;
                        paddingTop = measuredHeight;
                        paddingLeft = measuredWidth;
                    } else {
                        iMax = Math.max((i13 - childAt.getMeasuredWidth()) / 2, paddingLeft);
                    }
                    int i23 = iMax;
                    measuredWidth = paddingLeft;
                    paddingLeft = i23;
                    if (i19 != 16) {
                        if (i19 != 48) {
                            measuredHeight = childAt.getMeasuredHeight() + paddingTop;
                        } else if (i19 != 80) {
                            measuredHeight = paddingTop;
                        } else {
                            iMax2 = (i14 - paddingBottom) - childAt.getMeasuredHeight();
                            paddingBottom += childAt.getMeasuredHeight();
                        }
                        int i24 = paddingLeft + scrollX;
                        childAt.layout(i24, paddingTop, childAt.getMeasuredWidth() + i24, childAt.getMeasuredHeight() + paddingTop);
                        i15++;
                        paddingTop = measuredHeight;
                        paddingLeft = measuredWidth;
                    } else {
                        iMax2 = Math.max((i14 - childAt.getMeasuredHeight()) / 2, paddingTop);
                    }
                    int i25 = iMax2;
                    measuredHeight = paddingTop;
                    paddingTop = i25;
                    int i26 = paddingLeft + scrollX;
                    childAt.layout(i26, paddingTop, childAt.getMeasuredWidth() + i26, childAt.getMeasuredHeight() + paddingTop);
                    i15++;
                    paddingTop = measuredHeight;
                    paddingLeft = measuredWidth;
                }
            }
        }
        int i27 = (i13 - paddingLeft) - paddingRight;
        for (int i28 = 0; i28 < childCount; i28++) {
            View childAt2 = getChildAt(i28);
            if (childAt2.getVisibility() != 8) {
                d dVar2 = (d) childAt2.getLayoutParams();
                if (!dVar2.f23498a && (cVarH = h(childAt2)) != null) {
                    float f10 = i27;
                    int i29 = (int) (cVarH.f23497e * f10);
                    int measuredWidth2 = u() ? ((16777216 - paddingRight) - i29) - childAt2.getMeasuredWidth() : paddingLeft + i29;
                    if (dVar2.f23501d) {
                        dVar2.f23501d = false;
                        childAt2.measure(View.MeasureSpec.makeMeasureSpec((int) (f10 * dVar2.f23500c), 1073741824), View.MeasureSpec.makeMeasureSpec((i14 - paddingTop) - paddingBottom, 1073741824));
                    }
                    childAt2.layout(measuredWidth2, paddingTop, childAt2.getMeasuredWidth() + measuredWidth2, childAt2.getMeasuredHeight() + paddingTop);
                }
            }
        }
        this.f3592t = paddingTop;
        this.f3593u = i14 - paddingBottom;
        this.V = i15;
        if (this.T || this.f0) {
            z3 = false;
            t(this.f3584l, 0, false, false);
            this.f0 = false;
        } else {
            z3 = false;
        }
        this.T = z3;
    }

    @Override // android.view.View
    public final void onMeasure(int i6, int i10) {
        d dVar;
        d dVar2;
        int i11;
        setMeasuredDimension(View.getDefaultSize(0, i6), View.getDefaultSize(0, i10));
        int measuredWidth = getMeasuredWidth();
        this.E = Math.min(measuredWidth / 10, this.D);
        int paddingLeft = (measuredWidth - getPaddingLeft()) - getPaddingRight();
        int measuredHeight = (getMeasuredHeight() - getPaddingTop()) - getPaddingBottom();
        int childCount = getChildCount();
        int i12 = 0;
        while (true) {
            boolean z2 = true;
            int i13 = 1073741824;
            if (i12 >= childCount) {
                break;
            }
            View childAt = getChildAt(i12);
            if (childAt.getVisibility() != 8 && (dVar2 = (d) childAt.getLayoutParams()) != null && dVar2.f23498a) {
                int i14 = dVar2.f23499b;
                int i15 = i14 & 7;
                int i16 = i14 & 112;
                boolean z3 = i16 == 48 || i16 == 80;
                if (i15 != 3 && i15 != 5) {
                    z2 = false;
                }
                int i17 = Integer.MIN_VALUE;
                if (z3) {
                    i11 = Integer.MIN_VALUE;
                    i17 = 1073741824;
                } else {
                    i11 = z2 ? 1073741824 : Integer.MIN_VALUE;
                }
                int i18 = ((ViewGroup.LayoutParams) dVar2).width;
                if (i18 != -2) {
                    if (i18 == -1) {
                        i18 = paddingLeft;
                    }
                    i17 = 1073741824;
                } else {
                    i18 = paddingLeft;
                }
                int i19 = ((ViewGroup.LayoutParams) dVar2).height;
                if (i19 == -2) {
                    i19 = measuredHeight;
                    i13 = i11;
                } else if (i19 == -1) {
                    i19 = measuredHeight;
                }
                childAt.measure(View.MeasureSpec.makeMeasureSpec(i18, i17), View.MeasureSpec.makeMeasureSpec(i19, i13));
                if (z3) {
                    measuredHeight -= childAt.getMeasuredHeight();
                } else if (z2) {
                    paddingLeft -= childAt.getMeasuredWidth();
                }
            }
            i12++;
        }
        View.MeasureSpec.makeMeasureSpec(paddingLeft, 1073741824);
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(measuredHeight, 1073741824);
        this.f3595x = true;
        p();
        this.f3595x = false;
        int childCount2 = getChildCount();
        for (int i20 = 0; i20 < childCount2; i20++) {
            View childAt2 = getChildAt(i20);
            if (childAt2.getVisibility() != 8 && (dVar = (d) childAt2.getLayoutParams()) != null && !dVar.f23498a) {
                childAt2.measure(View.MeasureSpec.makeMeasureSpec((int) (paddingLeft * dVar.f23500c), 1073741824), iMakeMeasureSpec);
            }
        }
    }

    @Override // android.view.ViewGroup
    public final boolean onRequestFocusInDescendants(int i6, Rect rect) {
        int i10;
        int i11;
        int i12;
        c cVarH;
        int childCount = getChildCount();
        if ((i6 & 2) != 0) {
            i11 = childCount;
            i10 = 0;
            i12 = 1;
        } else {
            i10 = childCount - 1;
            i11 = -1;
            i12 = -1;
        }
        while (i10 != i11) {
            View childAt = getChildAt(i10);
            if (childAt.getVisibility() == 0 && (cVarH = h(childAt)) != null && cVarH.f23494b == this.f3584l && childAt.requestFocus(i6, rect)) {
                return true;
            }
            i10 += i12;
        }
        return false;
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof u3.f)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        u3.f fVar = (u3.f) parcelable;
        super.onRestoreInstanceState(fVar.f10140e);
        if (this.f3583k != null) {
            w(fVar.f23503i, 0, false, true);
        } else {
            this.f3585m = fVar.f23503i;
            this.f3586n = fVar.f23504j;
        }
    }

    @Override // android.view.View
    public final void onRtlPropertiesChanged(int i6) {
        super.onRtlPropertiesChanged(i6);
        if (this.f3581i0) {
            this.f3579h0 = i6 == 0 ? -1 : 1;
        }
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        u3.f fVar = new u3.f(super.onSaveInstanceState());
        fVar.f23503i = this.f3584l;
        a aVar = this.f3583k;
        if (aVar != null) {
            aVar.getClass();
            fVar.f23504j = null;
        }
        return fVar;
    }

    @Override // android.view.View
    public final void onSizeChanged(int i6, int i10, int i11, int i12) {
        super.onSizeChanged(i6, i10, i11, i12);
        if (i6 != i11) {
            int i13 = this.f3590r;
            r(i6, i11, i13, i13);
            if (this.f3590r > 0) {
                w(this.f3584l, 0, false, true);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:57:0x00e5  */
    /* JADX WARN: Code duplicated, block: B:59:0x00ed  */
    /* JADX WARN: Code duplicated, block: B:60:0x00f3  */
    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        a aVar;
        int iK;
        int iFindPointerIndex;
        boolean zS = false;
        if ((motionEvent.getAction() == 0 && motionEvent.getEdgeFlags() != 0) || (aVar = this.f3583k) == null || aVar.b() == 0) {
            return false;
        }
        if (this.M == null) {
            this.M = VelocityTracker.obtain();
        }
        this.M.addMovement(motionEvent);
        int action = motionEvent.getAction() & ScoverState.TYPE_NFC_SMART_COVER;
        if (action == 0) {
            this.f3587o.abortAnimation();
            this.f3597z = false;
            p();
            float x2 = motionEvent.getX();
            this.J = x2;
            this.H = x2;
            float y2 = motionEvent.getY();
            this.K = y2;
            this.I = y2;
            this.L = motionEvent.getPointerId(0);
        } else if (action != 1) {
            if (action != 2) {
                if (action != 3) {
                    if (action == 5) {
                        int actionIndex = motionEvent.getActionIndex();
                        this.H = motionEvent.getX(actionIndex);
                        this.L = motionEvent.getPointerId(actionIndex);
                    } else if (action == 6) {
                        l(motionEvent);
                        int iFindPointerIndex2 = motionEvent.findPointerIndex(this.L);
                        if (iFindPointerIndex2 == -1) {
                            zS = s();
                        } else {
                            this.H = motionEvent.getX(iFindPointerIndex2);
                        }
                    }
                } else if (this.B) {
                    t(this.f3584l, 0, true, false);
                    zS = s();
                }
            } else if (!this.B) {
                int iFindPointerIndex3 = motionEvent.findPointerIndex(this.L);
                if (iFindPointerIndex3 == -1) {
                    zS = s();
                } else {
                    float x10 = motionEvent.getX(iFindPointerIndex3);
                    float fAbs = Math.abs(x10 - this.H);
                    float y10 = motionEvent.getY(iFindPointerIndex3);
                    float fAbs2 = Math.abs(y10 - this.I);
                    if (fAbs > this.F && fAbs > fAbs2) {
                        this.B = true;
                        ViewParent parent = getParent();
                        if (parent != null) {
                            parent.requestDisallowInterceptTouchEvent(true);
                        }
                        float f10 = this.J;
                        this.H = x10 - f10 > 0.0f ? f10 + this.F : f10 - this.F;
                        this.I = y10;
                        setScrollState(1);
                        setScrollingCacheEnabled(true);
                        ViewParent parent2 = getParent();
                        if (parent2 != null) {
                            parent2.requestDisallowInterceptTouchEvent(true);
                        }
                    }
                    if (this.B) {
                        iFindPointerIndex = motionEvent.findPointerIndex(this.L);
                        if (iFindPointerIndex == -1) {
                            zS = s();
                        } else {
                            zS = false | o(motionEvent.getX(iFindPointerIndex), motionEvent.getY(iFindPointerIndex));
                        }
                    }
                }
            } else if (this.B) {
                iFindPointerIndex = motionEvent.findPointerIndex(this.L);
                if (iFindPointerIndex == -1) {
                    zS = s();
                } else {
                    zS = false | o(motionEvent.getX(iFindPointerIndex), motionEvent.getY(iFindPointerIndex));
                }
            }
        } else if (this.B) {
            VelocityTracker velocityTracker = this.M;
            velocityTracker.computeCurrentVelocity(1000, this.O);
            int xVelocity = (int) velocityTracker.getXVelocity(this.L);
            this.f3597z = true;
            float clientWidth = getClientWidth();
            float scrollStart = getScrollStart() / clientWidth;
            c cVarI = i();
            float f11 = this.f3590r / clientWidth;
            int i6 = cVarI.f23494b;
            float f12 = u() ? (cVarI.f23497e - scrollStart) / (cVarI.f23496d + f11) : (scrollStart - cVarI.f23497e) / (cVarI.f23496d + f11);
            int iFindPointerIndex4 = motionEvent.findPointerIndex(this.L);
            if (iFindPointerIndex4 == -1) {
                zS = s();
            } else {
                if (Math.abs((int) (motionEvent.getX(iFindPointerIndex4) - this.J)) <= this.P || Math.abs(xVelocity) <= this.N || zn.a.t(this.R) != 0.0f || zn.a.t(this.S) != 0.0f) {
                    iK = i6 - (this.f3579h0 * ((int) (f12 + (i6 >= this.f3584l ? 0.4f : 0.6f))));
                } else {
                    iK = i6 - (xVelocity > 0 ? 0 : this.f3579h0);
                }
                ArrayList arrayList = this.f3578h;
                if (arrayList.size() > 0) {
                    iK = k9.c.k(iK, ((c) arrayList.get(0)).f23494b, ((c) arrayList.get(arrayList.size() - 1)).f23494b);
                }
                w(iK, xVelocity, true, true);
                zS = s();
                if (iK == i6 && zS) {
                    if (zn.a.t(this.S) != 0.0f) {
                        this.S.onAbsorb(-xVelocity);
                    } else if (zn.a.t(this.R) != 0.0f) {
                        this.R.onAbsorb(xVelocity);
                    }
                }
            }
        }
        if (zS) {
            WeakHashMap weakHashMap = y0.f25901a;
            k0.k(this);
        }
        return true;
    }

    public final void p() {
        q(this.f3584l);
    }

    /* JADX WARN: Code duplicated, block: B:65:0x00f3 A[PHI: r3 r7 r12
      0x00f3: PHI (r3v18 int) = (r3v17 int), (r3v6 int), (r3v20 int) binds: [B:63:0x00ea, B:60:0x00d6, B:54:0x00c2] A[DONT_GENERATE, DONT_INLINE]
      0x00f3: PHI (r7v6 int) = (r7v1 int), (r7v5 int), (r7v8 int) binds: [B:63:0x00ea, B:60:0x00d6, B:54:0x00c2] A[DONT_GENERATE, DONT_INLINE]
      0x00f3: PHI (r12v12 float) = (r12v10 float), (r12v11 float), (r12v2 float) binds: [B:63:0x00ea, B:60:0x00d6, B:54:0x00c2] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:99:0x017a A[PHI: r2 r11
      0x017a: PHI (r2v18 float) = (r2v16 float), (r2v17 float), (r2v15 float) binds: [B:97:0x0171, B:94:0x015b, B:88:0x0143] A[DONT_GENERATE, DONT_INLINE]
      0x017a: PHI (r11v29 int) = (r11v27 int), (r11v28 int), (r11v26 int) binds: [B:97:0x0171, B:94:0x015b, B:88:0x0143] A[DONT_GENERATE, DONT_INLINE]] */
    public final void q(int i6) {
        c cVarJ;
        String hexString;
        ArrayList arrayList;
        c cVarA;
        c cVarH;
        c cVarH2;
        int i10;
        int i11;
        c cVar;
        c cVar2;
        int i12 = this.f3584l;
        int i13 = 2;
        if (i12 != i6) {
            i13 = this.f3581i0 ? i12 < i6 ? 66 : 17 : 2;
            cVarJ = j(i12);
            this.f3584l = i6;
        } else {
            cVarJ = null;
        }
        if (this.f3583k == null || this.f3597z || getWindowToken() == null) {
            return;
        }
        a aVar = this.f3583k;
        aVar.getClass();
        PathInterpolator pathInterpolator = SeslDatePicker.f2423x0;
        ((h0) aVar).f2615d.getClass();
        int i14 = this.A;
        int i15 = 0;
        int iMax = Math.max(0, this.f3584l - i14);
        int iB = this.f3583k.b();
        int iMin = Math.min(iB - 1, this.f3584l + i14);
        if (iB != this.f3575e) {
            try {
                hexString = getResources().getResourceName(getId());
            } catch (Resources.NotFoundException unused) {
                hexString = Integer.toHexString(getId());
            }
            StringBuilder sb2 = new StringBuilder("The application's PagerAdapter changed the adapter's contents without calling PagerAdapter#notifyDataSetChanged! Expected adapter item count: ");
            i4.e.u(sb2, this.f3575e, ", found: ", iB, " Pager id: ");
            sb2.append(hexString);
            sb2.append(" Pager class: ");
            sb2.append(getClass());
            sb2.append(" Problematic adapter: ");
            sb2.append(this.f3583k.getClass());
            throw new IllegalStateException(sb2.toString());
        }
        while (true) {
            arrayList = this.f3578h;
            if (i15 < arrayList.size()) {
                cVarA = (c) arrayList.get(i15);
                int i16 = cVarA.f23494b;
                int i17 = this.f3584l;
                if (i16 >= i17) {
                    if (i16 != i17) {
                        break;
                    } else {
                        break;
                    }
                }
                i15++;
            }
            cVarA = null;
            break;
        }
        if (cVarA == null && iB > 0) {
            cVarA = a(this.f3584l, i15);
        }
        if (cVarA != null) {
            int i18 = i15 - 1;
            c cVar3 = i18 >= 0 ? (c) arrayList.get(i18) : null;
            int clientWidth = getClientWidth();
            float paddingLeft = clientWidth <= 0 ? 0.0f : (2.0f - cVarA.f23496d) + (getPaddingLeft() / clientWidth);
            float f10 = 0.0f;
            for (int i19 = this.f3584l - 1; i19 >= 0; i19--) {
                if (f10 >= paddingLeft && i19 < iMax) {
                    if (cVar3 == null) {
                        break;
                    }
                    if (i19 == cVar3.f23494b && !cVar3.f23495c) {
                        arrayList.remove(i18);
                        this.f3583k.a(this, i19, cVar3.f23493a);
                        i18--;
                        i15--;
                        if (i18 >= 0) {
                            cVar3 = (c) arrayList.get(i18);
                        } else {
                            cVar3 = null;
                        }
                    }
                } else if (cVar3 == null || i19 != cVar3.f23494b) {
                    f10 += a(i19, i18 + 1).f23496d;
                    i15++;
                    if (i18 >= 0) {
                        cVar3 = (c) arrayList.get(i18);
                    } else {
                        cVar3 = null;
                    }
                } else {
                    f10 += cVar3.f23496d;
                    i18--;
                    if (i18 >= 0) {
                        cVar3 = (c) arrayList.get(i18);
                    } else {
                        cVar3 = null;
                    }
                }
            }
            float f11 = cVarA.f23496d;
            int i20 = i15 + 1;
            if (f11 < 2.0f) {
                c cVar4 = i20 < arrayList.size() ? (c) arrayList.get(i20) : null;
                float paddingRight = clientWidth <= 0 ? 0.0f : 2.0f + (getPaddingRight() / clientWidth);
                int i21 = i20;
                for (int i22 = this.f3584l + 1; i22 < iB; i22++) {
                    if (f11 >= paddingRight && i22 > iMin) {
                        if (cVar4 == null) {
                            break;
                        }
                        if (i22 == cVar4.f23494b && !cVar4.f23495c) {
                            arrayList.remove(i21);
                            this.f3583k.a(this, i22, cVar4.f23493a);
                            if (i21 < arrayList.size()) {
                                cVar4 = (c) arrayList.get(i21);
                            } else {
                                cVar4 = null;
                            }
                        }
                    } else if (cVar4 == null || i22 != cVar4.f23494b) {
                        c cVarA2 = a(i22, i21);
                        i21++;
                        f11 += cVarA2.f23496d;
                        if (i21 < arrayList.size()) {
                            cVar4 = (c) arrayList.get(i21);
                        } else {
                            cVar4 = null;
                        }
                    } else {
                        f11 += cVar4.f23496d;
                        i21++;
                        if (i21 < arrayList.size()) {
                            cVar4 = (c) arrayList.get(i21);
                        } else {
                            cVar4 = null;
                        }
                    }
                }
            }
            int iB2 = this.f3583k.b();
            int clientWidth2 = getClientWidth();
            float f12 = clientWidth2 > 0 ? this.f3590r / clientWidth2 : 0.0f;
            if (cVarJ != null) {
                int i23 = cVarJ.f23494b;
                int i24 = cVarA.f23494b;
                if (i23 < i24) {
                    float f13 = cVarJ.f23497e + cVarJ.f23496d + f12;
                    int i25 = i23 + 1;
                    int i26 = 0;
                    while (i25 <= cVarA.f23494b && i26 < arrayList.size()) {
                        Object obj = arrayList.get(i26);
                        while (true) {
                            cVar2 = (c) obj;
                            if (i25 <= cVar2.f23494b || i26 >= arrayList.size() - 1) {
                                break;
                            }
                            i26++;
                            obj = arrayList.get(i26);
                        }
                        while (i25 < cVar2.f23494b) {
                            this.f3583k.getClass();
                            f13 += 1.0f + f12;
                            i25++;
                        }
                        cVar2.f23497e = f13;
                        f13 += cVar2.f23496d + f12;
                        i25++;
                    }
                } else if (i23 > i24) {
                    int size = arrayList.size() - 1;
                    float f14 = cVarJ.f23497e;
                    while (true) {
                        i23--;
                        if (i23 < cVarA.f23494b || size < 0) {
                            break;
                        }
                        Object obj2 = arrayList.get(size);
                        while (true) {
                            cVar = (c) obj2;
                            if (i23 >= cVar.f23494b || size <= 0) {
                                break;
                            }
                            size--;
                            obj2 = arrayList.get(size);
                        }
                        while (i23 > cVar.f23494b) {
                            this.f3583k.getClass();
                            f14 -= 1.0f + f12;
                            i23--;
                        }
                        f14 -= cVar.f23496d + f12;
                        cVar.f23497e = f14;
                    }
                }
            }
            int size2 = arrayList.size();
            float f15 = cVarA.f23497e;
            int i27 = cVarA.f23494b;
            int i28 = i27 - 1;
            this.f3594v = i27 == 0 ? f15 : -3.4028235E38f;
            int i29 = iB2 - 1;
            this.w = i27 == i29 ? (cVarA.f23496d + f15) - 1.0f : Float.MAX_VALUE;
            int i30 = i15 - 1;
            while (i30 >= 0) {
                c cVar5 = (c) arrayList.get(i30);
                while (true) {
                    i11 = cVar5.f23494b;
                    if (i28 <= i11) {
                        break;
                    }
                    i28--;
                    this.f3583k.getClass();
                    f15 -= 1.0f + f12;
                }
                f15 -= cVar5.f23496d + f12;
                cVar5.f23497e = f15;
                if (i11 == 0) {
                    this.f3594v = f15;
                }
                i30--;
                i28--;
            }
            float f16 = cVarA.f23497e + cVarA.f23496d + f12;
            int i31 = cVarA.f23494b;
            while (true) {
                i31++;
                if (i20 >= size2) {
                    break;
                }
                c cVar6 = (c) arrayList.get(i20);
                while (true) {
                    i10 = cVar6.f23494b;
                    if (i31 >= i10) {
                        break;
                    }
                    i31++;
                    this.f3583k.getClass();
                    f16 += 1.0f + f12;
                }
                if (i10 == i29) {
                    this.w = (cVar6.f23496d + f16) - 1.0f;
                }
                cVar6.f23497e = f16;
                f16 += cVar6.f23496d + f12;
                i20++;
            }
            this.f3583k.getClass();
        }
        a aVar2 = this.f3583k;
        aVar2.getClass();
        PathInterpolator pathInterpolator2 = SeslDatePicker.f2423x0;
        ((h0) aVar2).f2615d.getClass();
        int childCount = getChildCount();
        for (int i32 = 0; i32 < childCount; i32++) {
            View childAt = getChildAt(i32);
            d dVar = (d) childAt.getLayoutParams();
            dVar.getClass();
            if (!dVar.f23498a && dVar.f23500c == 0.0f && (cVarH2 = h(childAt)) != null) {
                dVar.f23500c = cVarH2.f23496d;
                dVar.f23502e = cVarH2.f23494b;
            }
        }
        if (hasFocus()) {
            View viewFindFocus = findFocus();
            if (viewFindFocus == null) {
                cVarH = null;
                break;
            }
            while (true) {
                Object parent = viewFindFocus.getParent();
                if (parent == this) {
                    cVarH = h(viewFindFocus);
                    break;
                } else {
                    if (!(parent instanceof View)) {
                        cVarH = null;
                        break;
                    }
                    viewFindFocus = (View) parent;
                }
            }
            if (cVarH == null || cVarH.f23494b != this.f3584l) {
                for (int i33 = 0; i33 < getChildCount(); i33++) {
                    View childAt2 = getChildAt(i33);
                    c cVarH3 = h(childAt2);
                    if (cVarH3 != null && cVarH3.f23494b == this.f3584l && childAt2.requestFocus(i13)) {
                        return;
                    }
                }
            }
        }
    }

    public final void r(int i6, int i10, int i11, int i12) {
        if (i10 <= 0 || this.f3578h.isEmpty()) {
            c cVarJ = j(this.f3584l);
            int iMin = (int) ((cVarJ != null ? Math.min(cVarJ.f23497e, this.w) : 0.0f) * ((i6 - getPaddingLeft()) - getPaddingRight()));
            if (iMin != getScrollX()) {
                d(false);
                scrollTo(iMin, getScrollY());
                return;
            }
            return;
        }
        if (!this.f3587o.isFinished()) {
            this.f3587o.setFinalX(getCurrentItem() * getClientWidth());
            return;
        }
        int paddingLeft = ((i6 - getPaddingLeft()) - getPaddingRight()) + i11;
        float scrollStart = getScrollStart() / (((i10 - getPaddingLeft()) - getPaddingRight()) + i12);
        scrollTo(u() ? (int) (1.6777216E7f - (scrollStart * paddingLeft)) : (int) (scrollStart * paddingLeft), getScrollY());
    }

    @Override // android.view.ViewGroup, android.view.ViewManager
    public final void removeView(View view) {
        if (this.f3595x) {
            removeViewInLayout(view);
        } else {
            super.removeView(view);
        }
    }

    public final boolean s() {
        this.L = -1;
        this.B = false;
        this.C = false;
        VelocityTracker velocityTracker = this.M;
        if (velocityTracker != null) {
            velocityTracker.recycle();
            this.M = null;
        }
        this.R.onRelease();
        this.S.onRelease();
        return (this.R.isFinished() && this.S.isFinished()) ? false : true;
    }

    public void setAdapter(a aVar) {
        ArrayList arrayList;
        a aVar2 = this.f3583k;
        if (aVar2 != null) {
            synchronized (aVar2) {
                aVar2.f23492b = null;
            }
            a aVar3 = this.f3583k;
            aVar3.getClass();
            PathInterpolator pathInterpolator = SeslDatePicker.f2423x0;
            ((h0) aVar3).f2615d.getClass();
            int i6 = 0;
            while (true) {
                arrayList = this.f3578h;
                if (i6 >= arrayList.size()) {
                    break;
                }
                c cVar = (c) arrayList.get(i6);
                this.f3583k.a(this, cVar.f23494b, cVar.f23493a);
                i6++;
            }
            a aVar4 = this.f3583k;
            aVar4.getClass();
            PathInterpolator pathInterpolator2 = SeslDatePicker.f2423x0;
            ((h0) aVar4).f2615d.getClass();
            arrayList.clear();
            int i10 = 0;
            while (i10 < getChildCount()) {
                if (!((d) getChildAt(i10).getLayoutParams()).f23498a) {
                    removeViewAt(i10);
                    i10--;
                }
                i10++;
            }
            this.f3584l = 0;
            scrollTo(0, 0);
        }
        this.f3583k = aVar;
        this.f3575e = 0;
        if (aVar != null) {
            if (this.f3589q == null) {
                this.f3589q = new v1(2, this);
            }
            a aVar5 = this.f3583k;
            v1 v1Var = this.f3589q;
            synchronized (aVar5) {
                aVar5.f23492b = v1Var;
            }
            this.f3597z = false;
            boolean z2 = this.T;
            this.T = true;
            this.f3575e = this.f3583k.b();
            if (this.f3585m >= 0) {
                this.f3583k.getClass();
                w(this.f3585m, 0, false, true);
                this.f3585m = -1;
                this.f3586n = null;
            } else if (z2) {
                requestLayout();
            } else {
                p();
            }
        }
        ArrayList arrayList2 = this.f3572b0;
        if (arrayList2 == null || arrayList2.isEmpty()) {
            return;
        }
        int size = this.f3572b0.size();
        for (int i11 = 0; i11 < size; i11++) {
            z6.c cVar2 = (z6.c) this.f3572b0.get(i11);
            TabLayout tabLayout = cVar2.f26216b;
            if (tabLayout.O == this) {
                tabLayout.r(aVar, cVar2.f26215a);
            }
        }
    }

    public void setCurrentItem(int i6) {
        this.f3597z = false;
        w(i6, 0, !this.T, false);
    }

    public void setDragInGutterEnabled(boolean z2) {
        this.G = z2;
    }

    public void setOffscreenPageLimit(int i6) {
        if (i6 < 1) {
            Log.w("ViewPager", "Requested offscreen page limit " + i6 + " too small; defaulting to 1");
            i6 = 1;
        }
        if (i6 != this.A) {
            this.A = i6;
            p();
        }
    }

    @Deprecated
    public void setOnPageChangeListener(e eVar) {
        this.f3571a0 = eVar;
    }

    public void setPageMargin(int i6) {
        int i10 = this.f3590r;
        this.f3590r = i6;
        int width = getWidth();
        r(width, width, i6, i10);
        requestLayout();
    }

    public void setPageMarginDrawable(Drawable drawable) {
        this.f3591s = drawable;
        if (drawable != null) {
            refreshDrawableState();
        }
        setWillNotDraw(drawable == null);
        invalidate();
    }

    public void setScrollState(int i6) {
        e eVar;
        if (this.f3574d0 == i6) {
            return;
        }
        this.f3574d0 = i6;
        e eVar2 = this.f3571a0;
        if (eVar2 != null) {
            eVar2.a(i6);
        }
        ArrayList arrayList = this.W;
        if (arrayList != null) {
            int size = arrayList.size();
            for (int i10 = 0; i10 < size; i10++) {
                try {
                    eVar = (e) this.W.get(i10);
                } catch (IndexOutOfBoundsException unused) {
                    StringBuilder sbF = b3.f("IndexOutOfBoundsException: Index: ", i10, ", Size: ");
                    sbF.append(this.W.size());
                    Log.e("ViewPager", sbF.toString());
                    eVar = null;
                }
                if (eVar != null) {
                    eVar.a(i6);
                }
            }
        }
    }

    public final void t(int i6, int i10, boolean z2, boolean z3) {
        int iJ;
        int scrollX;
        int iAbs;
        c cVarJ = j(i6);
        if (cVarJ != null) {
            float clientWidth = getClientWidth();
            iJ = (int) (k9.c.j(cVarJ.f23497e, this.f3594v, this.w) * clientWidth);
            if (u()) {
                iJ = (16777216 - ((int) ((clientWidth * cVarJ.f23496d) + 0.5f))) - iJ;
            }
        } else {
            iJ = 0;
        }
        if (!z2) {
            if (z3) {
                f(i6);
            }
            d(false);
            scrollTo(iJ, 0);
            n(iJ);
            return;
        }
        if (getChildCount() == 0) {
            setScrollingCacheEnabled(false);
        } else {
            Scroller scroller = this.f3587o;
            if ((scroller == null || scroller.isFinished()) ? false : true) {
                scrollX = this.f3588p ? this.f3587o.getCurrX() : this.f3587o.getStartX();
                this.f3587o.abortAnimation();
                setScrollingCacheEnabled(false);
            } else {
                scrollX = getScrollX();
            }
            int i11 = scrollX;
            int scrollY = getScrollY();
            int i12 = iJ - i11;
            int i13 = 0 - scrollY;
            if (i12 == 0 && i13 == 0) {
                d(false);
                p();
                setScrollState(0);
            } else {
                setScrollingCacheEnabled(true);
                setScrollState(2);
                int clientWidth2 = getClientWidth();
                int i14 = clientWidth2 / 2;
                float f10 = clientWidth2;
                float f11 = i14;
                float fSin = (((float) Math.sin((Math.min(1.0f, (Math.abs(i12) * 1.0f) / f10) - 0.5f) * 0.47123894f)) * f11) + f11;
                int iAbs2 = Math.abs(i10);
                if (iAbs2 > 0) {
                    iAbs = Math.round(Math.abs(fSin / iAbs2) * 1000.0f) * 4;
                } else {
                    this.f3583k.getClass();
                    iAbs = (int) (((Math.abs(i12) / ((f10 * 1.0f) + this.f3590r)) + 1.0f) * 100.0f);
                }
                int iMin = Math.min(iAbs, ScreenSizeFoldProviderKt.INNER_SCREEN_SMALLEST_SCREEN_WIDTH_THRESHOLD_DP);
                this.f3588p = false;
                Scroller scroller2 = this.f3587o;
                if (scroller2 != null) {
                    scroller2.startScroll(i11, scrollY, i12, i13, iMin);
                }
                WeakHashMap weakHashMap = y0.f25901a;
                k0.k(this);
            }
        }
        if (z3) {
            f(i6);
        }
    }

    public final boolean u() {
        if (this.f3581i0) {
            WeakHashMap weakHashMap = y0.f25901a;
            if (l0.d(this) == 1) {
                return true;
            }
        }
        return false;
    }

    public final void v(int i6, boolean z2) {
        this.f3597z = false;
        w(i6, 0, z2, false);
    }

    @Override // android.view.View
    public final boolean verifyDrawable(Drawable drawable) {
        return super.verifyDrawable(drawable) || drawable == this.f3591s;
    }

    public final void w(int i6, int i10, boolean z2, boolean z3) {
        a aVar = this.f3583k;
        if (aVar == null || aVar.b() <= 0) {
            setScrollingCacheEnabled(false);
            return;
        }
        ArrayList arrayList = this.f3578h;
        if (!z3 && this.f3584l == i6 && arrayList.size() != 0) {
            setScrollingCacheEnabled(false);
            return;
        }
        if (i6 < 0) {
            i6 = 0;
        } else if (i6 >= this.f3583k.b()) {
            i6 = this.f3583k.b() - 1;
        }
        int i11 = this.A;
        int i12 = this.f3584l;
        if (i6 > i12 + i11 || i6 < i12 - i11) {
            for (int i13 = 0; i13 < arrayList.size(); i13++) {
                ((c) arrayList.get(i13)).f23495c = true;
            }
        }
        boolean z9 = this.f3584l != i6;
        if (!this.T) {
            q(i6);
            t(i6, i10, z2, z9);
        } else {
            this.f3584l = i6;
            if (z9) {
                f(i6);
            }
            requestLayout();
        }
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new d(getContext(), attributeSet);
    }

    public void setPageMarginDrawable(int i6) {
        Context context = getContext();
        Object obj = g.f17990a;
        setPageMarginDrawable(o0.b.b(context, i6));
    }
}
