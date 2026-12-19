package androidx.recyclerview.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Matrix;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityNodeInfo;
import com.honeyspace.transition.data.AppTransitionParams;
import java.util.ArrayList;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public abstract class x1 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public j f3503e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public RecyclerView f3504h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final android.support.v4.media.n f3505i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final android.support.v4.media.n f3506j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public u0 f3507k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f3508l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f3509m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final boolean f3510n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final boolean f3511o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f3512p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f3513q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f3514r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f3515s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f3516t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f3517u;

    public x1() {
        v1 v1Var = new v1(this, 0);
        v1 v1Var2 = new v1(this, 1);
        this.f3505i = new android.support.v4.media.n(v1Var);
        this.f3506j = new android.support.v4.media.n(v1Var2);
        this.f3508l = false;
        this.f3509m = false;
        this.f3510n = true;
        this.f3511o = true;
    }

    /* JADX WARN: Code duplicated, block: B:12:0x001c  */
    /* JADX WARN: Code duplicated, block: B:14:0x0020  */
    /* JADX WARN: Code duplicated, block: B:21:0x002f  */
    public static int B(int i6, int i10, int i11, int i12, boolean z2) {
        int iMax = Math.max(0, i6 - i11);
        if (z2) {
            if (i12 >= 0) {
                i10 = 1073741824;
            } else if (i12 != -1 || (i10 != Integer.MIN_VALUE && (i10 == 0 || i10 != 1073741824))) {
                i10 = 0;
                i12 = 0;
            } else {
                i12 = iMax;
            }
        } else if (i12 >= 0) {
            i10 = 1073741824;
        } else if (i12 == -1) {
            i12 = iMax;
        } else if (i12 != -2) {
            i10 = 0;
            i12 = 0;
        } else if (i10 == Integer.MIN_VALUE || i10 == 1073741824) {
            i12 = iMax;
            i10 = Integer.MIN_VALUE;
        } else {
            i12 = iMax;
            i10 = 0;
        }
        return View.MeasureSpec.makeMeasureSpec(i12, i10);
    }

    public static int F(View view) {
        return ((y1) view.getLayoutParams()).f3553h.left;
    }

    public static int K(View view) {
        return ((y1) view.getLayoutParams()).a();
    }

    public static w1 L(Context context, AttributeSet attributeSet, int i6, int i10) {
        w1 w1Var = new w1();
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, u2.a.f23490b, i6, i10);
        w1Var.f3494a = typedArrayObtainStyledAttributes.getInt(0, 1);
        w1Var.f3495b = typedArrayObtainStyledAttributes.getInt(10, 1);
        w1Var.f3496c = typedArrayObtainStyledAttributes.getBoolean(9, false);
        w1Var.f3497d = typedArrayObtainStyledAttributes.getBoolean(11, false);
        typedArrayObtainStyledAttributes.recycle();
        return w1Var;
    }

    public static int M(View view) {
        return ((y1) view.getLayoutParams()).f3553h.right;
    }

    public static int O(View view) {
        return ((y1) view.getLayoutParams()).f3553h.top;
    }

    public static boolean R(int i6, int i10, int i11) {
        int mode = View.MeasureSpec.getMode(i10);
        int size = View.MeasureSpec.getSize(i10);
        if (i11 > 0 && i6 != i11) {
            return false;
        }
        if (mode == Integer.MIN_VALUE) {
            return size >= i6;
        }
        if (mode != 0) {
            return mode == 1073741824 && size == i6;
        }
        return true;
    }

    public static void S(View view, int i6, int i10, int i11, int i12) {
        y1 y1Var = (y1) view.getLayoutParams();
        Rect rect = y1Var.f3553h;
        view.layout(i6 + rect.left + ((ViewGroup.MarginLayoutParams) y1Var).leftMargin, i10 + rect.top + ((ViewGroup.MarginLayoutParams) y1Var).topMargin, (i11 - rect.right) - ((ViewGroup.MarginLayoutParams) y1Var).rightMargin, (i12 - rect.bottom) - ((ViewGroup.MarginLayoutParams) y1Var).bottomMargin);
    }

    public static int k(int i6, int i10, int i11) {
        int mode = View.MeasureSpec.getMode(i6);
        int size = View.MeasureSpec.getSize(i6);
        if (mode != Integer.MIN_VALUE) {
            return mode != 1073741824 ? Math.max(i10, i11) : size;
        }
        return Math.min(size, Math.max(i10, i11));
    }

    public static int y(View view) {
        return ((y1) view.getLayoutParams()).f3553h.bottom;
    }

    public final int A() {
        j jVar = this.f3503e;
        if (jVar != null) {
            return jVar.e();
        }
        return 0;
    }

    public void A0(Rect rect, int i6, int i10) {
        int I = I() + H() + rect.width();
        int iG = G() + J() + rect.height();
        RecyclerView recyclerView = this.f3504h;
        WeakHashMap weakHashMap = y0.y0.f25901a;
        this.f3504h.setMeasuredDimension(k(i6, I, y0.k0.e(recyclerView)), k(i10, iG, y0.k0.d(this.f3504h)));
    }

    public final void B0(int i6, int i10) {
        int iA = A();
        if (iA == 0) {
            this.f3504h.defaultOnMeasure(i6, i10);
            return;
        }
        int i11 = Integer.MIN_VALUE;
        int i12 = Integer.MAX_VALUE;
        int i13 = Integer.MIN_VALUE;
        int i14 = Integer.MAX_VALUE;
        for (int i15 = 0; i15 < iA; i15++) {
            View viewZ = z(i15);
            Rect rect = this.f3504h.mTempRect;
            RecyclerView.getDecoratedBoundsWithMarginsInt(viewZ, rect);
            int i16 = rect.left;
            if (i16 < i14) {
                i14 = i16;
            }
            int i17 = rect.right;
            if (i17 > i11) {
                i11 = i17;
            }
            int i18 = rect.top;
            if (i18 < i12) {
                i12 = i18;
            }
            int i19 = rect.bottom;
            if (i19 > i13) {
                i13 = i19;
            }
        }
        this.f3504h.mTempRect.set(i14, i12, i11, i13);
        A0(this.f3504h.mTempRect, i6, i10);
    }

    public int C(f2 f2Var, p2 p2Var) {
        RecyclerView recyclerView = this.f3504h;
        if (recyclerView == null || recyclerView.mAdapter == null || !h()) {
            return 1;
        }
        return this.f3504h.mAdapter.getItemCount();
    }

    public final void C0(RecyclerView recyclerView) {
        if (recyclerView == null) {
            this.f3504h = null;
            this.f3503e = null;
            this.f3516t = 0;
            this.f3517u = 0;
        } else {
            this.f3504h = recyclerView;
            this.f3503e = recyclerView.mChildHelper;
            this.f3516t = recyclerView.getWidth();
            this.f3517u = recyclerView.getHeight();
        }
        this.f3514r = 1073741824;
        this.f3515s = 1073741824;
    }

    public final int D() {
        RecyclerView recyclerView = this.f3504h;
        k1 adapter = recyclerView != null ? recyclerView.getAdapter() : null;
        if (adapter != null) {
            return adapter.getItemCount();
        }
        return 0;
    }

    public final boolean D0(View view, int i6, int i10, y1 y1Var) {
        return (!view.isLayoutRequested() && this.f3510n && R(view.getWidth(), i6, ((ViewGroup.MarginLayoutParams) y1Var).width) && R(view.getHeight(), i10, ((ViewGroup.MarginLayoutParams) y1Var).height)) ? false : true;
    }

    public final int E() {
        RecyclerView recyclerView = this.f3504h;
        WeakHashMap weakHashMap = y0.y0.f25901a;
        return y0.l0.d(recyclerView);
    }

    public boolean E0() {
        return false;
    }

    public final boolean F0(View view, int i6, int i10, y1 y1Var) {
        return (this.f3510n && R(view.getMeasuredWidth(), i6, ((ViewGroup.MarginLayoutParams) y1Var).width) && R(view.getMeasuredHeight(), i10, ((ViewGroup.MarginLayoutParams) y1Var).height)) ? false : true;
    }

    public final int G() {
        RecyclerView recyclerView = this.f3504h;
        if (recyclerView != null) {
            return recyclerView.getPaddingBottom();
        }
        return 0;
    }

    public abstract void G0(RecyclerView recyclerView, p2 p2Var, int i6);

    public final int H() {
        RecyclerView recyclerView = this.f3504h;
        if (recyclerView != null) {
            return recyclerView.getPaddingLeft();
        }
        return 0;
    }

    public final void H0(u0 u0Var) {
        u0 u0Var2 = this.f3507k;
        if (u0Var2 != null && u0Var != u0Var2 && u0Var2.f3465e) {
            u0Var2.l();
        }
        this.f3507k = u0Var;
        RecyclerView recyclerView = this.f3504h;
        s2 s2Var = recyclerView.mViewFlinger;
        s2Var.f3445m.removeCallbacks(s2Var);
        s2Var.f3441i.abortAnimation();
        if (u0Var.f3468h) {
            Log.w("SeslRecyclerView", "An instance of " + u0Var.getClass().getSimpleName() + " was started more than once. Each instance of" + u0Var.getClass().getSimpleName() + " is intended to only be used once. You should create a new instance for each use.");
        }
        u0Var.f3462b = recyclerView;
        u0Var.f3463c = this;
        int i6 = u0Var.f3461a;
        if (i6 == -1) {
            throw new IllegalArgumentException("Invalid target position");
        }
        recyclerView.mState.f3363a = i6;
        u0Var.f3465e = true;
        u0Var.f3464d = true;
        u0Var.f3466f = recyclerView.mLayout.u(i6);
        u0Var.f3462b.mViewFlinger.b();
        u0Var.f3468h = true;
    }

    public final int I() {
        RecyclerView recyclerView = this.f3504h;
        if (recyclerView != null) {
            return recyclerView.getPaddingRight();
        }
        return 0;
    }

    public boolean I0() {
        return false;
    }

    public final int J() {
        RecyclerView recyclerView = this.f3504h;
        if (recyclerView != null) {
            return recyclerView.getPaddingTop();
        }
        return 0;
    }

    public int N(f2 f2Var, p2 p2Var) {
        k1 k1Var;
        RecyclerView recyclerView = this.f3504h;
        if (recyclerView == null || (k1Var = recyclerView.mAdapter) == null) {
            return 1;
        }
        if (k1Var.seslUseCustomAccessibilityPosition()) {
            if (i()) {
                return this.f3504h.mAdapter.seslGetAccessibilityItemCount();
            }
            return 1;
        }
        if (i()) {
            return this.f3504h.mAdapter.getItemCount();
        }
        return 1;
    }

    public final void P(View view, Rect rect) {
        Matrix matrix;
        Rect rect2 = ((y1) view.getLayoutParams()).f3553h;
        rect.set(-rect2.left, -rect2.top, view.getWidth() + rect2.right, view.getHeight() + rect2.bottom);
        if (this.f3504h != null && (matrix = view.getMatrix()) != null && !matrix.isIdentity()) {
            RectF rectF = this.f3504h.mTempRectF;
            rectF.set(rect);
            matrix.mapRect(rectF);
            rect.set((int) Math.floor(rectF.left), (int) Math.floor(rectF.top), (int) Math.ceil(rectF.right), (int) Math.ceil(rectF.bottom));
        }
        rect.offset(view.getLeft(), view.getTop());
    }

    public boolean Q() {
        return false;
    }

    public void T(int i6) {
        RecyclerView recyclerView = this.f3504h;
        if (recyclerView != null) {
            recyclerView.offsetChildrenHorizontal(i6);
        }
    }

    public void U(int i6) {
        RecyclerView recyclerView = this.f3504h;
        if (recyclerView != null) {
            recyclerView.offsetChildrenVertical(i6);
        }
    }

    public void V() {
    }

    public void W(RecyclerView recyclerView) {
    }

    public void X(RecyclerView recyclerView) {
    }

    public View Y(View view, int i6, f2 f2Var, p2 p2Var) {
        return null;
    }

    public void Z(AccessibilityEvent accessibilityEvent) {
        RecyclerView recyclerView = this.f3504h;
        f2 f2Var = recyclerView.mRecycler;
        p2 p2Var = recyclerView.mState;
        if (recyclerView == null || accessibilityEvent == null) {
            return;
        }
        boolean z2 = true;
        if (!recyclerView.canScrollVertically(1) && !this.f3504h.canScrollVertically(-1) && !this.f3504h.canScrollHorizontally(-1) && !this.f3504h.canScrollHorizontally(1)) {
            z2 = false;
        }
        accessibilityEvent.setScrollable(z2);
        k1 k1Var = this.f3504h.mAdapter;
        if (k1Var != null) {
            if (k1Var.seslUseCustomAccessibilityPosition()) {
                accessibilityEvent.setItemCount(this.f3504h.mAdapter.seslGetAccessibilityItemCount());
            } else {
                accessibilityEvent.setItemCount(this.f3504h.mAdapter.getItemCount());
            }
        }
    }

    public void a0(f2 f2Var, p2 p2Var, z0.g gVar) {
        if (this.f3504h.canScrollVertically(-1) || this.f3504h.canScrollHorizontally(-1)) {
            gVar.a(AppTransitionParams.TransitionParams.FLAG_CROP);
            gVar.l(true);
        }
        if (this.f3504h.canScrollVertically(1) || this.f3504h.canScrollHorizontally(1)) {
            gVar.a(AppTransitionParams.TransitionParams.FLAG_SCALE);
            gVar.l(true);
        }
        gVar.f26202a.setCollectionInfo((AccessibilityNodeInfo.CollectionInfo) y0.b(N(f2Var, p2Var), C(f2Var, p2Var), 0).f3551e);
    }

    public final void b0(View view, z0.g gVar) {
        t2 childViewHolderInt = RecyclerView.getChildViewHolderInt(view);
        if (childViewHolderInt == null || childViewHolderInt.isRemoved() || this.f3503e.j(childViewHolderInt.itemView)) {
            return;
        }
        RecyclerView recyclerView = this.f3504h;
        c0(recyclerView.mRecycler, recyclerView.mState, view, gVar);
    }

    public void c0(f2 f2Var, p2 p2Var, View view, z0.g gVar) {
        int iK = i() ? K(view) : 0;
        int iK2 = h() ? K(view) : 0;
        if (this.f3504h.mAdapter.seslUseCustomAccessibilityPosition()) {
            iK = this.f3504h.mAdapter.seslGetAccessibilityItemPosition(iK);
            iK2 = this.f3504h.mAdapter.seslGetAccessibilityItemPosition(iK2);
        }
        gVar.j(y0.d(iK, 1, iK2, 1, false));
    }

    public final void d(View view) {
        e(view, -1, false);
    }

    public void d0(int i6, int i10) {
    }

    /* JADX WARN: Code duplicated, block: B:24:0x0063  */
    public final void e(View view, int i6, boolean z2) {
        int iB;
        t2 childViewHolderInt = RecyclerView.getChildViewHolderInt(view);
        if (z2 || childViewHolderInt.isRemoved()) {
            androidx.collection.k kVar = this.f3504h.mViewInfoStore.f3262a;
            h3 h3VarA = (h3) kVar.get(childViewHolderInt);
            if (h3VarA == null) {
                h3VarA = h3.a();
                kVar.put(childViewHolderInt, h3VarA);
            }
            h3VarA.f3247a |= 1;
        } else {
            this.f3504h.mViewInfoStore.c(childViewHolderInt);
        }
        y1 y1Var = (y1) view.getLayoutParams();
        if (childViewHolderInt.wasReturnedFromScrap() || childViewHolderInt.isScrap()) {
            if (childViewHolderInt.isScrap()) {
                childViewHolderInt.unScrap();
            } else {
                childViewHolderInt.clearReturnedFromScrapFlag();
            }
            this.f3503e.b(view, i6, view.getLayoutParams(), false);
        } else if (view.getParent() == this.f3504h) {
            j jVar = this.f3503e;
            int iIndexOfChild = jVar.f3256a.f3157a.indexOfChild(view);
            if (iIndexOfChild == -1) {
                iB = -1;
            } else {
                i iVar = jVar.f3257b;
                if (iVar.d(iIndexOfChild)) {
                    iB = -1;
                } else {
                    iB = iIndexOfChild - iVar.b(iIndexOfChild);
                }
            }
            if (i6 == -1) {
                i6 = this.f3503e.e();
            }
            if (iB == -1) {
                StringBuilder sb2 = new StringBuilder("Added View has RecyclerView as parent but view is not a real child. Unfiltered index:");
                sb2.append(this.f3504h.indexOfChild(view));
                throw new IllegalStateException(android.support.v4.media.e.k(this.f3504h, sb2));
            }
            if (iB != i6) {
                x1 x1Var = this.f3504h.mLayout;
                View viewZ = x1Var.z(iB);
                if (viewZ == null) {
                    throw new IllegalArgumentException("Cannot move a child from non-existing index:" + iB + x1Var.f3504h.toString());
                }
                x1Var.z(iB);
                x1Var.f3503e.c(iB);
                y1 y1Var2 = (y1) viewZ.getLayoutParams();
                t2 childViewHolderInt2 = RecyclerView.getChildViewHolderInt(viewZ);
                if (childViewHolderInt2.isRemoved()) {
                    androidx.collection.k kVar2 = x1Var.f3504h.mViewInfoStore.f3262a;
                    h3 h3VarA2 = (h3) kVar2.get(childViewHolderInt2);
                    if (h3VarA2 == null) {
                        h3VarA2 = h3.a();
                        kVar2.put(childViewHolderInt2, h3VarA2);
                    }
                    h3VarA2.f3247a = 1 | h3VarA2.f3247a;
                } else {
                    x1Var.f3504h.mViewInfoStore.c(childViewHolderInt2);
                }
                x1Var.f3503e.b(viewZ, i6, y1Var2, childViewHolderInt2.isRemoved());
            }
        } else {
            this.f3503e.a(view, i6, false);
            y1Var.f3554i = true;
            u0 u0Var = this.f3507k;
            if (u0Var != null && u0Var.f3465e && u0Var.f3462b.getChildLayoutPosition(view) == u0Var.f3461a) {
                u0Var.f3466f = view;
            }
        }
        if (y1Var.f3555j) {
            childViewHolderInt.itemView.invalidate();
            y1Var.f3555j = false;
        }
    }

    public void e0() {
    }

    public void f(String str) {
        RecyclerView recyclerView = this.f3504h;
        if (recyclerView != null) {
            recyclerView.assertNotInLayoutOrScroll(str);
        }
    }

    public void f0(int i6, int i10) {
    }

    public final void g(Rect rect, View view) {
        RecyclerView recyclerView = this.f3504h;
        if (recyclerView == null) {
            rect.set(0, 0, 0, 0);
        } else {
            rect.set(recyclerView.getItemDecorInsetsForChild(view));
        }
    }

    public void g0(int i6, int i10) {
    }

    public abstract boolean h();

    public void h0(int i6) {
    }

    public boolean i() {
        return false;
    }

    public void i0(RecyclerView recyclerView, int i6, int i10) {
        h0(i6);
    }

    public boolean j(y1 y1Var) {
        return y1Var != null;
    }

    public abstract void j0(f2 f2Var, p2 p2Var);

    public void k0(p2 p2Var) {
    }

    public void l(int i6, int i10, p2 p2Var, d0 d0Var) {
    }

    public void l0(Parcelable parcelable) {
    }

    public void m(int i6, d0 d0Var) {
    }

    public Parcelable m0() {
        return null;
    }

    public int n(p2 p2Var) {
        return 0;
    }

    public void n0(int i6) {
    }

    public abstract int o(p2 p2Var);

    /* JADX WARN: Code duplicated, block: B:30:0x008b A[PHI: r9
      0x008b: PHI (r9v8 int) = (r9v5 int), (r9v11 int) binds: [B:27:0x007b, B:20:0x0053] A[DONT_GENERATE, DONT_INLINE]] */
    public boolean o0(f2 f2Var, p2 p2Var, int i6, Bundle bundle) {
        int iJ;
        int iH;
        int i10;
        int i11;
        if (this.f3504h == null) {
            return false;
        }
        int iHeight = this.f3517u;
        int iWidth = this.f3516t;
        Rect rect = new Rect();
        if (this.f3504h.getMatrix().isIdentity() && this.f3504h.getGlobalVisibleRect(rect)) {
            iHeight = rect.height();
            iWidth = rect.width();
        }
        if (i6 == 4096) {
            iJ = this.f3504h.canScrollVertically(1) ? (iHeight - J()) - G() : 0;
            if (this.f3504h.canScrollHorizontally(1)) {
                iH = (iWidth - H()) - I();
                i10 = iJ;
                i11 = iH;
            } else {
                i10 = iJ;
                i11 = 0;
            }
        } else if (i6 != 8192) {
            i11 = 0;
            i10 = 0;
        } else {
            iJ = this.f3504h.canScrollVertically(-1) ? -((iHeight - J()) - G()) : 0;
            if (this.f3504h.canScrollHorizontally(-1)) {
                iH = -((iWidth - H()) - I());
                i10 = iJ;
                i11 = iH;
            } else {
                i10 = iJ;
                i11 = 0;
            }
        }
        if (i10 == 0 && i11 == 0) {
            return false;
        }
        this.f3504h.smoothScrollBy(i11, i10, null, Integer.MIN_VALUE, true);
        return true;
    }

    public int p(p2 p2Var) {
        return 0;
    }

    public final void p0() {
        int iA = A();
        while (true) {
            iA--;
            if (iA < 0) {
                return;
            }
            j jVar = this.f3503e;
            int iF = jVar.f(iA);
            c1 c1Var = jVar.f3256a;
            View childAt = c1Var.f3157a.getChildAt(iF);
            if (childAt != null) {
                if (jVar.f3257b.f(iF)) {
                    jVar.k(childAt);
                }
                c1Var.c(iF);
            }
        }
    }

    public int q(p2 p2Var) {
        return 0;
    }

    public final void q0(f2 f2Var) {
        int iA = A();
        while (true) {
            iA--;
            if (iA < 0) {
                return;
            }
            if (!RecyclerView.getChildViewHolderInt(z(iA)).shouldIgnore()) {
                View viewZ = z(iA);
                if (z(iA) != null) {
                    j jVar = this.f3503e;
                    int iF = jVar.f(iA);
                    c1 c1Var = jVar.f3256a;
                    View childAt = c1Var.f3157a.getChildAt(iF);
                    if (childAt != null) {
                        if (jVar.f3257b.f(iF)) {
                            jVar.k(childAt);
                        }
                        c1Var.c(iF);
                    }
                }
                f2Var.j(viewZ);
            }
        }
    }

    public int r(p2 p2Var) {
        return 0;
    }

    public final void r0(f2 f2Var) {
        ArrayList arrayList;
        int size = f2Var.f3213a.size();
        int i6 = size - 1;
        while (true) {
            arrayList = f2Var.f3213a;
            if (i6 < 0) {
                break;
            }
            View view = ((t2) arrayList.get(i6)).itemView;
            t2 childViewHolderInt = RecyclerView.getChildViewHolderInt(view);
            if (!childViewHolderInt.shouldIgnore()) {
                childViewHolderInt.setIsRecyclable(false);
                if (childViewHolderInt.isTmpDetached()) {
                    this.f3504h.removeDetachedView(view, false);
                }
                t1 t1Var = this.f3504h.mItemAnimator;
                if (t1Var != null) {
                    t1Var.f(childViewHolderInt);
                }
                childViewHolderInt.setIsRecyclable(true);
                t2 childViewHolderInt2 = RecyclerView.getChildViewHolderInt(view);
                childViewHolderInt2.mScrapContainer = null;
                childViewHolderInt2.mInChangeScrap = false;
                childViewHolderInt2.clearReturnedFromScrapFlag();
                f2Var.k(childViewHolderInt2);
            }
            i6--;
        }
        arrayList.clear();
        ArrayList arrayList2 = f2Var.f3214b;
        if (arrayList2 != null) {
            arrayList2.clear();
        }
        if (size > 0) {
            this.f3504h.invalidate();
        }
    }

    public int s(p2 p2Var) {
        return 0;
    }

    public final void s0(View view, f2 f2Var) {
        j jVar = this.f3503e;
        c1 c1Var = jVar.f3256a;
        int iIndexOfChild = c1Var.f3157a.indexOfChild(view);
        if (iIndexOfChild >= 0) {
            if (jVar.f3257b.f(iIndexOfChild)) {
                jVar.k(view);
            }
            c1Var.c(iIndexOfChild);
        }
        f2Var.j(view);
    }

    public final void t(f2 f2Var) {
        int iA = A();
        while (true) {
            iA--;
            if (iA < 0) {
                return;
            }
            View viewZ = z(iA);
            t2 childViewHolderInt = RecyclerView.getChildViewHolderInt(viewZ);
            if (!childViewHolderInt.shouldIgnore()) {
                if (!childViewHolderInt.isInvalid() || childViewHolderInt.isRemoved() || this.f3504h.mAdapter.hasStableIds()) {
                    z(iA);
                    this.f3503e.c(iA);
                    f2Var.l(viewZ);
                    this.f3504h.mViewInfoStore.c(childViewHolderInt);
                } else {
                    if (z(iA) != null) {
                        j jVar = this.f3503e;
                        int iF = jVar.f(iA);
                        c1 c1Var = jVar.f3256a;
                        View childAt = c1Var.f3157a.getChildAt(iF);
                        if (childAt != null) {
                            if (jVar.f3257b.f(iF)) {
                                jVar.k(childAt);
                            }
                            c1Var.c(iF);
                        }
                    }
                    f2Var.k(childViewHolderInt);
                }
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0073  */
    /* JADX WARN: Code duplicated, block: B:29:0x00aa  */
    /* JADX WARN: Code duplicated, block: B:34:0x00b2  */
    /* JADX WARN: Code duplicated, block: B:35:0x00b6  */
    public boolean t0(RecyclerView recyclerView, View view, Rect rect, boolean z2, boolean z3) {
        boolean z9;
        int iH = H();
        int iJ = J();
        int I = this.f3516t - I();
        int iG = this.f3517u - G();
        int left = (view.getLeft() + rect.left) - view.getScrollX();
        int top = (view.getTop() + rect.top) - view.getScrollY();
        int iWidth = rect.width() + left;
        int iHeight = rect.height() + top;
        int i6 = left - iH;
        int iMin = Math.min(0, i6);
        int i10 = top - iJ;
        int iMin2 = Math.min(0, i10);
        int i11 = iWidth - I;
        int iMax = Math.max(0, i11);
        int iMax2 = Math.max(0, iHeight - iG);
        if (E() != 1) {
            if (iMin == 0) {
                iMin = Math.min(i6, iMax);
            }
            iMax = iMin;
        } else if (iMax == 0) {
            iMax = Math.max(iMin, i11);
        }
        if (iMin2 == 0) {
            iMin2 = Math.min(i10, iMax2);
        }
        if (z3) {
            View focusedChild = recyclerView.getFocusedChild();
            if (focusedChild == null) {
                z9 = false;
            } else {
                int iH2 = H();
                int iJ2 = J();
                int I2 = this.f3516t - I();
                int iG2 = this.f3517u - G();
                Rect rect2 = this.f3504h.mTempRect;
                RecyclerView.getDecoratedBoundsWithMarginsInt(focusedChild, rect2);
                if (rect2.left - iMax >= I2 || rect2.right - iMax <= iH2 || rect2.top - iMin2 >= iG2 || rect2.bottom - iMin2 <= iJ2) {
                    z9 = false;
                } else {
                    z9 = true;
                }
            }
            if (z9) {
                if (iMax == 0) {
                }
                if (z2) {
                    recyclerView.scrollBy(iMax, iMin2);
                } else {
                    recyclerView.smoothScrollBy(iMax, iMin2);
                }
                return true;
            }
        } else if (iMax == 0 || iMin2 != 0) {
            if (z2) {
                recyclerView.scrollBy(iMax, iMin2);
            } else {
                recyclerView.smoothScrollBy(iMax, iMin2);
            }
            return true;
        }
        return false;
    }

    public View u(int i6) {
        int iA = A();
        for (int i10 = 0; i10 < iA; i10++) {
            View viewZ = z(i10);
            t2 childViewHolderInt = RecyclerView.getChildViewHolderInt(viewZ);
            if (childViewHolderInt != null && childViewHolderInt.getLayoutPosition() == i6 && !childViewHolderInt.shouldIgnore() && (this.f3504h.mState.f3369g || !childViewHolderInt.isRemoved())) {
                return viewZ;
            }
        }
        return null;
    }

    public final void u0() {
        RecyclerView recyclerView = this.f3504h;
        if (recyclerView != null) {
            recyclerView.requestLayout();
        }
    }

    public abstract y1 v();

    public abstract int v0(int i6, f2 f2Var, p2 p2Var);

    public y1 w(Context context, AttributeSet attributeSet) {
        return new y1(context, attributeSet);
    }

    public abstract void w0(int i6);

    public y1 x(ViewGroup.LayoutParams layoutParams) {
        if (layoutParams instanceof y1) {
            return new y1((y1) layoutParams);
        }
        return layoutParams instanceof ViewGroup.MarginLayoutParams ? new y1((ViewGroup.MarginLayoutParams) layoutParams) : new y1(layoutParams);
    }

    public int x0(int i6, f2 f2Var, p2 p2Var) {
        return 0;
    }

    public final void y0(RecyclerView recyclerView) {
        z0(View.MeasureSpec.makeMeasureSpec(recyclerView.getWidth(), 1073741824), View.MeasureSpec.makeMeasureSpec(recyclerView.getHeight(), 1073741824));
    }

    public final View z(int i6) {
        j jVar = this.f3503e;
        if (jVar != null) {
            return jVar.d(i6);
        }
        return null;
    }

    public final void z0(int i6, int i10) {
        this.f3516t = View.MeasureSpec.getSize(i6);
        int mode = View.MeasureSpec.getMode(i6);
        this.f3514r = mode;
        if (mode == 0 && !RecyclerView.ALLOW_SIZE_IN_UNSPECIFIED_SPEC) {
            this.f3516t = 0;
        }
        this.f3517u = View.MeasureSpec.getSize(i10);
        int mode2 = View.MeasureSpec.getMode(i10);
        this.f3515s = mode2;
        if (mode2 != 0 || RecyclerView.ALLOW_SIZE_IN_UNSPECIFIED_SPEC) {
            return;
        }
        this.f3517u = 0;
    }
}
