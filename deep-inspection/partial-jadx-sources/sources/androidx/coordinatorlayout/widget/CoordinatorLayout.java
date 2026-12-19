package androidx.coordinatorlayout.widget;

import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Parcelable;
import android.os.SystemClock;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseArray;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import androidx.collection.k;
import com.google.android.material.appbar.AppBarLayout;
import com.sec.android.app.launcher.R;
import j0.a;
import j4.c;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.WeakHashMap;
import k0.b;
import k0.d;
import k0.f;
import k0.g;
import k0.h;
import k0.i;
import k0.j;
import w8.h0;
import x0.e;
import y0.k0;
import y0.l0;
import y0.n0;
import y0.o0;
import y0.q0;
import y0.u;
import y0.v;
import y0.v0;
import y0.w;
import y0.y0;
import y0.y1;

/* JADX INFO: loaded from: classes.dex */
public class CoordinatorLayout extends ViewGroup implements u, v {
    public static final String B;
    public static final Class[] C;
    public static final ThreadLocal D;
    public static final i E;
    public static final e F;
    public final w A;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayList f1645e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final h0 f1646h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final ArrayList f1647i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int[] f1648j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int[] f1649k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f1650l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f1651m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int[] f1652n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public View f1653o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public View f1654p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public View f1655q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f1656r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final boolean f1657s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public g f1658t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public boolean f1659u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public y1 f1660v;
    public boolean w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public Drawable f1661x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public ViewGroup.OnHierarchyChangeListener f1662y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public c f1663z;

    static {
        Package r10 = CoordinatorLayout.class.getPackage();
        B = r10 != null ? r10.getName() : null;
        E = new i(0);
        C = new Class[]{Context.class, AttributeSet.class};
        D = new ThreadLocal();
        F = new e(12);
    }

