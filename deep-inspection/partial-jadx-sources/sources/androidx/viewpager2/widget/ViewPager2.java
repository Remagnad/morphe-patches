package androidx.viewpager2.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.SparseArray;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityNodeInfo;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.t1;
import androidx.recyclerview.widget.x1;
import com.honeyspace.transition.data.AppTransitionParams;
import java.util.List;
import java.util.WeakHashMap;
import v3.a;
import w3.b;
import w3.c;
import w3.d;
import w3.e;
import w3.f;
import w3.g;
import w3.h;
import w3.j;
import w3.l;
import w3.m;
import w3.n;
import w3.o;
import w3.p;
import w3.q;
import y0.l0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class ViewPager2 extends ViewGroup {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Rect f3598e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Rect f3599h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final g f3600i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f3601j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f3602k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final f f3603l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public j f3604m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f3605n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Parcelable f3606o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public o f3607p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public n f3608q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public e f3609r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public g f3610s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public b f3611t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public c f3612u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public t1 f3613v;
    public boolean w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f3614x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f3615y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public l f3616z;

    public ViewPager2(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f3598e = new Rect();
        this.f3599h = new Rect();
        g gVar = new g();
        this.f3600i = gVar;
        int i6 = 0;
        this.f3602k = false;
        this.f3603l = new f(i6, this);
        this.f3605n = -1;
        this.f3613v = null;
        this.w = false;
        int i10 = 1;
        this.f3614x = true;
        this.f3615y = -1;
        this.f3616z = new l(this);
        o oVar = new o(this, context);
        this.f3607p = oVar;
        WeakHashMap weakHashMap = y0.f25901a;
        oVar.setId(l0.a());
        this.f3607p.setDescendantFocusability(AppTransitionParams.TransitionParams.FLAG_WIDGET_BACKGROUND);
        j jVar = new j(this);
        this.f3604m = jVar;
        this.f3607p.setLayoutManager(jVar);
        this.f3607p.setScrollingTouchSlop(1);
        int[] iArr = a.f24215a;
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, iArr);
        saveAttributeDataForStyleable(context, iArr, attributeSet, typedArrayObtainStyledAttributes, 0, 0);
        try {
            setOrientation(typedArrayObtainStyledAttributes.getInt(0, 0));
            typedArrayObtainStyledAttributes.recycle();
            this.f3607p.setLayoutParams(new ViewGroup.LayoutParams(-1, -1));
            this.f3607p.addOnChildAttachStateChangeListener(new h());
            e eVar = new e(this);
            this.f3609r = eVar;
            this.f3611t = new b(this, eVar, this.f3607p);
            n nVar = new n(this);
            this.f3608q = nVar;
            nVar.a(this.f3607p);
            this.f3607p.addOnScrollListener(this.f3609r);
            g gVar2 = new g();
            this.f3610s = gVar2;
            this.f3609r.f24637a = gVar2;
            g gVar3 = new g(this, i6);
            g gVar4 = new g(this, i10);
            ((List) gVar2.f24653b).add(gVar3);
            ((List) this.f3610s.f24653b).add(gVar4);
            this.f3616z.s(this.f3607p);
            ((List) this.f3610s.f24653b).add(gVar);
            c cVar = new c(this.f3604m);
            this.f3612u = cVar;
            ((List) this.f3610s.f24653b).add(cVar);
            o oVar2 = this.f3607p;
            attachViewToParent(oVar2, 0, oVar2.getLayoutParams());
        } catch (Throwable th2) {
            typedArrayObtainStyledAttributes.recycle();
            throw th2;
        }
    }

    public final void a() {
        k1 adapter;
        if (this.f3605n == -1 || (adapter = getAdapter()) == null) {
            return;
        }
        if (this.f3606o != null) {
            this.f3606o = null;
        }
        int iMax = Math.max(0, Math.min(this.f3605n, adapter.getItemCount() - 1));
        this.f3601j = iMax;
        this.f3605n = -1;
        this.f3607p.scrollToPosition(iMax);
        this.f3616z.w();
    }

    public final void b(int i6, boolean z2) {
        if (this.f3611t.f24624b.f24649m) {
            throw new IllegalStateException("Cannot change current item when ViewPager2 is fake dragging");
        }
        c(i6, z2);
    }

    public final void c(int i6, boolean z2) {
        k1 adapter = getAdapter();
        if (adapter == null) {
            if (this.f3605n != -1) {
                this.f3605n = Math.max(i6, 0);
                return;
            }
            return;
        }
        if (adapter.getItemCount() <= 0) {
            return;
        }
        int iMin = Math.min(Math.max(i6, 0), adapter.getItemCount() - 1);
        int i10 = this.f3601j;
        if (iMin == i10) {
            if (this.f3609r.f24642f == 0) {
                return;
            }
        }
        if (iMin == i10 && z2) {
            return;
        }
        double d3 = i10;
        this.f3601j = iMin;
        this.f3616z.w();
        e eVar = this.f3609r;
        if (!(eVar.f24642f == 0)) {
            eVar.g();
            d dVar = eVar.f24643g;
            d3 = ((double) dVar.f24634a) + ((double) dVar.f24635b);
        }
        e eVar2 = this.f3609r;
        eVar2.getClass();
        eVar2.f24641e = z2 ? 2 : 3;
        eVar2.f24649m = false;
        boolean z3 = eVar2.f24645i != iMin;
        eVar2.f24645i = iMin;
        eVar2.d(2);
        if (z3) {
            eVar2.c(iMin);
        }
        if (!z2) {
            this.f3607p.scrollToPosition(iMin);
            return;
        }
        double d5 = iMin;
        if (Math.abs(d5 - d3) <= 3.0d) {
            this.f3607p.smoothScrollToPosition(iMin);
            return;
        }
        this.f3607p.scrollToPosition(d5 > d3 ? iMin - 3 : iMin + 3);
        o oVar = this.f3607p;
        oVar.post(new q(oVar, iMin));
    }

    @Override // android.view.View
    public final boolean canScrollHorizontally(int i6) {
        return this.f3607p.canScrollHorizontally(i6);
    }

    @Override // android.view.View
    public final boolean canScrollVertically(int i6) {
        return this.f3607p.canScrollVertically(i6);
    }

    public final void d() {
        n nVar = this.f3608q;
        if (nVar == null) {
            throw new IllegalStateException("Design assumption violated.");
        }
        View viewE = nVar.e(this.f3604m);
        if (viewE == null) {
            return;
        }
        this.f3604m.getClass();
        int iK = x1.K(viewE);
        if (iK != this.f3601j && getScrollState() == 0) {
            this.f3610s.c(iK);
        }
        this.f3602k = false;
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void dispatchRestoreInstanceState(SparseArray sparseArray) {
        Parcelable parcelable = (Parcelable) sparseArray.get(getId());
        if (parcelable instanceof p) {
            int i6 = ((p) parcelable).f24660e;
            sparseArray.put(this.f3607p.getId(), (Parcelable) sparseArray.get(i6));
            sparseArray.remove(i6);
        }
        super.dispatchRestoreInstanceState(sparseArray);
        a();
    }

    @Override // android.view.ViewGroup, android.view.View
    public CharSequence getAccessibilityClassName() {
        this.f3616z.getClass();
        this.f3616z.getClass();
        return "androidx.viewpager.widget.ViewPager";
    }

    public k1 getAdapter() {
        return this.f3607p.getAdapter();
    }

    public int getCurrentItem() {
        return this.f3601j;
    }

    public int getItemDecorationCount() {
        return this.f3607p.getItemDecorationCount();
    }

    public int getOffscreenPageLimit() {
        return this.f3615y;
    }

    public int getOrientation() {
        return this.f3604m.f3090v;
    }

    public int getPageSize() {
        int height;
        int paddingBottom;
        o oVar = this.f3607p;
        if (getOrientation() == 0) {
            height = oVar.getWidth() - oVar.getPaddingLeft();
            paddingBottom = oVar.getPaddingRight();
        } else {
            height = oVar.getHeight() - oVar.getPaddingTop();
            paddingBottom = oVar.getPaddingBottom();
        }
        return height - paddingBottom;
    }

    public int getScrollState() {
        return this.f3609r.f24642f;
    }

    @Override // android.view.View
    public final void onInitializeAccessibilityNodeInfo(AccessibilityNodeInfo accessibilityNodeInfo) {
        super.onInitializeAccessibilityNodeInfo(accessibilityNodeInfo);
        this.f3616z.t(accessibilityNodeInfo);
    }

    @Override // android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z2, int i6, int i10, int i11, int i12) {
        int measuredWidth = this.f3607p.getMeasuredWidth();
        int measuredHeight = this.f3607p.getMeasuredHeight();
        int paddingLeft = getPaddingLeft();
        Rect rect = this.f3598e;
        rect.left = paddingLeft;
        rect.right = (i11 - i6) - getPaddingRight();
        rect.top = getPaddingTop();
        rect.bottom = (i12 - i10) - getPaddingBottom();
        Rect rect2 = this.f3599h;
        Gravity.apply(8388659, measuredWidth, measuredHeight, rect, rect2);
        this.f3607p.layout(rect2.left, rect2.top, rect2.right, rect2.bottom);
        if (this.f3602k) {
            d();
        }
    }

    @Override // android.view.View
    public final void onMeasure(int i6, int i10) {
        measureChild(this.f3607p, i6, i10);
        int measuredWidth = this.f3607p.getMeasuredWidth();
        int measuredHeight = this.f3607p.getMeasuredHeight();
        int measuredState = this.f3607p.getMeasuredState();
        int paddingRight = getPaddingRight() + getPaddingLeft() + measuredWidth;
        int paddingBottom = getPaddingBottom() + getPaddingTop() + measuredHeight;
        setMeasuredDimension(View.resolveSizeAndState(Math.max(paddingRight, getSuggestedMinimumWidth()), i6, measuredState), View.resolveSizeAndState(Math.max(paddingBottom, getSuggestedMinimumHeight()), i10, measuredState << 16));
    }

    @Override // android.view.View
    public final void onRestoreInstanceState(Parcelable parcelable) {
        if (!(parcelable instanceof p)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        p pVar = (p) parcelable;
        super.onRestoreInstanceState(pVar.getSuperState());
        this.f3605n = pVar.f24661h;
        this.f3606o = pVar.f24662i;
    }

    @Override // android.view.View
    public final Parcelable onSaveInstanceState() {
        p pVar = new p(super.onSaveInstanceState());
        pVar.f24660e = this.f3607p.getId();
        int i6 = this.f3605n;
        if (i6 == -1) {
            i6 = this.f3601j;
        }
        pVar.f24661h = i6;
        Parcelable parcelable = this.f3606o;
        if (parcelable != null) {
            pVar.f24662i = parcelable;
        } else {
            this.f3607p.getAdapter();
        }
        return pVar;
    }

    @Override // android.view.ViewGroup
    public final void onViewAdded(View view) {
        throw new IllegalStateException("ViewPager2 does not support direct child views");
    }

    @Override // android.view.View
    public final boolean performAccessibilityAction(int i6, Bundle bundle) {
        this.f3616z.getClass();
        if (!(i6 == 8192 || i6 == 4096)) {
            return super.performAccessibilityAction(i6, bundle);
        }
        this.f3616z.u(i6, bundle);
        return true;
    }

    public void setAdapter(k1 k1Var) {
        k1 adapter = this.f3607p.getAdapter();
        this.f3616z.p(adapter);
        f fVar = this.f3603l;
        if (adapter != null) {
            adapter.unregisterAdapterDataObserver(fVar);
        }
        this.f3607p.setAdapter(k1Var);
        this.f3601j = 0;
        a();
        this.f3616z.n(k1Var);
        if (k1Var != null) {
            k1Var.registerAdapterDataObserver(fVar);
        }
    }

    public void setCurrentItem(int i6) {
        b(i6, true);
    }

    @Override // android.view.View
    public void setLayoutDirection(int i6) {
        super.setLayoutDirection(i6);
        this.f3616z.w();
    }

    public void setOffscreenPageLimit(int i6) {
        if (i6 < 1 && i6 != -1) {
            throw new IllegalArgumentException("Offscreen page limit must be OFFSCREEN_PAGE_LIMIT_DEFAULT or a number > 0");
        }
        this.f3615y = i6;
        this.f3607p.requestLayout();
    }

    public void setOrientation(int i6) {
        this.f3604m.l1(i6);
        this.f3616z.w();
    }

    public void setPageTransformer(m mVar) {
        if (mVar != null) {
            if (!this.w) {
                this.f3613v = this.f3607p.getItemAnimator();
                this.w = true;
            }
            this.f3607p.setItemAnimator(null);
        } else if (this.w) {
            this.f3607p.setItemAnimator(this.f3613v);
            this.f3613v = null;
            this.w = false;
        }
        c cVar = this.f3612u;
        if (mVar == ((m) cVar.f24633c)) {
            return;
        }
        cVar.f24633c = mVar;
        if (mVar == null) {
            return;
        }
        e eVar = this.f3609r;
        eVar.g();
        d dVar = eVar.f24643g;
        double d3 = ((double) dVar.f24634a) + ((double) dVar.f24635b);
        int i6 = (int) d3;
        float f10 = (float) (d3 - ((double) i6));
        this.f3612u.b(i6, f10, Math.round(getPageSize() * f10));
    }

    public void setUserInputEnabled(boolean z2) {
        this.f3614x = z2;
        this.f3616z.w();
    }
}
