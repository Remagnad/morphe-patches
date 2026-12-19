package androidx.recyclerview.widget;

import android.content.Context;
import android.graphics.PointF;
import android.graphics.Rect;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.accessibility.AccessibilityEvent;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.BitSet;
import java.util.List;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public class StaggeredGridLayoutManager extends x1 implements o2 {
    public int A;
    public final o0 B;
    public boolean C;
    public BitSet E;
    public final android.support.v4.media.n H;
    public final int I;
    public boolean J;
    public boolean K;
    public d3 L;
    public final Rect M;
    public final a3 N;
    public final boolean O;
    public int[] P;
    public final y Q;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f3094v;
    public e3[] w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public a1 f3095x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public a1 f3096y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f3097z;
    public boolean D = false;
    public int F = -1;
    public int G = Integer.MIN_VALUE;

    public StaggeredGridLayoutManager(Context context, AttributeSet attributeSet, int i6, int i10) {
        this.f3094v = -1;
        this.C = false;
        android.support.v4.media.n nVar = new android.support.v4.media.n(9, (android.support.v4.media.e) null);
        this.H = nVar;
        this.I = 2;
        this.M = new Rect();
        this.N = new a3(this);
        this.O = true;
        this.Q = new y(3, this);
        w1 w1VarL = x1.L(context, attributeSet, i6, i10);
        int i11 = w1VarL.f3494a;
        if (i11 != 0 && i11 != 1) {
            throw new IllegalArgumentException("invalid orientation.");
        }
        f(null);
        if (i11 != this.f3097z) {
            this.f3097z = i11;
            a1 a1Var = this.f3095x;
            this.f3095x = this.f3096y;
            this.f3096y = a1Var;
            u0();
        }
        int i12 = w1VarL.f3495b;
        f(null);
        if (i12 != this.f3094v) {
            nVar.a();
            u0();
            this.f3094v = i12;
            this.E = new BitSet(this.f3094v);
            this.w = new e3[this.f3094v];
            for (int i13 = 0; i13 < this.f3094v; i13++) {
                this.w[i13] = new e3(this, i13);
            }
            u0();
        }
        boolean z2 = w1VarL.f3496c;
        f(null);
        d3 d3Var = this.L;
        if (d3Var != null && d3Var.f3180n != z2) {
            d3Var.f3180n = z2;
        }
        this.C = z2;
        u0();
        this.B = new o0();
        this.f3095x = a1.b(this, this.f3097z);
        this.f3096y = a1.b(this, 1 - this.f3097z);
    }

    public static int o1(int i6, int i10, int i11) {
        if (i10 == 0 && i11 == 0) {
            return i6;
        }
        int mode = View.MeasureSpec.getMode(i6);
        return (mode == Integer.MIN_VALUE || mode == 1073741824) ? View.MeasureSpec.makeMeasureSpec(Math.max(0, (View.MeasureSpec.getSize(i6) - i10) - i11), mode) : i6;
    }

    @Override // androidx.recyclerview.widget.x1
    public final void A0(Rect rect, int i6, int i10) {
        int iK;
        int iK2;
        int I = I() + H();
        int iG = G() + J();
        if (this.f3097z == 1) {
            int iHeight = rect.height() + iG;
            RecyclerView recyclerView = this.f3504h;
            WeakHashMap weakHashMap = y0.y0.f25901a;
            iK2 = x1.k(i10, iHeight, y0.k0.d(recyclerView));
            iK = x1.k(i6, (this.A * this.f3094v) + I, y0.k0.e(this.f3504h));
        } else {
            int iWidth = rect.width() + I;
            RecyclerView recyclerView2 = this.f3504h;
            WeakHashMap weakHashMap2 = y0.y0.f25901a;
            iK = x1.k(i6, iWidth, y0.k0.e(recyclerView2));
            iK2 = x1.k(i10, (this.A * this.f3094v) + iG, y0.k0.d(this.f3504h));
        }
        this.f3504h.setMeasuredDimension(iK, iK2);
    }

    @Override // androidx.recyclerview.widget.x1
    public final int C(f2 f2Var, p2 p2Var) {
        return this.f3097z == 1 ? this.f3094v : super.C(f2Var, p2Var);
    }

    @Override // androidx.recyclerview.widget.x1
    public final void G0(RecyclerView recyclerView, p2 p2Var, int i6) {
        if (recyclerView != null) {
            u0 u0Var = new u0(recyclerView.getContext());
            recyclerView.showGoToTop();
            u0Var.f3461a = i6;
            H0(u0Var);
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final boolean I0() {
        return this.L == null;
    }

    public final int J0(int i6) {
        if (A() == 0) {
            return this.D ? 1 : -1;
        }
        return (i6 < U0()) != this.D ? -1 : 1;
    }

    public final boolean K0() {
        int iU0;
        if (A() != 0 && this.I != 0 && this.f3509m) {
            if (this.D) {
                iU0 = V0();
                U0();
            } else {
                iU0 = U0();
                V0();
            }
            if (iU0 == 0 && Z0() != null) {
                this.H.a();
                this.f3508l = true;
                u0();
                return true;
            }
        }
        return false;
    }

    public final int L0(p2 p2Var) {
        if (A() == 0) {
            return 0;
        }
        a1 a1Var = this.f3095x;
        boolean z2 = this.O;
        return k9.a.n(p2Var, a1Var, Q0(!z2), P0(!z2), this, this.O);
    }

    public final int M0(p2 p2Var) {
        if (A() == 0) {
            return 0;
        }
        a1 a1Var = this.f3095x;
        boolean z2 = this.O;
        return k9.a.o(p2Var, a1Var, Q0(!z2), P0(!z2), this, this.O, this.D);
    }

    @Override // androidx.recyclerview.widget.x1
    public final int N(f2 f2Var, p2 p2Var) {
        return this.f3097z == 0 ? this.f3094v : super.N(f2Var, p2Var);
    }

    public final int N0(p2 p2Var) {
        if (A() == 0) {
            return 0;
        }
        a1 a1Var = this.f3095x;
        boolean z2 = this.O;
        return k9.a.p(p2Var, a1Var, Q0(!z2), P0(!z2), this, this.O);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r5v19 */
    /* JADX WARN: Type inference failed for: r5v6 */
    /* JADX WARN: Type inference failed for: r5v7, types: [boolean, int] */
    public final int O0(f2 f2Var, o0 o0Var, p2 p2Var) {
        e3 e3Var;
        ?? r10;
        int i6;
        int iE;
        int iJ;
        int iE2;
        int i10;
        int i11;
        int i12;
        f2 f2Var2 = f2Var;
        int i13 = 0;
        int i14 = 1;
        this.E.set(0, this.f3094v, true);
        o0 o0Var2 = this.B;
        int i15 = o0Var2.f3349i ? o0Var.f3345e == 1 ? Integer.MAX_VALUE : Integer.MIN_VALUE : o0Var.f3345e == 1 ? o0Var.f3347g + o0Var.f3342b : o0Var.f3346f - o0Var.f3342b;
        int i16 = o0Var.f3345e;
        for (int i17 = 0; i17 < this.f3094v; i17++) {
            if (!this.w[i17].f3198a.isEmpty()) {
                n1(this.w[i17], i16, i15);
            }
        }
        int iH = this.D ? this.f3095x.h() : this.f3095x.j();
        boolean z2 = false;
        while (true) {
            int i18 = o0Var.f3343c;
            int i19 = -1;
            if (((i18 < 0 || i18 >= p2Var.b()) ? i13 : i14) == 0 || (!o0Var2.f3349i && this.E.isEmpty())) {
                break;
            }
            View viewD = f2Var2.d(o0Var.f3343c);
            o0Var.f3343c += o0Var.f3344d;
            b3 b3Var = (b3) viewD.getLayoutParams();
            int iA = b3Var.a();
            android.support.v4.media.n nVar = this.H;
            int[] iArr = (int[]) nVar.f587h;
            int i20 = (iArr == null || iA >= iArr.length) ? -1 : iArr[iA];
            if ((i20 == -1 ? i14 : i13) != 0) {
                if (d1(o0Var.f3345e)) {
                    i11 = this.f3094v - i14;
                    i12 = -1;
                } else {
                    i19 = this.f3094v;
                    i11 = i13;
                    i12 = i14;
                }
                e3 e3Var2 = null;
                if (o0Var.f3345e == i14) {
                    int iJ2 = this.f3095x.j();
                    int i21 = Integer.MAX_VALUE;
                    while (i11 != i19) {
                        e3 e3Var3 = this.w[i11];
                        int iF = e3Var3.f(iJ2);
                        if (iF < i21) {
                            i21 = iF;
                            e3Var2 = e3Var3;
                        }
                        i11 += i12;
                    }
                } else {
                    int iH2 = this.f3095x.h();
                    int i22 = Integer.MIN_VALUE;
                    while (i11 != i19) {
                        e3 e3Var4 = this.w[i11];
                        int i23 = e3Var4.i(iH2);
                        if (i23 > i22) {
                            e3Var2 = e3Var4;
                            i22 = i23;
                        }
                        i11 += i12;
                    }
                }
                e3Var = e3Var2;
                nVar.b(iA);
                ((int[]) nVar.f587h)[iA] = e3Var.f3202e;
            } else {
                e3Var = this.w[i20];
            }
            b3Var.f3127k = e3Var;
            if (o0Var.f3345e == 1) {
                d(viewD);
                r10 = 0;
            } else {
                r10 = 0;
                e(viewD, 0, false);
            }
            if (this.f3097z == 1) {
                b1(viewD, x1.B(this.A, this.f3514r, r10, ((ViewGroup.MarginLayoutParams) b3Var).width, r10), x1.B(this.f3517u, this.f3515s, G() + J(), ((ViewGroup.MarginLayoutParams) b3Var).height, true), r10);
            } else {
                b1(viewD, x1.B(this.f3516t, this.f3514r, I() + H(), ((ViewGroup.MarginLayoutParams) b3Var).width, true), x1.B(this.A, this.f3515s, 0, ((ViewGroup.MarginLayoutParams) b3Var).height, false), false);
            }
            if (o0Var.f3345e == 1) {
                iE = e3Var.f(iH);
                i6 = this.f3095x.e(viewD) + iE;
            } else {
                i6 = e3Var.i(iH);
                iE = i6 - this.f3095x.e(viewD);
            }
            if (o0Var.f3345e == 1) {
                e3 e3Var5 = b3Var.f3127k;
                e3Var5.getClass();
                b3 b3Var2 = (b3) viewD.getLayoutParams();
                b3Var2.f3127k = e3Var5;
                ArrayList arrayList = e3Var5.f3198a;
                arrayList.add(viewD);
                e3Var5.f3200c = Integer.MIN_VALUE;
                if (arrayList.size() == 1) {
                    e3Var5.f3199b = Integer.MIN_VALUE;
                }
                if (b3Var2.c() || b3Var2.b()) {
                    e3Var5.f3201d = e3Var5.f3203f.f3095x.e(viewD) + e3Var5.f3201d;
                }
            } else {
                e3 e3Var6 = b3Var.f3127k;
                e3Var6.getClass();
                b3 b3Var3 = (b3) viewD.getLayoutParams();
                b3Var3.f3127k = e3Var6;
                ArrayList arrayList2 = e3Var6.f3198a;
                arrayList2.add(0, viewD);
                e3Var6.f3199b = Integer.MIN_VALUE;
                if (arrayList2.size() == 1) {
                    e3Var6.f3200c = Integer.MIN_VALUE;
                }
                if (b3Var3.c() || b3Var3.b()) {
                    e3Var6.f3201d = e3Var6.f3203f.f3095x.e(viewD) + e3Var6.f3201d;
                }
            }
            if (a1() && this.f3097z == 1) {
                iE2 = this.f3096y.h() - (((this.f3094v - 1) - e3Var.f3202e) * this.A);
                iJ = iE2 - this.f3096y.e(viewD);
            } else {
                iJ = this.f3096y.j() + (e3Var.f3202e * this.A);
                iE2 = this.f3096y.e(viewD) + iJ;
            }
            if (this.f3097z == 1) {
                x1.S(viewD, iJ, iE, iE2, i6);
            } else {
                x1.S(viewD, iE, iJ, i6, iE2);
            }
            n1(e3Var, o0Var2.f3345e, i15);
            f1(f2Var, o0Var2);
            if (o0Var2.f3348h && viewD.hasFocusable()) {
                i10 = 0;
                this.E.set(e3Var.f3202e, false);
            } else {
                i10 = 0;
            }
            f2Var2 = f2Var;
            i13 = i10;
            i14 = 1;
            z2 = true;
        }
        int i24 = i13;
        f2 f2Var3 = f2Var2;
        if (!z2) {
            f1(f2Var3, o0Var2);
        }
        int iJ3 = o0Var2.f3345e == -1 ? this.f3095x.j() - X0(this.f3095x.j()) : W0(this.f3095x.h()) - this.f3095x.h();
        return iJ3 > 0 ? Math.min(o0Var.f3342b, iJ3) : i24;
    }

    public final View P0(boolean z2) {
        int iJ = this.f3095x.j();
        int iH = this.f3095x.h();
        View view = null;
        for (int iA = A() - 1; iA >= 0; iA--) {
            View viewZ = z(iA);
            int iF = this.f3095x.f(viewZ);
            int iD = this.f3095x.d(viewZ);
            if (iD > iJ && iF < iH) {
                if (iD <= iH || !z2) {
                    return viewZ;
                }
                if (view == null) {
                    view = viewZ;
                }
            }
        }
        return view;
    }

    @Override // androidx.recyclerview.widget.x1
    public final boolean Q() {
        return this.I != 0;
    }

    public final View Q0(boolean z2) {
        int iJ = this.f3095x.j();
        int iH = this.f3095x.h();
        int iA = A();
        View view = null;
        for (int i6 = 0; i6 < iA; i6++) {
            View viewZ = z(i6);
            int iF = this.f3095x.f(viewZ);
            if (this.f3095x.d(viewZ) > iJ && iF < iH) {
                if (iF >= iJ || !z2) {
                    return viewZ;
                }
                if (view == null) {
                    view = viewZ;
                }
            }
        }
        return view;
    }

    public final int[] R0() {
        int[] iArr = new int[this.f3094v];
        for (int i6 = 0; i6 < this.f3094v; i6++) {
            e3 e3Var = this.w[i6];
            boolean z2 = e3Var.f3203f.C;
            ArrayList arrayList = e3Var.f3198a;
            iArr[i6] = z2 ? e3Var.e(arrayList.size() - 1, -1, true, false) : e3Var.e(0, arrayList.size(), true, false);
        }
        return iArr;
    }

    public final void S0(f2 f2Var, p2 p2Var, boolean z2) {
        int iH;
        int iW0 = W0(Integer.MIN_VALUE);
        if (iW0 != Integer.MIN_VALUE && (iH = this.f3095x.h() - iW0) > 0) {
            int i6 = iH - (-j1(-iH, f2Var, p2Var));
            if (!z2 || i6 <= 0) {
                return;
            }
            this.f3095x.o(i6);
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final void T(int i6) {
        super.T(i6);
        for (int i10 = 0; i10 < this.f3094v; i10++) {
            e3 e3Var = this.w[i10];
            int i11 = e3Var.f3199b;
            if (i11 != Integer.MIN_VALUE) {
                e3Var.f3199b = i11 + i6;
            }
            int i12 = e3Var.f3200c;
            if (i12 != Integer.MIN_VALUE) {
                e3Var.f3200c = i12 + i6;
            }
        }
    }

    public final void T0(f2 f2Var, p2 p2Var, boolean z2) {
        int iJ;
        int iX0 = X0(Integer.MAX_VALUE);
        if (iX0 != Integer.MAX_VALUE && (iJ = iX0 - this.f3095x.j()) > 0) {
            int iJ1 = iJ - j1(iJ, f2Var, p2Var);
            if (!z2 || iJ1 <= 0) {
                return;
            }
            this.f3095x.o(-iJ1);
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final void U(int i6) {
        super.U(i6);
        for (int i10 = 0; i10 < this.f3094v; i10++) {
            e3 e3Var = this.w[i10];
            int i11 = e3Var.f3199b;
            if (i11 != Integer.MIN_VALUE) {
                e3Var.f3199b = i11 + i6;
            }
            int i12 = e3Var.f3200c;
            if (i12 != Integer.MIN_VALUE) {
                e3Var.f3200c = i12 + i6;
            }
        }
    }

    public final int U0() {
        if (A() == 0) {
            return 0;
        }
        return x1.K(z(0));
    }

    @Override // androidx.recyclerview.widget.x1
    public final void V() {
        this.H.a();
        for (int i6 = 0; i6 < this.f3094v; i6++) {
            this.w[i6].b();
        }
    }

    public final int V0() {
        int iA = A();
        if (iA == 0) {
            return 0;
        }
        return x1.K(z(iA - 1));
    }

    public final int W0(int i6) {
        int iF = this.w[0].f(i6);
        for (int i10 = 1; i10 < this.f3094v; i10++) {
            int iF2 = this.w[i10].f(i6);
            if (iF2 > iF) {
                iF = iF2;
            }
        }
        return iF;
    }

    @Override // androidx.recyclerview.widget.x1
    public final void X(RecyclerView recyclerView) {
        RecyclerView recyclerView2 = this.f3504h;
        if (recyclerView2 != null) {
            recyclerView2.removeCallbacks(this.Q);
        }
        for (int i6 = 0; i6 < this.f3094v; i6++) {
            this.w[i6].b();
        }
        recyclerView.requestLayout();
    }

    public final int X0(int i6) {
        int i10 = this.w[0].i(i6);
        for (int i11 = 1; i11 < this.f3094v; i11++) {
            int i12 = this.w[i11].i(i6);
            if (i12 < i10) {
                i10 = i12;
            }
        }
        return i10;
    }

    /* JADX WARN: Code duplicated, block: B:53:0x006b  */
    /* JADX WARN: Code duplicated, block: B:54:0x006d  */
    @Override // androidx.recyclerview.widget.x1
    public final View Y(View view, int i6, f2 f2Var, p2 p2Var) {
        View viewFindContainingItemView;
        int i10;
        if (A() == 0) {
            return null;
        }
        RecyclerView recyclerView = this.f3504h;
        if (recyclerView == null || (viewFindContainingItemView = recyclerView.findContainingItemView(view)) == null || this.f3503e.j(viewFindContainingItemView)) {
            viewFindContainingItemView = null;
        }
        if (viewFindContainingItemView == null) {
            return null;
        }
        i1();
        if (i6 != 1) {
            if (i6 != 2) {
                if (i6 != 17) {
                    if (i6 != 33) {
                        if (i6 == 66 ? this.f3097z == 0 : !(i6 != 130 || this.f3097z != 1)) {
                            i10 = 1;
                        }
                    } else if (this.f3097z == 1) {
                        i10 = -1;
                    }
                    i10 = Integer.MIN_VALUE;
                } else if (this.f3097z == 0) {
                    i10 = -1;
                } else {
                    i10 = Integer.MIN_VALUE;
                }
            } else if (this.f3097z != 1 && a1()) {
                i10 = -1;
            } else {
                i10 = 1;
            }
        } else if (this.f3097z != 1 && a1()) {
            i10 = 1;
        } else {
            i10 = -1;
        }
        if (i10 == Integer.MIN_VALUE) {
            return null;
        }
        b3 b3Var = (b3) viewFindContainingItemView.getLayoutParams();
        b3Var.getClass();
        e3 e3Var = b3Var.f3127k;
        int iV0 = i10 == 1 ? V0() : U0();
        m1(iV0, p2Var);
        l1(i10);
        o0 o0Var = this.B;
        o0Var.f3343c = o0Var.f3344d + iV0;
        o0Var.f3342b = (int) (this.f3095x.k() * 0.33333334f);
        o0Var.f3348h = true;
        o0Var.f3341a = false;
        O0(f2Var, o0Var, p2Var);
        this.J = this.D;
        View viewG = e3Var.g(iV0, i10);
        if (viewG != null && viewG != viewFindContainingItemView) {
            return viewG;
        }
        if (d1(i10)) {
            for (int i11 = this.f3094v - 1; i11 >= 0; i11--) {
                View viewG2 = this.w[i11].g(iV0, i10);
                if (viewG2 != null && viewG2 != viewFindContainingItemView) {
                    return viewG2;
                }
            }
        } else {
            for (int i12 = 0; i12 < this.f3094v; i12++) {
                View viewG3 = this.w[i12].g(iV0, i10);
                if (viewG3 != null && viewG3 != viewFindContainingItemView) {
                    return viewG3;
                }
            }
        }
        boolean z2 = (this.C ^ true) == (i10 == -1);
        View viewU = u(z2 ? e3Var.c() : e3Var.d());
        if (viewU != null && viewU != viewFindContainingItemView) {
            return viewU;
        }
        if (d1(i10)) {
            for (int i13 = this.f3094v - 1; i13 >= 0; i13--) {
                if (i13 != e3Var.f3202e) {
                    View viewU2 = u(z2 ? this.w[i13].c() : this.w[i13].d());
                    if (viewU2 != null && viewU2 != viewFindContainingItemView) {
                        return viewU2;
                    }
                }
            }
        } else {
            for (int i14 = 0; i14 < this.f3094v; i14++) {
                View viewU3 = u(z2 ? this.w[i14].c() : this.w[i14].d());
                if (viewU3 != null && viewU3 != viewFindContainingItemView) {
                    return viewU3;
                }
            }
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0025  */
    /* JADX WARN: Code duplicated, block: B:17:0x0028 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:19:0x002b  */
    /* JADX WARN: Code duplicated, block: B:20:0x0032  */
    /* JADX WARN: Code duplicated, block: B:21:0x0036  */
    /* JADX WARN: Code duplicated, block: B:23:0x003b A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:24:0x003c  */
    /* JADX WARN: Code duplicated, block: B:26:0x0040  */
    /* JADX WARN: Code duplicated, block: B:27:0x0045  */
    /* JADX WARN: Code duplicated, block: B:29:0x004b  */
    /* JADX WARN: Code duplicated, block: B:31:? A[RETURN, SYNTHETIC] */
    public final void Y0(int i6, int i10, int i11) {
        int i12;
        int i13;
        android.support.v4.media.n nVar;
        int iV0;
        int iV1 = this.D ? V0() : U0();
        if (i11 == 8) {
            if (i6 < i10) {
                i12 = i10 + 1;
            } else {
                i12 = i6 + 1;
                i13 = i10;
            }
            nVar = this.H;
            nVar.j(i13);
            if (i11 != 1) {
                nVar.n(i6, i10);
            } else if (i11 != 2) {
                nVar.o(i6, i10);
            } else if (i11 == 8) {
                nVar.o(i6, 1);
                nVar.n(i10, 1);
            }
            if (i12 <= iV1) {
                return;
            }
            if (this.D) {
                iV0 = U0();
            } else {
                iV0 = V0();
            }
            if (i13 <= iV0) {
                u0();
            }
        }
        i12 = i6 + i10;
        i13 = i6;
        nVar = this.H;
        nVar.j(i13);
        if (i11 != 1) {
            nVar.n(i6, i10);
        } else if (i11 != 2) {
            nVar.o(i6, i10);
        } else if (i11 == 8) {
            nVar.o(i6, 1);
            nVar.n(i10, 1);
        }
        if (i12 <= iV1) {
            return;
        }
        if (this.D) {
            iV0 = U0();
        } else {
            iV0 = V0();
        }
        if (i13 <= iV0) {
            u0();
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final void Z(AccessibilityEvent accessibilityEvent) {
        super.Z(accessibilityEvent);
        if (A() > 0) {
            View viewQ0 = Q0(false);
            View viewP0 = P0(false);
            if (viewQ0 == null || viewP0 == null) {
                return;
            }
            int iK = x1.K(viewQ0);
            int iK2 = x1.K(viewP0);
            if (iK < iK2) {
                accessibilityEvent.setFromIndex(iK);
                accessibilityEvent.setToIndex(iK2);
            } else {
                accessibilityEvent.setFromIndex(iK2);
                accessibilityEvent.setToIndex(iK);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:34:0x00ac  */
    /* JADX WARN: Code duplicated, block: B:51:0x00e5  */
    /* JADX WARN: Code duplicated, block: B:52:0x00e7  */
    public final View Z0() {
        int i6;
        boolean z2;
        boolean z3;
        int iA = A() - 1;
        BitSet bitSet = new BitSet(this.f3094v);
        bitSet.set(0, this.f3094v, true);
        byte b3 = (this.f3097z == 1 && a1()) ? (byte) 1 : (byte) -1;
        if (this.D) {
            i6 = -1;
        } else {
            i6 = iA + 1;
            iA = 0;
        }
        int i10 = iA < i6 ? 1 : -1;
        while (iA != i6) {
            View viewZ = z(iA);
            b3 b3Var = (b3) viewZ.getLayoutParams();
            if (bitSet.get(b3Var.f3127k.f3202e)) {
                e3 e3Var = b3Var.f3127k;
                if (this.D) {
                    int i11 = e3Var.f3200c;
                    if (i11 == Integer.MIN_VALUE) {
                        e3Var.a();
                        i11 = e3Var.f3200c;
                    }
                    if (i11 < this.f3095x.h()) {
                        ArrayList arrayList = e3Var.f3198a;
                        e3.h((View) arrayList.get(arrayList.size() - 1)).getClass();
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                } else {
                    int i12 = e3Var.f3199b;
                    if (i12 == Integer.MIN_VALUE) {
                        View view = (View) e3Var.f3198a.get(0);
                        b3 b3VarH = e3.h(view);
                        e3Var.f3199b = e3Var.f3203f.f3095x.f(view);
                        b3VarH.getClass();
                        i12 = e3Var.f3199b;
                    }
                    if (i12 > this.f3095x.j()) {
                        e3.h((View) e3Var.f3198a.get(0)).getClass();
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                }
                if (z3) {
                    return viewZ;
                }
                bitSet.clear(b3Var.f3127k.f3202e);
            }
            iA += i10;
            if (iA != i6) {
                View viewZ2 = z(iA);
                if (this.D) {
                    int iD = this.f3095x.d(viewZ);
                    int iD2 = this.f3095x.d(viewZ2);
                    if (iD < iD2) {
                        return viewZ;
                    }
                    if (iD == iD2) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                } else {
                    int iF = this.f3095x.f(viewZ);
                    int iF2 = this.f3095x.f(viewZ2);
                    if (iF > iF2) {
                        return viewZ;
                    }
                    if (iF == iF2) {
                        z2 = true;
                    } else {
                        z2 = false;
                    }
                }
                if (z2) {
                    if ((b3Var.f3127k.f3202e - ((b3) viewZ2.getLayoutParams()).f3127k.f3202e < 0) != (b3 < 0)) {
                        return viewZ;
                    }
                } else {
                    continue;
                }
            }
        }
        return null;
    }

    @Override // androidx.recyclerview.widget.o2
    public final PointF a(int i6) {
        int iJ0 = J0(i6);
        PointF pointF = new PointF();
        if (iJ0 == 0) {
            return null;
        }
        if (this.f3097z == 0) {
            pointF.x = iJ0;
            pointF.y = 0.0f;
        } else {
            pointF.x = 0.0f;
            pointF.y = iJ0;
        }
        return pointF;
    }

    public final boolean a1() {
        return E() == 1;
    }

    public final void b1(View view, int i6, int i10, boolean z2) {
        Rect rect = this.M;
        g(rect, view);
        b3 b3Var = (b3) view.getLayoutParams();
        int iO1 = o1(i6, ((ViewGroup.MarginLayoutParams) b3Var).leftMargin + rect.left, ((ViewGroup.MarginLayoutParams) b3Var).rightMargin + rect.right);
        int iO2 = o1(i10, ((ViewGroup.MarginLayoutParams) b3Var).topMargin + rect.top, ((ViewGroup.MarginLayoutParams) b3Var).bottomMargin + rect.bottom);
        if (D0(view, iO1, iO2, b3Var)) {
            view.measure(iO1, iO2);
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final void c0(f2 f2Var, p2 p2Var, View view, z0.g gVar) {
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (!(layoutParams instanceof b3)) {
            b0(view, gVar);
            return;
        }
        b3 b3Var = (b3) layoutParams;
        if (this.f3097z == 0) {
            e3 e3Var = b3Var.f3127k;
            gVar.j(y0.d(e3Var == null ? -1 : e3Var.f3202e, 1, -1, -1, false));
        } else {
            e3 e3Var2 = b3Var.f3127k;
            gVar.j(y0.d(-1, -1, e3Var2 == null ? -1 : e3Var2.f3202e, 1, false));
        }
    }

    /* JADX WARN: Code duplicated, block: B:261:0x0440  */
    public final void c1(f2 f2Var, p2 p2Var, boolean z2) {
        boolean z3;
        d3 d3Var;
        int[] iArr;
        int[] iArr2;
        boolean z9;
        int iK;
        int i6;
        d3 d3Var2 = this.L;
        a3 a3Var = this.N;
        if (!(d3Var2 == null && this.F == -1) && p2Var.b() == 0) {
            q0(f2Var);
            a3Var.a();
            return;
        }
        boolean z10 = (a3Var.f3112e && this.F == -1 && this.L == null) ? false : true;
        StaggeredGridLayoutManager staggeredGridLayoutManager = a3Var.f3114g;
        android.support.v4.media.n nVar = this.H;
        if (z10) {
            a3Var.a();
            d3 d3Var3 = this.L;
            if (d3Var3 != null) {
                int i10 = d3Var3.f3175i;
                if (i10 > 0) {
                    if (i10 == this.f3094v) {
                        for (int i11 = 0; i11 < this.f3094v; i11++) {
                            this.w[i11].b();
                            d3 d3Var4 = this.L;
                            int iH = d3Var4.f3176j[i11];
                            if (iH != Integer.MIN_VALUE) {
                                iH += d3Var4.f3181o ? this.f3095x.h() : this.f3095x.j();
                            }
                            e3 e3Var = this.w[i11];
                            e3Var.f3199b = iH;
                            e3Var.f3200c = iH;
                        }
                    } else {
                        d3Var3.f3176j = null;
                        d3Var3.f3175i = 0;
                        d3Var3.f3177k = 0;
                        d3Var3.f3178l = null;
                        d3Var3.f3179m = null;
                        d3Var3.f3173e = d3Var3.f3174h;
                    }
                }
                d3 d3Var5 = this.L;
                this.K = d3Var5.f3182p;
                boolean z11 = d3Var5.f3180n;
                f(null);
                d3 d3Var6 = this.L;
                if (d3Var6 != null && d3Var6.f3180n != z11) {
                    d3Var6.f3180n = z11;
                }
                this.C = z11;
                u0();
                i1();
                d3 d3Var7 = this.L;
                int i12 = d3Var7.f3173e;
                if (i12 != -1) {
                    this.F = i12;
                    a3Var.f3110c = d3Var7.f3181o;
                } else {
                    a3Var.f3110c = this.D;
                }
                if (d3Var7.f3177k > 1) {
                    nVar.f587h = d3Var7.f3178l;
                    nVar.f588i = d3Var7.f3179m;
                }
            } else {
                i1();
                a3Var.f3110c = this.D;
            }
            if (p2Var.f3369g || (i6 = this.F) == -1) {
                z9 = false;
            } else if (i6 < 0 || i6 >= p2Var.b()) {
                this.F = -1;
                this.G = Integer.MIN_VALUE;
                z9 = false;
            } else {
                d3 d3Var8 = this.L;
                if (d3Var8 == null || d3Var8.f3173e == -1 || d3Var8.f3175i < 1) {
                    View viewU = u(this.F);
                    if (viewU != null) {
                        a3Var.f3108a = this.D ? V0() : U0();
                        if (this.G != Integer.MIN_VALUE) {
                            if (a3Var.f3110c) {
                                a3Var.f3109b = (this.f3095x.h() - this.G) - this.f3095x.d(viewU);
                            } else {
                                a3Var.f3109b = (this.f3095x.j() + this.G) - this.f3095x.f(viewU);
                            }
                        } else if (this.f3095x.e(viewU) > this.f3095x.k()) {
                            a3Var.f3109b = a3Var.f3110c ? this.f3095x.h() : this.f3095x.j();
                        } else {
                            int iF = this.f3095x.f(viewU) - this.f3095x.j();
                            if (iF < 0) {
                                a3Var.f3109b = -iF;
                            } else {
                                int iH2 = this.f3095x.h() - this.f3095x.d(viewU);
                                if (iH2 < 0) {
                                    a3Var.f3109b = iH2;
                                } else {
                                    a3Var.f3109b = Integer.MIN_VALUE;
                                }
                            }
                        }
                    } else {
                        int i13 = this.F;
                        a3Var.f3108a = i13;
                        int i14 = this.G;
                        if (i14 == Integer.MIN_VALUE) {
                            boolean z12 = J0(i13) == 1;
                            a3Var.f3110c = z12;
                            a3Var.f3109b = z12 ? staggeredGridLayoutManager.f3095x.h() : staggeredGridLayoutManager.f3095x.j();
                        } else if (a3Var.f3110c) {
                            a3Var.f3109b = staggeredGridLayoutManager.f3095x.h() - i14;
                        } else {
                            a3Var.f3109b = staggeredGridLayoutManager.f3095x.j() + i14;
                        }
                        a3Var.f3111d = true;
                    }
                } else {
                    a3Var.f3109b = Integer.MIN_VALUE;
                    a3Var.f3108a = this.F;
                }
                z9 = true;
            }
            if (!z9) {
                if (this.J) {
                    int iB = p2Var.b();
                    int iA = A();
                    while (true) {
                        iA--;
                        if (iA < 0) {
                            iK = 0;
                            break;
                        }
                        iK = x1.K(z(iA));
                        if (iK >= 0 && iK < iB) {
                            break;
                        }
                    }
                } else {
                    int iB2 = p2Var.b();
                    int iA2 = A();
                    int i15 = 0;
                    while (true) {
                        if (i15 >= iA2) {
                            iK = 0;
                            break;
                        }
                        int iK2 = x1.K(z(i15));
                        if (iK2 >= 0 && iK2 < iB2) {
                            iK = iK2;
                            break;
                        }
                        i15++;
                    }
                }
                a3Var.f3108a = iK;
                a3Var.f3109b = Integer.MIN_VALUE;
            }
            a3Var.f3112e = true;
        }
        if (this.L == null && this.F == -1 && (a3Var.f3110c != this.J || a1() != this.K)) {
            nVar.a();
            a3Var.f3111d = true;
        }
        if (A() > 0 && ((d3Var = this.L) == null || d3Var.f3175i < 1)) {
            if (a3Var.f3111d) {
                for (int i16 = 0; i16 < this.f3094v; i16++) {
                    this.w[i16].b();
                    int i17 = a3Var.f3109b;
                    if (i17 != Integer.MIN_VALUE) {
                        e3 e3Var2 = this.w[i16];
                        e3Var2.f3199b = i17;
                        e3Var2.f3200c = i17;
                    }
                }
            } else if (z10 || (iArr2 = a3Var.f3113f) == null || iArr2.length < this.f3094v) {
                if (!z10 && (iArr = a3Var.f3113f) != null && iArr.length < this.f3094v) {
                    Log.w("StaggeredGridLManager", "mSpanReferenceLines length(" + a3Var.f3113f.length + ") smaller than SpanCount(" + this.f3094v + ")");
                }
                for (int i18 = 0; i18 < this.f3094v; i18++) {
                    e3 e3Var3 = this.w[i18];
                    boolean z13 = this.D;
                    int i19 = a3Var.f3109b;
                    int iF2 = z13 ? e3Var3.f(Integer.MIN_VALUE) : e3Var3.i(Integer.MIN_VALUE);
                    e3Var3.b();
                    if (iF2 != Integer.MIN_VALUE) {
                        StaggeredGridLayoutManager staggeredGridLayoutManager2 = e3Var3.f3203f;
                        if ((!z13 || iF2 >= staggeredGridLayoutManager2.f3095x.h()) && (z13 || iF2 <= staggeredGridLayoutManager2.f3095x.j())) {
                            if (i19 != Integer.MIN_VALUE) {
                                iF2 += i19;
                            }
                            e3Var3.f3200c = iF2;
                            e3Var3.f3199b = iF2;
                        }
                    }
                }
                e3[] e3VarArr = this.w;
                int length = e3VarArr.length;
                int[] iArr3 = a3Var.f3113f;
                if (iArr3 == null || iArr3.length < length) {
                    a3Var.f3113f = new int[staggeredGridLayoutManager.w.length];
                }
                for (int i20 = 0; i20 < length; i20++) {
                    a3Var.f3113f[i20] = e3VarArr[i20].i(Integer.MIN_VALUE);
                }
            } else {
                for (int i21 = 0; i21 < this.f3094v; i21++) {
                    e3 e3Var4 = this.w[i21];
                    e3Var4.b();
                    int i22 = a3Var.f3113f[i21];
                    e3Var4.f3199b = i22;
                    e3Var4.f3200c = i22;
                }
            }
        }
        t(f2Var);
        o0 o0Var = this.B;
        o0Var.f3341a = false;
        int iK3 = this.f3096y.k();
        this.A = iK3 / this.f3094v;
        View.MeasureSpec.makeMeasureSpec(iK3, this.f3096y.i());
        m1(a3Var.f3108a, p2Var);
        if (a3Var.f3110c) {
            l1(-1);
            O0(f2Var, o0Var, p2Var);
            l1(1);
            o0Var.f3343c = a3Var.f3108a + o0Var.f3344d;
            O0(f2Var, o0Var, p2Var);
        } else {
            l1(1);
            O0(f2Var, o0Var, p2Var);
            l1(-1);
            o0Var.f3343c = a3Var.f3108a + o0Var.f3344d;
            O0(f2Var, o0Var, p2Var);
        }
        if (this.f3096y.i() != 1073741824) {
            int iA3 = A();
            float fMax = 0.0f;
            for (int i23 = 0; i23 < iA3; i23++) {
                View viewZ = z(i23);
                float fE = this.f3096y.e(viewZ);
                if (fE >= fMax) {
                    ((b3) viewZ.getLayoutParams()).getClass();
                    fMax = Math.max(fMax, fE);
                }
            }
            int i24 = this.A;
            int iRound = Math.round(fMax * this.f3094v);
            if (this.f3096y.i() == Integer.MIN_VALUE) {
                iRound = Math.min(iRound, this.f3096y.k());
            }
            this.A = iRound / this.f3094v;
            View.MeasureSpec.makeMeasureSpec(iRound, this.f3096y.i());
            if (this.A != i24) {
                for (int i25 = 0; i25 < iA3; i25++) {
                    View viewZ2 = z(i25);
                    b3 b3Var = (b3) viewZ2.getLayoutParams();
                    b3Var.getClass();
                    if (a1() && this.f3097z == 1) {
                        int i26 = this.f3094v;
                        int i27 = b3Var.f3127k.f3202e;
                        viewZ2.offsetLeftAndRight(((-((i26 - 1) - i27)) * this.A) - ((-((i26 - 1) - i27)) * i24));
                    } else {
                        int i28 = b3Var.f3127k.f3202e;
                        int i29 = this.A * i28;
                        int i30 = i28 * i24;
                        if (this.f3097z == 1) {
                            viewZ2.offsetLeftAndRight(i29 - i30);
                        } else {
                            viewZ2.offsetTopAndBottom(i29 - i30);
                        }
                    }
                }
            }
        }
        if (A() > 0) {
            if (this.D) {
                S0(f2Var, p2Var, true);
                T0(f2Var, p2Var, false);
            } else {
                T0(f2Var, p2Var, true);
                S0(f2Var, p2Var, false);
            }
        }
        if (z2 && !p2Var.f3369g) {
            if ((this.I == 0 || A() <= 0 || Z0() == null) ? false : true) {
                RecyclerView recyclerView = this.f3504h;
                if (recyclerView != null) {
                    recyclerView.removeCallbacks(this.Q);
                }
                z3 = K0();
            }
        }
        if (p2Var.f3369g) {
            a3Var.a();
        }
        this.J = a3Var.f3110c;
        this.K = a1();
        if (z3) {
            a3Var.a();
            c1(f2Var, p2Var, false);
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final void d0(int i6, int i10) {
        Y0(i6, i10, 1);
    }

    public final boolean d1(int i6) {
        if (this.f3097z == 0) {
            return (i6 == -1) != this.D;
        }
        return ((i6 == -1) == this.D) == a1();
    }

    @Override // androidx.recyclerview.widget.x1
    public final void e0() {
        this.H.a();
        u0();
    }

    public final void e1(int i6, p2 p2Var) {
        int iU0;
        int i10;
        if (i6 > 0) {
            iU0 = V0();
            i10 = 1;
        } else {
            iU0 = U0();
            i10 = -1;
        }
        o0 o0Var = this.B;
        o0Var.f3341a = true;
        m1(iU0, p2Var);
        l1(i10);
        o0Var.f3343c = iU0 + o0Var.f3344d;
        o0Var.f3342b = Math.abs(i6);
    }

    @Override // androidx.recyclerview.widget.x1
    public final void f(String str) {
        if (this.L == null) {
            super.f(str);
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final void f0(int i6, int i10) {
        Y0(i6, i10, 8);
    }

    public final void f1(f2 f2Var, o0 o0Var) {
        int iMin;
        if (!o0Var.f3341a || o0Var.f3349i) {
            return;
        }
        if (o0Var.f3342b == 0) {
            if (o0Var.f3345e == -1) {
                g1(o0Var.f3347g, f2Var);
                return;
            } else {
                h1(o0Var.f3346f, f2Var);
                return;
            }
        }
        int i6 = 1;
        if (o0Var.f3345e == -1) {
            int i10 = o0Var.f3346f;
            int i11 = this.w[0].i(i10);
            while (i6 < this.f3094v) {
                int i12 = this.w[i6].i(i10);
                if (i12 > i11) {
                    i11 = i12;
                }
                i6++;
            }
            int i13 = i10 - i11;
            g1(i13 < 0 ? o0Var.f3347g : o0Var.f3347g - Math.min(i13, o0Var.f3342b), f2Var);
            return;
        }
        int i14 = o0Var.f3347g;
        int iF = this.w[0].f(i14);
        while (i6 < this.f3094v) {
            int iF2 = this.w[i6].f(i14);
            if (iF2 < iF) {
                iF = iF2;
            }
            i6++;
        }
        int i15 = iF - o0Var.f3347g;
        if (i15 < 0) {
            iMin = o0Var.f3346f;
        } else {
            iMin = Math.min(i15, o0Var.f3342b) + o0Var.f3346f;
        }
        h1(iMin, f2Var);
    }

    @Override // androidx.recyclerview.widget.x1
    public final void g0(int i6, int i10) {
        Y0(i6, i10, 2);
    }

    public final void g1(int i6, f2 f2Var) {
        for (int iA = A() - 1; iA >= 0; iA--) {
            View viewZ = z(iA);
            if (this.f3095x.f(viewZ) < i6 || this.f3095x.n(viewZ) < i6) {
                return;
            }
            b3 b3Var = (b3) viewZ.getLayoutParams();
            b3Var.getClass();
            if (b3Var.f3127k.f3198a.size() == 1) {
                return;
            }
            e3 e3Var = b3Var.f3127k;
            ArrayList arrayList = e3Var.f3198a;
            int size = arrayList.size();
            View view = (View) arrayList.remove(size - 1);
            b3 b3VarH = e3.h(view);
            b3VarH.f3127k = null;
            if (b3VarH.c() || b3VarH.b()) {
                e3Var.f3201d -= e3Var.f3203f.f3095x.e(view);
            }
            if (size == 1) {
                e3Var.f3199b = Integer.MIN_VALUE;
            }
            e3Var.f3200c = Integer.MIN_VALUE;
            s0(viewZ, f2Var);
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final boolean h() {
        return this.f3097z == 0;
    }

    public final void h1(int i6, f2 f2Var) {
        while (A() > 0) {
            View viewZ = z(0);
            if (this.f3095x.d(viewZ) > i6 || this.f3095x.m(viewZ) > i6) {
                return;
            }
            b3 b3Var = (b3) viewZ.getLayoutParams();
            b3Var.getClass();
            if (b3Var.f3127k.f3198a.size() == 1) {
                return;
            }
            e3 e3Var = b3Var.f3127k;
            ArrayList arrayList = e3Var.f3198a;
            View view = (View) arrayList.remove(0);
            b3 b3VarH = e3.h(view);
            b3VarH.f3127k = null;
            if (arrayList.size() == 0) {
                e3Var.f3200c = Integer.MIN_VALUE;
            }
            if (b3VarH.c() || b3VarH.b()) {
                e3Var.f3201d -= e3Var.f3203f.f3095x.e(view);
            }
            e3Var.f3199b = Integer.MIN_VALUE;
            s0(viewZ, f2Var);
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final boolean i() {
        return this.f3097z == 1;
    }

    @Override // androidx.recyclerview.widget.x1
    public final void i0(RecyclerView recyclerView, int i6, int i10) {
        Y0(i6, i10, 4);
    }

    public final void i1() {
        if (this.f3097z == 1 || !a1()) {
            this.D = this.C;
        } else {
            this.D = !this.C;
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final boolean j(y1 y1Var) {
        return y1Var instanceof b3;
    }

    @Override // androidx.recyclerview.widget.x1
    public final void j0(f2 f2Var, p2 p2Var) {
        c1(f2Var, p2Var, true);
    }

    public final int j1(int i6, f2 f2Var, p2 p2Var) {
        if (A() == 0 || i6 == 0) {
            return 0;
        }
        e1(i6, p2Var);
        o0 o0Var = this.B;
        int iO0 = O0(f2Var, o0Var, p2Var);
        if (o0Var.f3342b >= iO0) {
            i6 = i6 < 0 ? -iO0 : iO0;
        }
        this.f3095x.o(-i6);
        this.J = this.D;
        RecyclerView recyclerView = this.f3504h;
        if (recyclerView != null) {
            recyclerView.showGoToTop();
        }
        o0Var.f3342b = 0;
        f1(f2Var, o0Var);
        return i6;
    }

    @Override // androidx.recyclerview.widget.x1
    public final void k0(p2 p2Var) {
        this.F = -1;
        this.G = Integer.MIN_VALUE;
        this.L = null;
        this.N.a();
    }

    public final void k1(int i6, boolean z2) {
        d3 d3Var = this.L;
        if (d3Var != null) {
            d3Var.f3176j = null;
            d3Var.f3175i = 0;
            d3Var.f3173e = -1;
            d3Var.f3174h = -1;
        }
        this.F = i6;
        this.G = 0;
        RecyclerView recyclerView = this.f3504h;
        if (recyclerView != null) {
            recyclerView.showGoToTop();
        }
        if (z2) {
            this.H.a();
        }
        u0();
    }

    @Override // androidx.recyclerview.widget.x1
    public final void l(int i6, int i10, p2 p2Var, d0 d0Var) {
        o0 o0Var;
        int iF;
        int i11;
        if (this.f3097z != 0) {
            i6 = i10;
        }
        if (A() == 0 || i6 == 0) {
            return;
        }
        e1(i6, p2Var);
        int[] iArr = this.P;
        if (iArr == null || iArr.length < this.f3094v) {
            this.P = new int[this.f3094v];
        }
        int i12 = 0;
        int i13 = 0;
        while (true) {
            int i14 = this.f3094v;
            o0Var = this.B;
            if (i12 >= i14) {
                break;
            }
            if (o0Var.f3344d == -1) {
                iF = o0Var.f3346f;
                i11 = this.w[i12].i(iF);
            } else {
                iF = this.w[i12].f(o0Var.f3347g);
                i11 = o0Var.f3347g;
            }
            int i15 = iF - i11;
            if (i15 >= 0) {
                this.P[i13] = i15;
                i13++;
            }
            i12++;
        }
        Arrays.sort(this.P, 0, i13);
        for (int i16 = 0; i16 < i13; i16++) {
            int i17 = o0Var.f3343c;
            if (!(i17 >= 0 && i17 < p2Var.b())) {
                return;
            }
            d0Var.a(o0Var.f3343c, this.P[i16]);
            o0Var.f3343c += o0Var.f3344d;
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final void l0(Parcelable parcelable) {
        if (parcelable instanceof d3) {
            d3 d3Var = (d3) parcelable;
            this.L = d3Var;
            if (this.F != -1) {
                d3Var.f3176j = null;
                d3Var.f3175i = 0;
                d3Var.f3173e = -1;
                d3Var.f3174h = -1;
                d3Var.f3176j = null;
                d3Var.f3175i = 0;
                d3Var.f3177k = 0;
                d3Var.f3178l = null;
                d3Var.f3179m = null;
            }
            u0();
        }
    }

    public final void l1(int i6) {
        o0 o0Var = this.B;
        o0Var.f3345e = i6;
        o0Var.f3344d = this.D != (i6 == -1) ? -1 : 1;
    }

    @Override // androidx.recyclerview.widget.x1
    public final Parcelable m0() {
        int i6;
        int iJ;
        int[] iArr;
        d3 d3Var = this.L;
        if (d3Var != null) {
            return new d3(d3Var);
        }
        d3 d3Var2 = new d3();
        d3Var2.f3180n = this.C;
        d3Var2.f3181o = this.J;
        d3Var2.f3182p = this.K;
        android.support.v4.media.n nVar = this.H;
        if (nVar == null || (iArr = (int[]) nVar.f587h) == null) {
            d3Var2.f3177k = 0;
        } else {
            d3Var2.f3178l = iArr;
            d3Var2.f3177k = iArr.length;
            d3Var2.f3179m = (List) nVar.f588i;
        }
        if (A() > 0) {
            d3Var2.f3173e = this.J ? V0() : U0();
            View viewP0 = this.D ? P0(true) : Q0(true);
            d3Var2.f3174h = viewP0 != null ? x1.K(viewP0) : -1;
            int i10 = this.f3094v;
            d3Var2.f3175i = i10;
            d3Var2.f3176j = new int[i10];
            for (int i11 = 0; i11 < this.f3094v; i11++) {
                if (this.J) {
                    i6 = this.w[i11].f(Integer.MIN_VALUE);
                    if (i6 != Integer.MIN_VALUE) {
                        iJ = this.f3095x.h();
                        i6 -= iJ;
                    }
                } else {
                    i6 = this.w[i11].i(Integer.MIN_VALUE);
                    if (i6 != Integer.MIN_VALUE) {
                        iJ = this.f3095x.j();
                        i6 -= iJ;
                    }
                }
                d3Var2.f3176j[i11] = i6;
            }
        } else {
            d3Var2.f3173e = -1;
            d3Var2.f3174h = -1;
            d3Var2.f3175i = 0;
        }
        return d3Var2;
    }

    public final void m1(int i6, p2 p2Var) {
        int iK;
        int iK2;
        int i10;
        o0 o0Var = this.B;
        boolean z2 = false;
        o0Var.f3342b = 0;
        o0Var.f3343c = i6;
        u0 u0Var = this.f3507k;
        if (!(u0Var != null && u0Var.f3465e) || (i10 = p2Var.f3363a) == -1) {
            iK = 0;
            iK2 = 0;
        } else {
            if (this.D == (i10 < i6)) {
                iK = this.f3095x.k();
                iK2 = 0;
            } else {
                iK2 = this.f3095x.k();
                iK = 0;
            }
        }
        RecyclerView recyclerView = this.f3504h;
        if (recyclerView != null && recyclerView.mClipToPadding) {
            o0Var.f3346f = this.f3095x.j() - iK2;
            o0Var.f3347g = this.f3095x.h() + iK;
        } else {
            o0Var.f3347g = this.f3095x.g() + iK;
            o0Var.f3346f = -iK2;
        }
        o0Var.f3348h = false;
        o0Var.f3341a = true;
        if (this.f3095x.i() == 0 && this.f3095x.g() == 0) {
            z2 = true;
        }
        o0Var.f3349i = z2;
    }

    @Override // androidx.recyclerview.widget.x1
    public final int n(p2 p2Var) {
        return L0(p2Var);
    }

    @Override // androidx.recyclerview.widget.x1
    public final void n0(int i6) {
        if (i6 == 0) {
            K0();
        }
    }

    public final void n1(e3 e3Var, int i6, int i10) {
        int i11 = e3Var.f3201d;
        int i12 = e3Var.f3202e;
        if (i6 != -1) {
            int i13 = e3Var.f3200c;
            if (i13 == Integer.MIN_VALUE) {
                e3Var.a();
                i13 = e3Var.f3200c;
            }
            if (i13 - i11 >= i10) {
                this.E.set(i12, false);
                return;
            }
            return;
        }
        int i14 = e3Var.f3199b;
        if (i14 == Integer.MIN_VALUE) {
            View view = (View) e3Var.f3198a.get(0);
            b3 b3VarH = e3.h(view);
            e3Var.f3199b = e3Var.f3203f.f3095x.f(view);
            b3VarH.getClass();
            i14 = e3Var.f3199b;
        }
        if (i14 + i11 <= i10) {
            this.E.set(i12, false);
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final int o(p2 p2Var) {
        return M0(p2Var);
    }

    @Override // androidx.recyclerview.widget.x1
    public final int p(p2 p2Var) {
        return N0(p2Var);
    }

    @Override // androidx.recyclerview.widget.x1
    public final int q(p2 p2Var) {
        return L0(p2Var);
    }

    @Override // androidx.recyclerview.widget.x1
    public final int r(p2 p2Var) {
        return M0(p2Var);
    }

    @Override // androidx.recyclerview.widget.x1
    public final int s(p2 p2Var) {
        return N0(p2Var);
    }

    @Override // androidx.recyclerview.widget.x1
    public final y1 v() {
        return this.f3097z == 0 ? new b3(-2, -1) : new b3(-1, -2);
    }

    @Override // androidx.recyclerview.widget.x1
    public final int v0(int i6, f2 f2Var, p2 p2Var) {
        return j1(i6, f2Var, p2Var);
    }

    @Override // androidx.recyclerview.widget.x1
    public final y1 w(Context context, AttributeSet attributeSet) {
        return new b3(context, attributeSet);
    }

    @Override // androidx.recyclerview.widget.x1
    public final void w0(int i6) {
        d3 d3Var = this.L;
        if (d3Var != null && d3Var.f3173e != i6) {
            d3Var.f3176j = null;
            d3Var.f3175i = 0;
            d3Var.f3173e = -1;
            d3Var.f3174h = -1;
        }
        this.F = i6;
        this.G = Integer.MIN_VALUE;
        RecyclerView recyclerView = this.f3504h;
        if (recyclerView != null) {
            recyclerView.showGoToTop();
        }
        u0();
    }

    @Override // androidx.recyclerview.widget.x1
    public final y1 x(ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof ViewGroup.MarginLayoutParams ? new b3((ViewGroup.MarginLayoutParams) layoutParams) : new b3(layoutParams);
    }

    @Override // androidx.recyclerview.widget.x1
    public final int x0(int i6, f2 f2Var, p2 p2Var) {
        return j1(i6, f2Var, p2Var);
    }
}