    public CoordinatorLayout(Context context, AttributeSet attributeSet) {
        super(context, attributeSet, R.attr.coordinatorLayoutStyle);
        this.f1645e = new ArrayList();
        this.f1646h = new h0(4);
        this.f1647i = new ArrayList();
        this.f1648j = new int[2];
        this.f1649k = new int[2];
        this.f1657s = true;
        this.A = new w(0);
        int[] iArr = a.f14704a;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, iArr, R.attr.coordinatorLayoutStyle, 0);
        WeakHashMap weakHashMap = y0.f25901a;
        v0.c(this, context, iArr, attributeSet, typedArrayObtainStyledAttributes, R.attr.coordinatorLayoutStyle, 0);
        int resourceId = typedArrayObtainStyledAttributes.getResourceId(0, 0);
        if (resourceId != 0) {
            Resources resources = context.getResources();
            int[] intArray = resources.getIntArray(resourceId);
            this.f1652n = intArray;
            float f10 = resources.getDisplayMetrics().density;
            int length = intArray.length;
            for (int i6 = 0; i6 < length; i6++) {
                int[] iArr2 = this.f1652n;
                iArr2[i6] = (int) (iArr2[i6] * f10);
            }
        }
        this.f1661x = typedArrayObtainStyledAttributes.getDrawable(1);
        typedArrayObtainStyledAttributes.recycle();
        z();
        super.setOnHierarchyChangeListener(new k0.e(this));
        WeakHashMap weakHashMap2 = y0.f25901a;
        if (k0.c(this) == 0) {
            k0.s(this, 1);
        }
    }

    public static Rect a() {
        Rect rect = (Rect) F.a();
        return rect == null ? new Rect() : rect;
    }

    public static void m(int i6, Rect rect, Rect rect2, f fVar, int i10, int i11) {
        int iWidth;
        int iHeight;
        int i12 = fVar.f16000c;
        if (i12 == 0) {
            i12 = 17;
        }
        int absoluteGravity = Gravity.getAbsoluteGravity(i12, i6);
        int i13 = fVar.f16001d;
        if ((i13 & 7) == 0) {
            i13 |= 8388611;
        }
        if ((i13 & 112) == 0) {
            i13 |= 48;
        }
        int absoluteGravity2 = Gravity.getAbsoluteGravity(i13, i6);
        int i14 = absoluteGravity & 7;
        int i15 = absoluteGravity & 112;
        int i16 = absoluteGravity2 & 7;
        int i17 = absoluteGravity2 & 112;
        if (i16 != 1) {
            iWidth = i16 != 5 ? rect.left : rect.right;
        } else {
            iWidth = rect.left + (rect.width() / 2);
        }
        if (i17 != 16) {
            iHeight = i17 != 80 ? rect.top : rect.bottom;
        } else {
            iHeight = rect.top + (rect.height() / 2);
        }
        if (i14 == 1) {
            iWidth -= i10 / 2;
        } else if (i14 != 5) {
            iWidth -= i10;
        }
        if (i15 == 16) {
            iHeight -= i11 / 2;
        } else if (i15 != 80) {
            iHeight -= i11;
        }
        rect2.set(iWidth, iHeight, i10 + iWidth, i11 + iHeight);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static f o(View view) {
        f fVar = (f) view.getLayoutParams();
        if (!fVar.f15999b) {
            if (view instanceof b) {
                k0.c behavior = ((b) view).getBehavior();
                if (behavior == null) {
                    Log.e("CoordinatorLayout", "Attached behavior class is null");
                }
                fVar.b(behavior);
                fVar.f15999b = true;
            } else {
                d dVar = null;
                for (Class<?> superclass = view.getClass(); superclass != null; superclass = superclass.getSuperclass()) {
                    dVar = (d) superclass.getAnnotation(d.class);
                    if (dVar != null) {
                        break;
                    }
                }
                if (dVar != null) {
                    try {
                        fVar.b((k0.c) dVar.value().getDeclaredConstructor(new Class[0]).newInstance(new Object[0]));
                    } catch (Exception e3) {
                        Log.e("CoordinatorLayout", "Default behavior class " + dVar.value().getName() + " could not be instantiated. Did you forget a default constructor?", e3);
                    }
                }
                fVar.f15999b = true;
            }
        }
        return fVar;
    }

    public static void x(int i6, View view) {
        f fVar = (f) view.getLayoutParams();
        int i10 = fVar.f16006i;
        if (i10 != i6) {
            WeakHashMap weakHashMap = y0.f25901a;
            view.offsetLeftAndRight(i6 - i10);
            fVar.f16006i = i6;
        }
    }

    public static void y(int i6, View view) {
        f fVar = (f) view.getLayoutParams();
        int i10 = fVar.f16007j;
        if (i10 != i6) {
            WeakHashMap weakHashMap = y0.f25901a;
            view.offsetTopAndBottom(i6 - i10);
            fVar.f16007j = i6;
        }
    }

    @Override // y0.u
    public final void b(int i6, View view) {
        w wVar = this.A;
        if (i6 == 1) {
            wVar.f25895b = 0;
        } else {
            wVar.f25894a = 0;
        }
        this.f1655q = view;
        int childCount = getChildCount();
        for (int i10 = 0; i10 < childCount; i10++) {
            View childAt = getChildAt(i10);
            f fVar = (f) childAt.getLayoutParams();
            if (fVar.a(i6)) {
                k0.c cVar = fVar.f15998a;
                if (cVar != null) {
                    cVar.r(this, childAt, view, i6);
                }
                if (i6 == 0) {
                    fVar.f16011n = false;
                } else if (i6 == 1) {
                    fVar.f16012o = false;
                }
                fVar.f16013p = false;
            }
        }
        this.f1654p = null;
    }

    @Override // y0.v
    public final void c(View view, int i6, int i10, int i11, int i12, int i13, int[] iArr) {
        k0.c cVar;
        boolean z2;
        int iMin;
        int childCount = getChildCount();
        boolean z3 = false;
        int iMax = 0;
        int i14 = 0;
        for (int i15 = 0; i15 < childCount; i15++) {
            View childAt = getChildAt(i15);
            if (childAt.getVisibility() != 8) {
                f fVar = (f) childAt.getLayoutParams();
                if (fVar.a(i13) && (cVar = fVar.f15998a) != null) {
                    int[] iArr2 = this.f1648j;
                    iArr2[0] = 0;
                    iArr2[1] = 0;
                    cVar.m(this, childAt, view, i6, i10, i11, i12, i13, iArr2);
                    int[] iArr3 = this.f1648j;
                    iMax = i11 > 0 ? Math.max(iMax, iArr3[0]) : Math.min(iMax, iArr3[0]);
                    if (i12 > 0) {
                        z2 = true;
                        iMin = Math.max(i14, iArr3[1]);
                    } else {
                        z2 = true;
                        iMin = Math.min(i14, iArr3[1]);
                    }
                    i14 = iMin;
                    z3 = z2;
                }
            }
        }
        iArr[0] = iArr[0] + iMax;
        iArr[1] = iArr[1] + i14;
        if (z3) {
            q(1);
        }
    }

    @Override // android.view.ViewGroup
    public final boolean checkLayoutParams(ViewGroup.LayoutParams layoutParams) {
        return (layoutParams instanceof f) && super.checkLayoutParams(layoutParams);
    }

    @Override // y0.u
    public final void d(View view, int i6, int i10, int i11, int i12, int i13) {
        c(view, i6, i10, i11, i12, 0, this.f1649k);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // android.view.View
    public final boolean dispatchGenericMotionEvent(MotionEvent motionEvent) {
        for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
            View childAt = getChildAt(childCount);
            k0.c cVar = ((f) childAt.getLayoutParams()).f15998a;
            if (cVar != null) {
                cVar.a(motionEvent);
            }
            if (childAt instanceof k0.a) {
                k0.a aVar = (k0.a) childAt;
                boolean z2 = motionEvent.getToolType(0) == 3;
                if (this.f1656r != z2) {
                    this.f1656r = z2;
                    ((AppBarLayout) aVar).L = z2;
                }
                if (motionEvent.getAction() != 8) {
                    break;
                }
                if (this.f1655q == null) {
                    if (motionEvent.getAxisValue(9) >= 0.0f) {
                        if (motionEvent.getAxisValue(9) <= 0.0f) {
                            break;
                        }
                        ((AppBarLayout) aVar).setExpanded(true);
                        break;
                    }
                    ((AppBarLayout) aVar).setExpanded(false);
                    break;
                }
                if (motionEvent.getAxisValue(9) >= 0.0f) {
                    if (motionEvent.getAxisValue(9) <= 0.0f || this.f1655q.canScrollVertically(-1)) {
                        break;
                        break;
                    }
                    ((AppBarLayout) aVar).setExpanded(true);
                    break;
                }
                ((AppBarLayout) aVar).setExpanded(false);
                break;
            }
        }
        return super.dispatchGenericMotionEvent(motionEvent);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        if (this.f1657s && (keyEvent.getKeyCode() == 61 || keyEvent.getKeyCode() == 19 || keyEvent.getKeyCode() == 20 || keyEvent.getKeyCode() == 21 || keyEvent.getKeyCode() == 22)) {
            int childCount = getChildCount();
            for (int i6 = 0; i6 < childCount; i6++) {
                KeyEvent.Callback childAt = getChildAt(i6);
                if (childAt instanceof k0.a) {
                    k0.a aVar = (k0.a) childAt;
                    if (!((AppBarLayout) aVar).f4951q) {
                        ((AppBarLayout) aVar).setExpanded(false);
                        break;
                    }
                }
            }
        }
        return super.dispatchKeyEvent(keyEvent);
    }

    @Override // android.view.ViewGroup
    public final boolean drawChild(Canvas canvas, View view, long j10) {
        k0.c cVar = ((f) view.getLayoutParams()).f15998a;
        if (cVar != null) {
            cVar.getClass();
        }
        return super.drawChild(canvas, view, j10);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void drawableStateChanged() {
        super.drawableStateChanged();
        int[] drawableState = getDrawableState();
        Drawable drawable = this.f1661x;
        boolean state = false;
        if (drawable != null && drawable.isStateful()) {
            state = false | drawable.setState(drawableState);
        }
        if (state) {
            invalidate();
        }
    }

    @Override // y0.u
    public final boolean e(View view, View view2, int i6, int i10) {
        int childCount = getChildCount();
        boolean z2 = false;
        for (int i11 = 0; i11 < childCount; i11++) {
            View childAt = getChildAt(i11);
            if (childAt.getVisibility() != 8) {
                f fVar = (f) childAt.getLayoutParams();
                k0.c cVar = fVar.f15998a;
                if (cVar != null) {
                    boolean zQ = cVar.q(this, childAt, view, view2, i6, i10);
                    z2 |= zQ;
                    if (i10 == 0) {
                        fVar.f16011n = zQ;
                    } else if (i10 == 1) {
                        fVar.f16012o = zQ;
                    }
                } else if (i10 == 0) {
                    fVar.f16011n = false;
                } else if (i10 == 1) {
                    fVar.f16012o = false;
                }
            }
        }
        return z2;
    }

    @Override // y0.u
    public final void f(View view, View view2, int i6, int i10) {
        w wVar = this.A;
        if (i10 == 1) {
            wVar.f25895b = i6;
        } else {
            wVar.f25894a = i6;
        }
        this.f1654p = view2;
        this.f1655q = view2;
        int childCount = getChildCount();
        for (int i11 = 0; i11 < childCount; i11++) {
            ((f) getChildAt(i11).getLayoutParams()).getClass();
        }
    }

    @Override // y0.u
    public final void g(View view, int i6, int i10, int[] iArr, int i11) {
        k0.c cVar;
        int childCount = getChildCount();
        boolean z2 = false;
        int iMax = 0;
        int iMax2 = 0;
        for (int i12 = 0; i12 < childCount; i12++) {
            View childAt = getChildAt(i12);
            if (childAt.getVisibility() != 8) {
                f fVar = (f) childAt.getLayoutParams();
                if (fVar.a(i11) && (cVar = fVar.f15998a) != null) {
                    int[] iArr2 = this.f1648j;
                    iArr2[0] = 0;
                    iArr2[1] = 0;
                    cVar.l(this, childAt, view, i6, i10, iArr2, i11);
                    int[] iArr3 = this.f1648j;
                    iMax = i6 > 0 ? Math.max(iMax, iArr3[0]) : Math.min(iMax, iArr3[0]);
                    iMax2 = i10 > 0 ? Math.max(iMax2, iArr3[1]) : Math.min(iMax2, iArr3[1]);
                    z2 = true;
                }
            }
        }
        iArr[0] = iMax;
        iArr[1] = iMax2;
        if (z2) {
            q(1);
        }
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateDefaultLayoutParams() {
        return new f();
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(AttributeSet attributeSet) {
        return new f(getContext(), attributeSet);
    }

    public final List<View> getDependencySortedChildren() {
        v();
        return Collections.unmodifiableList(this.f1645e);
    }

    public final y1 getLastWindowInsets() {
        return this.f1660v;
    }

    @Override // android.view.ViewGroup
    public int getNestedScrollAxes() {
        w wVar = this.A;
        return wVar.f25895b | wVar.f25894a;
    }

    public Drawable getStatusBarBackground() {
        return this.f1661x;
    }

    @Override // android.view.View
    public int getSuggestedMinimumHeight() {
        return Math.max(super.getSuggestedMinimumHeight(), getPaddingBottom() + getPaddingTop());
    }

    @Override // android.view.View
    public int getSuggestedMinimumWidth() {
        return Math.max(super.getSuggestedMinimumWidth(), getPaddingRight() + getPaddingLeft());
    }

    public final void h(f fVar, Rect rect, int i6, int i10) {
        int width = getWidth();
        int height = getHeight();
        int iMax = Math.max(getPaddingLeft() + ((ViewGroup.MarginLayoutParams) fVar).leftMargin, Math.min(rect.left, ((width - getPaddingRight()) - i6) - ((ViewGroup.MarginLayoutParams) fVar).rightMargin));
        int iMax2 = Math.max(getPaddingTop() + ((ViewGroup.MarginLayoutParams) fVar).topMargin, Math.min(rect.top, ((height - getPaddingBottom()) - i10) - ((ViewGroup.MarginLayoutParams) fVar).bottomMargin));
        rect.set(iMax, iMax2, i6 + iMax, i10 + iMax2);
    }

    public final void i(View view) {
        ArrayList arrayList = (ArrayList) ((k) this.f1646h.f24861b).get(view);
        if (arrayList == null || arrayList.isEmpty()) {
            return;
        }
        for (int i6 = 0; i6 < arrayList.size(); i6++) {
            View view2 = (View) arrayList.get(i6);
            k0.c cVar = ((f) view2.getLayoutParams()).f15998a;
            if (cVar != null) {
                cVar.e(this, view2, view);
            }
        }
    }

    public final void j(View view, Rect rect, boolean z2) {
        if (view.isLayoutRequested() || view.getVisibility() == 8) {
            rect.setEmpty();
        } else if (z2) {
            l(rect, view);
        } else {
            rect.set(view.getLeft(), view.getTop(), view.getRight(), view.getBottom());
        }
    }

    public final List k(View view) {
        h0 h0Var = this.f1646h;
        int size = ((k) h0Var.f24861b).size();
        ArrayList arrayList = null;
        for (int i6 = 0; i6 < size; i6++) {
            ArrayList arrayList2 = (ArrayList) ((k) h0Var.f24861b).valueAt(i6);
            if (arrayList2 != null && arrayList2.contains(view)) {
                if (arrayList == null) {
                    arrayList = new ArrayList();
                }
                arrayList.add(((k) h0Var.f24861b).keyAt(i6));
            }
        }
        return arrayList == null ? Collections.emptyList() : arrayList;
    }

    public final void l(Rect rect, View view) {
        ThreadLocal threadLocal = j.f16019a;
        rect.set(0, 0, view.getWidth(), view.getHeight());
        ThreadLocal threadLocal2 = j.f16019a;
        Matrix matrix = (Matrix) threadLocal2.get();
        if (matrix == null) {
            matrix = new Matrix();
            threadLocal2.set(matrix);
        } else {
            matrix.reset();
        }
        j.a(this, view, matrix);
        ThreadLocal threadLocal3 = j.f16020b;
        RectF rectF = (RectF) threadLocal3.get();
        if (rectF == null) {
            rectF = new RectF();
            threadLocal3.set(rectF);
        }
        rectF.set(rect);
        matrix.mapRect(rectF);
        rect.set((int) (rectF.left + 0.5f), (int) (rectF.top + 0.5f), (int) (rectF.right + 0.5f), (int) (rectF.bottom + 0.5f));
    }

    public final int n(int i6) {
        int[] iArr = this.f1652n;
        if (iArr == null) {
            Log.e("CoordinatorLayout", "No keylines defined for " + this + " - attempted index lookup " + i6);
            return 0;
        }
        if (i6 >= 0 && i6 < iArr.length) {
            return iArr[i6];
        }
        Log.e("CoordinatorLayout", "Keyline index " + i6 + " out of range for " + this);
        return 0;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        w();
        if (this.f1659u) {
            if (this.f1658t == null) {
                this.f1658t = new g(0, this);
            }
            getViewTreeObserver().addOnPreDrawListener(this.f1658t);
        }
        if (this.f1660v == null) {
            WeakHashMap weakHashMap = y0.f25901a;
            if (k0.b(this)) {
                o0.c(this);
            }
        }
        this.f1651m = true;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        w();
        if (this.f1659u && this.f1658t != null) {
            getViewTreeObserver().removeOnPreDrawListener(this.f1658t);
        }
        View view = this.f1654p;
        if (view != null) {
            this.f1655q = view;
            onStopNestedScroll(view);
        }
        this.f1651m = false;
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (!this.w || this.f1661x == null) {
            return;
        }
        y1 y1Var = this.f1660v;
        int iD = y1Var != null ? y1Var.d() : 0;
        if (iD > 0) {
            this.f1661x.setBounds(0, 0, getWidth(), iD);
            this.f1661x.draw(canvas);
        }
    }

    @Override // android.view.ViewGroup
    public final boolean onInterceptTouchEvent(MotionEvent motionEvent) {
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            for (int childCount = getChildCount() - 1; childCount >= 0; childCount--) {
                KeyEvent.Callback childAt = getChildAt(childCount);
                if (childAt instanceof k0.a) {
                    k0.a aVar = (k0.a) childAt;
                    boolean z2 = motionEvent.getToolType(0) == 3;
                    if (this.f1656r != z2) {
                        this.f1656r = z2;
                        ((AppBarLayout) aVar).L = z2;
                    }
                }
            }
            w();
        }
        boolean zU = u(motionEvent, 0);
        if (actionMasked == 1 || actionMasked == 3) {
            this.f1653o = null;
            w();
        }
        return zU;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        k0.c cVar;
        WeakHashMap weakHashMap = y0.f25901a;
        int iD = l0.d(this);
        ArrayList arrayList = this.f1645e;
        int size = arrayList.size();
        for (int i13 = 0; i13 < size; i13++) {
            View view = (View) arrayList.get(i13);
            if (view.getVisibility() != 8 && ((cVar = ((f) view.getLayoutParams()).f15998a) == null || !cVar.i(this, view, iD))) {
                r(iD, view);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:75:0x016d  */
    /* JADX WARN: Code duplicated, block: B:78:0x0175  */
    /* JADX WARN: Code duplicated, block: B:81:0x019c  */
    @Override // android.view.View
    public final void onMeasure(int i6, int i10) {
        boolean z2;
        int i11;
        int i12;
        int iMax;
        int iMakeMeasureSpec;
        int iMakeMeasureSpec2;
        k0.c cVar;
        int i13;
        ArrayList arrayList;
        int i14;
        boolean z3;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        int i20;
        boolean z9;
        v();
        int childCount = getChildCount();
        int i21 = 0;
        int i22 = 0;
        while (true) {
            if (i22 >= childCount) {
                z2 = false;
                break;
            }
            View childAt = getChildAt(i22);
            h0 h0Var = this.f1646h;
            int size = ((k) h0Var.f24861b).size();
            int i23 = 0;
            while (true) {
                if (i23 < size) {
                    ArrayList arrayList2 = (ArrayList) ((k) h0Var.f24861b).valueAt(i23);
                    if (arrayList2 != null && arrayList2.contains(childAt)) {
                        z9 = true;
                        break;
                    }
                    i23++;
                } else {
                    z9 = false;
                    break;
                }
            }
            if (z9) {
                z2 = true;
                break;
            }
            i22++;
        }
        if (z2 != this.f1659u) {
            if (z2) {
                if (this.f1651m) {
                    if (this.f1658t == null) {
                        this.f1658t = new g(i21, this);
                    }
                    getViewTreeObserver().addOnPreDrawListener(this.f1658t);
                }
                this.f1659u = true;
            } else {
                if (this.f1651m && this.f1658t != null) {
                    getViewTreeObserver().removeOnPreDrawListener(this.f1658t);
                }
                this.f1659u = false;
            }
        }
        int paddingLeft = getPaddingLeft();
        int paddingTop = getPaddingTop();
        int paddingRight = getPaddingRight();
        int paddingBottom = getPaddingBottom();
        WeakHashMap weakHashMap = y0.f25901a;
        int iD = l0.d(this);
        boolean z10 = iD == 1;
        int mode = View.MeasureSpec.getMode(i6);
        int size2 = View.MeasureSpec.getSize(i6);
        int mode2 = View.MeasureSpec.getMode(i10);
        int size3 = View.MeasureSpec.getSize(i10);
        int i24 = paddingLeft + paddingRight;
        int i25 = paddingTop + paddingBottom;
        int suggestedMinimumWidth = getSuggestedMinimumWidth();
        int suggestedMinimumHeight = getSuggestedMinimumHeight();
        boolean z11 = this.f1660v != null && k0.b(this);
        ArrayList arrayList3 = this.f1645e;
        int size4 = arrayList3.size();
        int i26 = suggestedMinimumWidth;
        int i27 = suggestedMinimumHeight;
        int iCombineMeasuredStates = 0;
        int i28 = 0;
        while (i28 < size4) {
            View view = (View) arrayList3.get(i28);
            int i29 = iCombineMeasuredStates;
            if (view.getVisibility() == 8) {
                i13 = size4;
                arrayList = arrayList3;
                i16 = paddingLeft;
                i19 = paddingRight;
                i14 = iD;
                iCombineMeasuredStates = i29;
                z3 = false;
                i18 = i28;
            } else {
                f fVar = (f) view.getLayoutParams();
                int i30 = fVar.f16002e;
                if (i30 < 0 || mode == 0) {
                    i11 = i28;
                    i12 = i27;
                } else {
                    int iN = n(i30);
                    i11 = i28;
                    int i31 = fVar.f16000c;
                    if (i31 == 0) {
                        i31 = 8388661;
                    }
                    int absoluteGravity = Gravity.getAbsoluteGravity(i31, iD) & 7;
                    i12 = i27;
                    if ((absoluteGravity == 3 && !z10) || (absoluteGravity == 5 && z10)) {
                        iMax = Math.max(0, (size2 - paddingRight) - iN);
                    } else if ((absoluteGravity == 5 && !z10) || (absoluteGravity == 3 && z10)) {
                        iMax = Math.max(0, iN - paddingLeft);
                    }
                    if (z11 || k0.b(view)) {
                        iMakeMeasureSpec = i6;
                        iMakeMeasureSpec2 = i10;
                    } else {
                        int iC = this.f1660v.c() + this.f1660v.b();
                        int iA = this.f1660v.a() + this.f1660v.d();
                        iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(size2 - iC, mode);
                        iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(size3 - iA, mode2);
                    }
                    cVar = fVar.f15998a;
                    if (cVar != null) {
                        i18 = i11;
                        i16 = paddingLeft;
                        z3 = false;
                        i17 = i29;
                        int i32 = i12;
                        i19 = paddingRight;
                        i20 = i32;
                        i14 = iD;
                        i15 = i26;
                        i13 = size4;
                        arrayList = arrayList3;
                        if (!cVar.j(this, view, iMakeMeasureSpec, iMax, iMakeMeasureSpec2)) {
                        }
                        int iMax2 = Math.max(i15, view.getMeasuredWidth() + i24 + ((ViewGroup.MarginLayoutParams) fVar).leftMargin + ((ViewGroup.MarginLayoutParams) fVar).rightMargin);
                        int iMax3 = Math.max(i20, view.getMeasuredHeight() + i25 + ((ViewGroup.MarginLayoutParams) fVar).topMargin + ((ViewGroup.MarginLayoutParams) fVar).bottomMargin);
                        i26 = iMax2;
                        iCombineMeasuredStates = View.combineMeasuredStates(i17, view.getMeasuredState());
                        i27 = iMax3;
                    } else {
                        i13 = size4;
                        arrayList = arrayList3;
                        i14 = iD;
                        z3 = false;
                        i15 = i26;
                        int i33 = i11;
                        i16 = paddingLeft;
                        i17 = i29;
                        i18 = i33;
                        int i34 = i12;
                        i19 = paddingRight;
                        i20 = i34;
                    }
                    measureChildWithMargins(view, iMakeMeasureSpec, iMax, iMakeMeasureSpec2, 0);
                    int iMax4 = Math.max(i15, view.getMeasuredWidth() + i24 + ((ViewGroup.MarginLayoutParams) fVar).leftMargin + ((ViewGroup.MarginLayoutParams) fVar).rightMargin);
                    int iMax5 = Math.max(i20, view.getMeasuredHeight() + i25 + ((ViewGroup.MarginLayoutParams) fVar).topMargin + ((ViewGroup.MarginLayoutParams) fVar).bottomMargin);
                    i26 = iMax4;
                    iCombineMeasuredStates = View.combineMeasuredStates(i17, view.getMeasuredState());
                    i27 = iMax5;
                }
                iMax = 0;
                if (z11) {
                    iMakeMeasureSpec = i6;
                    iMakeMeasureSpec2 = i10;
                } else {
                    iMakeMeasureSpec = i6;
                    iMakeMeasureSpec2 = i10;
                }
                cVar = fVar.f15998a;
                if (cVar != null) {
                    i18 = i11;
                    i16 = paddingLeft;
                    z3 = false;
                    i17 = i29;
                    int i35 = i12;
                    i19 = paddingRight;
                    i20 = i35;
                    i14 = iD;
                    i15 = i26;
                    i13 = size4;
                    arrayList = arrayList3;
                    if (!cVar.j(this, view, iMakeMeasureSpec, iMax, iMakeMeasureSpec2)) {
                    }
                    int iMax6 = Math.max(i15, view.getMeasuredWidth() + i24 + ((ViewGroup.MarginLayoutParams) fVar).leftMargin + ((ViewGroup.MarginLayoutParams) fVar).rightMargin);
                    int iMax7 = Math.max(i20, view.getMeasuredHeight() + i25 + ((ViewGroup.MarginLayoutParams) fVar).topMargin + ((ViewGroup.MarginLayoutParams) fVar).bottomMargin);
                    i26 = iMax6;
                    iCombineMeasuredStates = View.combineMeasuredStates(i17, view.getMeasuredState());
                    i27 = iMax7;
                } else {
                    i13 = size4;
                    arrayList = arrayList3;
                    i14 = iD;
                    z3 = false;
                    i15 = i26;
                    int i36 = i11;
                    i16 = paddingLeft;
                    i17 = i29;
                    i18 = i36;
                    int i37 = i12;
                    i19 = paddingRight;
                    i20 = i37;
                }
                measureChildWithMargins(view, iMakeMeasureSpec, iMax, iMakeMeasureSpec2, 0);
                int iMax8 = Math.max(i15, view.getMeasuredWidth() + i24 + ((ViewGroup.MarginLayoutParams) fVar).leftMargin + ((ViewGroup.MarginLayoutParams) fVar).rightMargin);
                int iMax9 = Math.max(i20, view.getMeasuredHeight() + i25 + ((ViewGroup.MarginLayoutParams) fVar).topMargin + ((ViewGroup.MarginLayoutParams) fVar).bottomMargin);
                i26 = iMax8;
                iCombineMeasuredStates = View.combineMeasuredStates(i17, view.getMeasuredState());
                i27 = iMax9;
            }
            i28 = i18 + 1;
            paddingLeft = i16;
            paddingRight = i19;
            iD = i14;
            size4 = i13;
            arrayList3 = arrayList;
        }
        int i38 = iCombineMeasuredStates;
        setMeasuredDimension(View.resolveSizeAndState(i26, i6, (-16777216) & i38), View.resolveSizeAndState(i27, i10, i38 << 16));
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final boolean onNestedFling(View view, float f10, float f11, boolean z2) {
        int childCount = getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = getChildAt(i6);
            if (childAt.getVisibility() != 8) {
                f fVar = (f) childAt.getLayoutParams();
                if (fVar.a(0)) {
                    k0.c cVar = fVar.f15998a;
                }
            }
        }
        return false;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final boolean onNestedPreFling(View view, float f10, float f11) {
        k0.c cVar;
        int childCount = getChildCount();
        boolean zK = false;
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = getChildAt(i6);
            if (childAt.getVisibility() != 8) {
                f fVar = (f) childAt.getLayoutParams();
                if (fVar.a(0) && (cVar = fVar.f15998a) != null) {
                    zK |= cVar.k(childAt, view, f11);
                }
            }
        }
        return zK;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void onNestedPreScroll(View view, int i6, int i10, int[] iArr) {
        g(view, i6, i10, iArr, 0);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void onNestedScroll(View view, int i6, int i10, int i11, int i12) {
        d(view, i6, i10, i11, i12, 0);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void onNestedScrollAccepted(View view, View view2, int i6) {
        f(view, view2, i6, 0);
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        Parcelable parcelable2;
        if (!(parcelable instanceof h)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        h hVar = (h) parcelable;
        super.onRestoreInstanceState(hVar.f10140e);
        SparseArray sparseArray = hVar.f16017i;
        int childCount = getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = getChildAt(i6);
            int id2 = childAt.getId();
            k0.c cVar = o(childAt).f15998a;
            if (id2 != -1 && cVar != null && (parcelable2 = (Parcelable) sparseArray.get(id2)) != null) {
                cVar.o(childAt, parcelable2);
            }
        }
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        Parcelable parcelableP;
        h hVar = new h(super.onSaveInstanceState());
        SparseArray sparseArray = new SparseArray();
        int childCount = getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            View childAt = getChildAt(i6);
            int id2 = childAt.getId();
            k0.c cVar = ((f) childAt.getLayoutParams()).f15998a;
            if (id2 != -1 && cVar != null && (parcelableP = cVar.p(childAt)) != null) {
                sparseArray.append(id2, parcelableP);
            }
        }
        hVar.f16017i = sparseArray;
        return hVar;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final boolean onStartNestedScroll(View view, View view2, int i6) {
        return e(view, view2, i6, 0);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void onStopNestedScroll(View view) {
        b(0, view);
    }

    @Override // android.view.View
    public final boolean onTouchEvent(MotionEvent motionEvent) {
        boolean zU;
        int actionMasked = motionEvent.getActionMasked();
        View view = this.f1653o;
        boolean z2 = false;
        if (view != null) {
            k0.c cVar = ((f) view.getLayoutParams()).f15998a;
            zU = cVar != null ? cVar.s(this, this.f1653o, motionEvent) : false;
        } else {
            zU = u(motionEvent, 1);
            if (actionMasked != 0 && zU) {
                z2 = true;
            }
        }
        if (this.f1653o == null || actionMasked == 3) {
            zU |= super.onTouchEvent(motionEvent);
        } else if (z2) {
            MotionEvent motionEventObtain = MotionEvent.obtain(motionEvent);
            motionEventObtain.setAction(3);
            super.onTouchEvent(motionEventObtain);
            motionEventObtain.recycle();
        }
        if (actionMasked == 1 || actionMasked == 3) {
            this.f1653o = null;
            w();
        }
        return zU;
    }

    public final boolean p(int i6, View view, int i10) {
        e eVar = F;
        Rect rectA = a();
        l(rectA, view);
        try {
            return rectA.contains(i6, i10);
        } finally {
            rectA.setEmpty();
            eVar.b(rectA);
        }
    }

    /* JADX WARN: Code duplicated, block: B:33:0x00eb  */
    public final void q(int i6) {
        int i10;
        Rect rect;
        int i11;
        ArrayList arrayList;
        boolean zE;
        boolean z2;
        boolean z3;
        boolean z9;
        int width;
        int i12;
        int i13;
        int i14;
        int height;
        int i15;
        int i16;
        int i17;
        View view;
        e eVar;
        k0.c cVar;
        WeakHashMap weakHashMap = y0.f25901a;
        int iD = l0.d(this);
        ArrayList arrayList2 = this.f1645e;
        int size = arrayList2.size();
        Rect rectA = a();
        Rect rectA2 = a();
        Rect rectA3 = a();
        int i18 = i6;
        int i19 = 0;
        while (true) {
            e eVar2 = F;
            if (i19 >= size) {
                Rect rect2 = rectA3;
                rectA.setEmpty();
                eVar2.b(rectA);
                rectA2.setEmpty();
                eVar2.b(rectA2);
                rect2.setEmpty();
                eVar2.b(rect2);
                return;
            }
            View view2 = (View) arrayList2.get(i19);
            f fVar = (f) view2.getLayoutParams();
            if (i18 == 0 && view2.getVisibility() == 8) {
                arrayList = arrayList2;
                i11 = size;
                rect = rectA3;
                i10 = i19;
            } else {
                int i20 = 0;
                while (i20 < i19) {
                    if (fVar.f16009l == ((View) arrayList2.get(i20))) {
                        f fVar2 = (f) view2.getLayoutParams();
                        if (fVar2.f16008k != null) {
                            Rect rectA4 = a();
                            Rect rectA5 = a();
                            Rect rectA6 = a();
                            l(rectA4, fVar2.f16008k);
                            j(view2, rectA5, false);
                            int measuredWidth = view2.getMeasuredWidth();
                            int measuredHeight = view2.getMeasuredHeight();
                            view = view2;
                            eVar = eVar2;
                            m(iD, rectA4, rectA6, fVar2, measuredWidth, measuredHeight);
                            boolean z10 = (rectA6.left == rectA5.left && rectA6.top == rectA5.top) ? false : true;
                            h(r16, rectA6, measuredWidth, measuredHeight);
                            int i21 = rectA6.left - rectA5.left;
                            int i22 = rectA6.top - rectA5.top;
                            if (i21 != 0) {
                                WeakHashMap weakHashMap2 = y0.f25901a;
                                view.offsetLeftAndRight(i21);
                            }
                            if (i22 != 0) {
                                WeakHashMap weakHashMap3 = y0.f25901a;
                                view.offsetTopAndBottom(i22);
                            }
                            if (z10 && (cVar = r16.f15998a) != null) {
                                cVar.e(this, view, fVar2.f16008k);
                            }
                            rectA4.setEmpty();
                            eVar.b(rectA4);
                            rectA5.setEmpty();
                            eVar.b(rectA5);
                            rectA6.setEmpty();
                            eVar.b(rectA6);
                        } else {
                            view = view2;
                            eVar = eVar2;
                        }
                    } else {
                        view = view2;
                        eVar = eVar2;
                    }
                    i20++;
                    eVar2 = eVar;
                    view2 = view;
                    arrayList2 = arrayList2;
                    size = size;
                    i19 = i19;
                    fVar = fVar;
                    rectA3 = rectA3;
                }
                f fVar3 = fVar;
                ArrayList arrayList3 = arrayList2;
                int i23 = size;
                Rect rect3 = rectA3;
                i10 = i19;
                View view3 = view2;
                e0.f fVar4 = eVar2;
                j(view3, rectA2, true);
                if (fVar3.f16004g != 0 && !rectA2.isEmpty()) {
                    int absoluteGravity = Gravity.getAbsoluteGravity(fVar3.f16004g, iD);
                    int i24 = absoluteGravity & 112;
                    if (i24 == 48) {
                        rectA.top = Math.max(rectA.top, rectA2.bottom);
                    } else if (i24 == 80) {
                        rectA.bottom = Math.max(rectA.bottom, getHeight() - rectA2.top);
                    }
                    int i25 = absoluteGravity & 7;
                    if (i25 == 3) {
                        rectA.left = Math.max(rectA.left, rectA2.right);
                    } else if (i25 == 5) {
                        rectA.right = Math.max(rectA.right, getWidth() - rectA2.left);
                    }
                }
                if (fVar3.f16005h != 0 && view3.getVisibility() == 0) {
                    WeakHashMap weakHashMap4 = y0.f25901a;
                    if (n0.c(view3) && view3.getWidth() > 0 && view3.getHeight() > 0) {
                        f fVar5 = (f) view3.getLayoutParams();
                        k0.c cVar2 = fVar5.f15998a;
                        Rect rectA7 = a();
                        Rect rectA8 = a();
                        rectA8.set(view3.getLeft(), view3.getTop(), view3.getRight(), view3.getBottom());
                        if (cVar2 == null || !cVar2.b(view3, rectA7)) {
                            rectA7.set(rectA8);
                        } else if (!rectA8.contains(rectA7)) {
                            throw new IllegalArgumentException("Rect should be within the child's bounds. Rect:" + rectA7.toShortString() + " | Bounds:" + rectA8.toShortString());
                        }
                        rectA8.setEmpty();
                        fVar4.b(rectA8);
                        if (rectA7.isEmpty()) {
                            rectA7.setEmpty();
                            fVar4.b(rectA7);
                        } else {
                            int absoluteGravity2 = Gravity.getAbsoluteGravity(fVar5.f16005h, iD);
                            if ((absoluteGravity2 & 48) != 48 || (i16 = (rectA7.top - ((ViewGroup.MarginLayoutParams) fVar5).topMargin) - fVar5.f16007j) >= (i17 = rectA.top)) {
                                z2 = false;
                            } else {
                                y(i17 - i16, view3);
                                z2 = true;
                            }
                            if ((absoluteGravity2 & 80) == 80 && (height = ((getHeight() - rectA7.bottom) - ((ViewGroup.MarginLayoutParams) fVar5).bottomMargin) + fVar5.f16007j) < (i15 = rectA.bottom)) {
                                y(height - i15, view3);
                                z2 = true;
                            }
                            if (!z2) {
                                y(0, view3);
                            }
                            if ((absoluteGravity2 & 3) != 3 || (i13 = (rectA7.left - ((ViewGroup.MarginLayoutParams) fVar5).leftMargin) - fVar5.f16006i) >= (i14 = rectA.left)) {
                                z3 = false;
                            } else {
                                x(i14 - i13, view3);
                                z3 = true;
                            }
                            if ((absoluteGravity2 & 5) != 5 || (width = ((getWidth() - rectA7.right) - ((ViewGroup.MarginLayoutParams) fVar5).rightMargin) + fVar5.f16006i) >= (i12 = rectA.right)) {
                                z9 = z3;
                            } else {
                                x(width - i12, view3);
                                z9 = true;
                            }
                            if (!z9) {
                                x(0, view3);
                            }
                            rectA7.setEmpty();
                            fVar4.b(rectA7);
                        }
                    }
                }
                if (i6 != 2) {
                    rect = rect3;
                    rect.set(((f) view3.getLayoutParams()).f16014q);
                    if (rect.equals(rectA2)) {
                        arrayList = arrayList3;
                        i11 = i23;
                    } else {
                        ((f) view3.getLayoutParams()).f16014q.set(rectA2);
                    }
                    i18 = i6;
                } else {
                    rect = rect3;
                }
                int i26 = i10 + 1;
                i11 = i23;
                while (true) {
                    arrayList = arrayList3;
                    if (i26 >= i11) {
                        break;
                    }
                    View view4 = (View) arrayList.get(i26);
                    f fVar6 = (f) view4.getLayoutParams();
                    k0.c cVar3 = fVar6.f15998a;
                    if (cVar3 != null && cVar3.c(view4, view3)) {
                        if (i6 == 0 && fVar6.f16013p) {
                            fVar6.f16013p = false;
                        } else {
                            if (i6 != 2) {
                                zE = cVar3.e(this, view4, view3);
                            } else {
                                cVar3.f(this, view3);
                                zE = true;
                            }
                            if (i6 == 1) {
                                fVar6.f16013p = zE;
                            }
                        }
                    }
                    i26++;
                    arrayList3 = arrayList;
                }
                i18 = i6;
            }
            i19 = i10 + 1;
            rectA3 = rect;
            size = i11;
            arrayList2 = arrayList;
        }
    }

    public final void r(int i6, View view) {
        f fVar = (f) view.getLayoutParams();
        View view2 = fVar.f16008k;
        int i10 = 0;
        if (view2 == null && fVar.f16003f != -1) {
            throw new IllegalStateException("An anchor may not be changed after CoordinatorLayout measurement begins before layout is complete.");
        }
        e eVar = F;
        if (view2 != null) {
            Rect rectA = a();
            Rect rectA2 = a();
            try {
                l(rectA, view2);
                f fVar2 = (f) view.getLayoutParams();
                int measuredWidth = view.getMeasuredWidth();
                int measuredHeight = view.getMeasuredHeight();
                m(i6, rectA, rectA2, fVar2, measuredWidth, measuredHeight);
                h(fVar2, rectA2, measuredWidth, measuredHeight);
                view.layout(rectA2.left, rectA2.top, rectA2.right, rectA2.bottom);
                return;
            } finally {
                rectA.setEmpty();
                eVar.b(rectA);
                rectA2.setEmpty();
                eVar.b(rectA2);
            }
        }
        int i11 = fVar.f16002e;
        if (i11 < 0) {
            f fVar3 = (f) view.getLayoutParams();
            Rect rectA3 = a();
            rectA3.set(getPaddingLeft() + ((ViewGroup.MarginLayoutParams) fVar3).leftMargin, getPaddingTop() + ((ViewGroup.MarginLayoutParams) fVar3).topMargin, (getWidth() - getPaddingRight()) - ((ViewGroup.MarginLayoutParams) fVar3).rightMargin, (getHeight() - getPaddingBottom()) - ((ViewGroup.MarginLayoutParams) fVar3).bottomMargin);
            if (this.f1660v != null) {
                WeakHashMap weakHashMap = y0.f25901a;
                if (k0.b(this) && !k0.b(view)) {
                    rectA3.left = this.f1660v.b() + rectA3.left;
                    rectA3.top = this.f1660v.d() + rectA3.top;
                    rectA3.right -= this.f1660v.c();
                    rectA3.bottom -= this.f1660v.a();
                }
            }
            Rect rectA4 = a();
            int i12 = fVar3.f16000c;
            if ((i12 & 7) == 0) {
                i12 |= 8388611;
            }
            if ((i12 & 112) == 0) {
                i12 |= 48;
            }
            y0.h.b(i12, view.getMeasuredWidth(), view.getMeasuredHeight(), rectA3, rectA4, i6);
            view.layout(rectA4.left, rectA4.top, rectA4.right, rectA4.bottom);
            rectA3.setEmpty();
            eVar.b(rectA3);
            rectA4.setEmpty();
            eVar.b(rectA4);
            return;
        }
        f fVar4 = (f) view.getLayoutParams();
        int i13 = fVar4.f16000c;
        if (i13 == 0) {
            i13 = 8388661;
        }
        int absoluteGravity = Gravity.getAbsoluteGravity(i13, i6);
        int i14 = absoluteGravity & 7;
        int i15 = absoluteGravity & 112;
        int width = getWidth();
        int height = getHeight();
        int measuredWidth2 = view.getMeasuredWidth();
        int measuredHeight2 = view.getMeasuredHeight();
        if (i6 == 1) {
            i11 = width - i11;
        }
        int iN = n(i11) - measuredWidth2;
        if (i14 == 1) {
            iN += measuredWidth2 / 2;
        } else if (i14 == 5) {
            iN += measuredWidth2;
        }
        if (i15 == 16) {
            i10 = 0 + (measuredHeight2 / 2);
        } else if (i15 == 80) {
            i10 = measuredHeight2 + 0;
        }
        int iMax = Math.max(getPaddingLeft() + ((ViewGroup.MarginLayoutParams) fVar4).leftMargin, Math.min(iN, ((width - getPaddingRight()) - measuredWidth2) - ((ViewGroup.MarginLayoutParams) fVar4).rightMargin));
        int iMax2 = Math.max(getPaddingTop() + ((ViewGroup.MarginLayoutParams) fVar4).topMargin, Math.min(i10, ((height - getPaddingBottom()) - measuredHeight2) - ((ViewGroup.MarginLayoutParams) fVar4).bottomMargin));
        view.layout(iMax, iMax2, measuredWidth2 + iMax, measuredHeight2 + iMax2);
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final boolean requestChildRectangleOnScreen(View view, Rect rect, boolean z2) {
        k0.c cVar = ((f) view.getLayoutParams()).f15998a;
        if (cVar == null || !cVar.n(this, view, rect, z2)) {
            return super.requestChildRectangleOnScreen(view, rect, z2);
        }
        return true;
    }

    @Override // android.view.ViewGroup, android.view.ViewParent
    public final void requestDisallowInterceptTouchEvent(boolean z2) {
        super.requestDisallowInterceptTouchEvent(z2);
        if (!z2 || this.f1650l) {
            return;
        }
        if (this.f1653o == null) {
            int childCount = getChildCount();
            MotionEvent motionEventObtain = null;
            for (int i6 = 0; i6 < childCount; i6++) {
                View childAt = getChildAt(i6);
                k0.c cVar = ((f) childAt.getLayoutParams()).f15998a;
                if (cVar != null) {
                    if (motionEventObtain == null) {
                        long jUptimeMillis = SystemClock.uptimeMillis();
                        motionEventObtain = MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 3, 0.0f, 0.0f, 0);
                    }
                    cVar.h(this, childAt, motionEventObtain);
                }
            }
            if (motionEventObtain != null) {
                motionEventObtain.recycle();
            }
        }
        w();
        this.f1650l = true;
    }

    public final void s(View view, int i6, int i10, int i11) {
        measureChildWithMargins(view, i6, i10, i11, 0);
    }

    @Override // android.view.View
    public void setFitsSystemWindows(boolean z2) {
        super.setFitsSystemWindows(z2);
        z();
    }

    @Override // android.view.ViewGroup
    public void setOnHierarchyChangeListener(ViewGroup.OnHierarchyChangeListener onHierarchyChangeListener) {
        this.f1662y = onHierarchyChangeListener;
    }

    public void setStatusBarBackground(Drawable drawable) {
        Drawable drawable2 = this.f1661x;
        if (drawable2 != drawable) {
            if (drawable2 != null) {
                drawable2.setCallback(null);
            }
            Drawable drawableMutate = drawable != null ? drawable.mutate() : null;
            this.f1661x = drawableMutate;
            if (drawableMutate != null) {
                if (drawableMutate.isStateful()) {
                    this.f1661x.setState(getDrawableState());
                }
                Drawable drawable3 = this.f1661x;
                WeakHashMap weakHashMap = y0.f25901a;
                s0.c.b(drawable3, l0.d(this));
                this.f1661x.setVisible(getVisibility() == 0, false);
                this.f1661x.setCallback(this);
            }
            WeakHashMap weakHashMap2 = y0.f25901a;
            k0.k(this);
        }
    }

    public void setStatusBarBackgroundColor(int i6) {
        setStatusBarBackground(new ColorDrawable(i6));
    }

    public void setStatusBarBackgroundResource(int i6) {
        Drawable drawableB;
        if (i6 != 0) {
            Context context = getContext();
            Object obj = n0.g.f17990a;
            drawableB = o0.b.b(context, i6);
        } else {
            drawableB = null;
        }
        setStatusBarBackground(drawableB);
    }

    @Override // android.view.View
    public void setVisibility(int i6) {
        super.setVisibility(i6);
        boolean z2 = i6 == 0;
        Drawable drawable = this.f1661x;
        if (drawable == null || drawable.isVisible() == z2) {
            return;
        }
        this.f1661x.setVisible(z2, false);
    }

    public final boolean t(k0.c cVar, View view, MotionEvent motionEvent, int i6) {
        if (i6 == 0) {
            return cVar.h(this, view, motionEvent);
        }
        if (i6 == 1) {
            return cVar.s(this, view, motionEvent);
        }
        throw new IllegalArgumentException();
    }

    public final boolean u(MotionEvent motionEvent, int i6) {
        boolean z2;
        int actionMasked = motionEvent.getActionMasked();
        ArrayList arrayList = this.f1647i;
        arrayList.clear();
        boolean zIsChildrenDrawingOrderEnabled = isChildrenDrawingOrderEnabled();
        int childCount = getChildCount();
        for (int i10 = childCount - 1; i10 >= 0; i10--) {
            arrayList.add(getChildAt(zIsChildrenDrawingOrderEnabled ? getChildDrawingOrder(childCount, i10) : i10));
        }
        i iVar = E;
        if (iVar != null) {
            Collections.sort(arrayList, iVar);
        }
        int size = arrayList.size();
        MotionEvent motionEventObtain = null;
        boolean zT = false;
        boolean z3 = false;
        for (int i11 = 0; i11 < size; i11++) {
            View view = (View) arrayList.get(i11);
            f fVar = (f) view.getLayoutParams();
            k0.c cVar = fVar.f15998a;
            if (!(zT || z3) || actionMasked == 0) {
                if (!z3 && !zT && cVar != null && (zT = t(cVar, view, motionEvent, i6))) {
                    this.f1653o = view;
                    if (actionMasked != 3 && actionMasked != 1) {
                        for (int i12 = 0; i12 < i11; i12++) {
                            View view2 = (View) arrayList.get(i12);
                            k0.c cVar2 = ((f) view2.getLayoutParams()).f15998a;
                            if (cVar2 != null) {
                                if (motionEventObtain == null) {
                                    motionEventObtain = MotionEvent.obtain(motionEvent);
                                    motionEventObtain.setAction(3);
                                }
                                t(cVar2, view2, motionEventObtain, i6);
                            }
                        }
                    }
                }
                if (fVar.f15998a == null) {
                    fVar.f16010m = false;
                }
                boolean z9 = fVar.f16010m;
                if (z9) {
                    z2 = true;
                } else {
                    z2 = z9 | false;
                    fVar.f16010m = z2;
                }
                z3 = z2 && !z9;
                if (z2 && !z3) {
                    break;
                }
            } else if (cVar != null) {
                if (motionEventObtain == null) {
                    motionEventObtain = MotionEvent.obtain(motionEvent);
                    motionEventObtain.setAction(3);
                }
                t(cVar, view, motionEventObtain, i6);
            }
        }
        arrayList.clear();
        if (motionEventObtain != null) {
            motionEventObtain.recycle();
        }
        return zT;
    }

    /* JADX WARN: Code duplicated, block: B:111:0x0093 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:31:0x007e  */
    /* JADX WARN: Code duplicated, block: B:33:0x0086 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:34:0x0088  */
    /* JADX WARN: Code duplicated, block: B:36:0x008e  */
    /* JADX WARN: Code duplicated, block: B:39:0x009b  */
    /*  JADX ERROR: JadxRuntimeException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Not found exit edge by exit block: B:40:0x009f
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.checkLoopExits(LoopRegionMaker.java:272)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.makeLoopRegion(LoopRegionMaker.java:237)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.process(LoopRegionMaker.java:80)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:92)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.IfRegionMaker.process(IfRegionMaker.java:117)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:109)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.IfRegionMaker.process(IfRegionMaker.java:111)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:109)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.IfRegionMaker.process(IfRegionMaker.java:111)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:109)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.IfRegionMaker.process(IfRegionMaker.java:117)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:109)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.IfRegionMaker.process(IfRegionMaker.java:117)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:109)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.LoopRegionMaker.process(LoopRegionMaker.java:162)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.traverse(RegionMaker.java:92)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeRegion(RegionMaker.java:69)
        	at jadx.core.dex.visitors.regions.maker.RegionMaker.makeMthRegion(RegionMaker.java:49)
        	at jadx.core.dex.visitors.regions.RegionMakerVisitor.visit(RegionMakerVisitor.java:25)
        */
    public final void v() {
        /*
            Method dump skipped, instruction units count: 487
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: androidx.coordinatorlayout.widget.CoordinatorLayout.v():void");
    }

    @Override // android.view.View
    public final boolean verifyDrawable(Drawable drawable) {
        return super.verifyDrawable(drawable) || drawable == this.f1661x;
    }

    public final void w() {
        View view = this.f1653o;
        if (view != null) {
            k0.c cVar = ((f) view.getLayoutParams()).f15998a;
            if (cVar != null) {
                long jUptimeMillis = SystemClock.uptimeMillis();
                MotionEvent motionEventObtain = MotionEvent.obtain(jUptimeMillis, jUptimeMillis, 3, 0.0f, 0.0f, 0);
                cVar.s(this, this.f1653o, motionEventObtain);
                motionEventObtain.recycle();
            }
            this.f1653o = null;
        }
        int childCount = getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            ((f) getChildAt(i6).getLayoutParams()).f16010m = false;
        }
        this.f1650l = false;
    }

    public final void z() {
        WeakHashMap weakHashMap = y0.f25901a;
        if (!k0.b(this)) {
            q0.u(this, null);
            return;
        }
        if (this.f1663z == null) {
            this.f1663z = new c(6, this);
        }
        q0.u(this, this.f1663z);
        setSystemUiVisibility(1280);
    }

    @Override // android.view.ViewGroup
    public final ViewGroup.LayoutParams generateLayoutParams(ViewGroup.LayoutParams layoutParams) {
        if (layoutParams instanceof f) {
            return new f((f) layoutParams);
        }
        return layoutParams instanceof ViewGroup.MarginLayoutParams ? new f((ViewGroup.MarginLayoutParams) layoutParams) : new f(layoutParams);
    }
}
