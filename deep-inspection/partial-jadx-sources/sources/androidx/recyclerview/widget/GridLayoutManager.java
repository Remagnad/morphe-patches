package androidx.recyclerview.widget;

import android.content.Context;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.util.Log;
import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import android.widget.GridView;
import java.util.Arrays;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public class GridLayoutManager extends LinearLayoutManager {
    public boolean L;
    public int M;
    public int[] N;
    public View[] O;
    public final SparseIntArray P;
    public final SparseIntArray Q;
    public i0 R;
    public final Rect S;

    public GridLayoutManager(Context context, AttributeSet attributeSet, int i6, int i10) {
        super(context, attributeSet, i6, i10);
        this.L = false;
        this.M = -1;
        this.P = new SparseIntArray();
        this.Q = new SparseIntArray();
        this.R = new g0();
        this.S = new Rect();
        w1(x1.L(context, attributeSet, i6, i10).f3495b);
    }

    @Override // androidx.recyclerview.widget.x1
    public final void A0(Rect rect, int i6, int i10) {
        int iK;
        int iK2;
        if (this.N == null) {
            super.A0(rect, i6, i10);
        }
        int I = I() + H();
        int iG = G() + J();
        if (this.f3090v == 1) {
            int iHeight = rect.height() + iG;
            RecyclerView recyclerView = this.f3504h;
            WeakHashMap weakHashMap = y0.y0.f25901a;
            iK2 = x1.k(i10, iHeight, y0.k0.d(recyclerView));
            int[] iArr = this.N;
            iK = x1.k(i6, iArr[iArr.length - 1] + I, y0.k0.e(this.f3504h));
        } else {
            int iWidth = rect.width() + I;
            RecyclerView recyclerView2 = this.f3504h;
            WeakHashMap weakHashMap2 = y0.y0.f25901a;
            iK = x1.k(i6, iWidth, y0.k0.e(recyclerView2));
            int[] iArr2 = this.N;
            iK2 = x1.k(i10, iArr2[iArr2.length - 1] + iG, y0.k0.d(this.f3504h));
        }
        this.f3504h.setMeasuredDimension(iK, iK2);
    }

    @Override // androidx.recyclerview.widget.x1
    public final int C(f2 f2Var, p2 p2Var) {
        if (this.f3090v == 1) {
            if (p2Var.b() < 1) {
                return this.M;
            }
            return (s1(p2Var.b() - 1, f2Var, p2Var) + 1 != 1 || p2Var.b() >= this.M) ? this.M : p2Var.b();
        }
        if (p2Var.b() < 1) {
            return 0;
        }
        return s1(p2Var.b() - 1, f2Var, p2Var) + 1;
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.x1
    public boolean I0() {
        return this.G == null && !this.L;
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager
    public final void K0(p2 p2Var, r0 r0Var, d0 d0Var) {
        int iC = this.M;
        for (int i6 = 0; i6 < this.M; i6++) {
            int i10 = r0Var.f3422d;
            if (!(i10 >= 0 && i10 < p2Var.b()) || iC <= 0) {
                return;
            }
            int i11 = r0Var.f3422d;
            d0Var.a(i11, Math.max(0, r0Var.f3425g));
            iC -= this.R.c(i11);
            r0Var.f3422d += r0Var.f3423e;
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final int N(f2 f2Var, p2 p2Var) {
        if (this.f3090v == 0) {
            return this.M;
        }
        if (p2Var.b() < 1) {
            return 0;
        }
        return s1(p2Var.b() - 1, f2Var, p2Var) + 1;
    }

    /* JADX WARN: Code duplicated, block: B:88:0x011d  */
    /* JADX WARN: Code duplicated, block: B:90:0x0123  */
    /* JADX WARN: Code duplicated, block: B:91:0x0134  */
    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.x1
    public final View Y(View view, int i6, f2 f2Var, p2 p2Var) {
        View viewFindContainingItemView;
        int iA;
        int i10;
        int iA2;
        View view2;
        View view3;
        int i11;
        boolean z2;
        f2 f2Var2 = f2Var;
        p2 p2Var2 = p2Var;
        RecyclerView recyclerView = this.f3504h;
        View view4 = null;
        if (recyclerView == null || (viewFindContainingItemView = recyclerView.findContainingItemView(view)) == null || this.f3503e.j(viewFindContainingItemView)) {
            viewFindContainingItemView = null;
        }
        if (viewFindContainingItemView == null) {
            return null;
        }
        h0 h0Var = (h0) viewFindContainingItemView.getLayoutParams();
        int i12 = h0Var.f3241k;
        int i13 = h0Var.f3242l + i12;
        if (super.Y(view, i6, f2Var, p2Var) == null) {
            return null;
        }
        if ((O0(i6) == 1) != this.A) {
            iA2 = A() - 1;
            iA = -1;
            i10 = -1;
        } else {
            iA = A();
            i10 = 1;
            iA2 = 0;
        }
        boolean z3 = this.f3090v == 1 && d1();
        int iS1 = s1(iA2, f2Var2, p2Var2);
        int i14 = -1;
        int i15 = -1;
        int i16 = i10;
        int iMin = 0;
        int iMin2 = 0;
        int i17 = iA2;
        View view5 = null;
        while (i17 != iA) {
            int i18 = iA;
            int iS2 = s1(i17, f2Var2, p2Var2);
            View viewZ = z(i17);
            if (viewZ == viewFindContainingItemView) {
                break;
            }
            if (!viewZ.hasFocusable() || iS2 == iS1) {
                h0 h0Var2 = (h0) viewZ.getLayoutParams();
                int i19 = h0Var2.f3241k;
                view2 = viewFindContainingItemView;
                int i20 = h0Var2.f3242l + i19;
                if (viewZ.hasFocusable() && i19 == i12 && i20 == i13) {
                    return viewZ;
                }
                if (!(viewZ.hasFocusable() && view4 == null) && (viewZ.hasFocusable() || view5 != null)) {
                    view3 = view5;
                    int iMin3 = Math.min(i20, i13) - Math.max(i19, i12);
                    if (!viewZ.hasFocusable()) {
                        if (view4 == null) {
                            i11 = iMin;
                            if (!(this.f3505i.k(viewZ) && this.f3506j.k(viewZ))) {
                                if (iMin3 <= iMin2) {
                                    if (iMin3 == iMin2) {
                                        if (z3 == (i19 > i14)) {
                                        }
                                    }
                                }
                                z2 = true;
                            }
                            if (z2) {
                                if (viewZ.hasFocusable()) {
                                    int i21 = h0Var2.f3241k;
                                    iMin = Math.min(i20, i13) - Math.max(i19, i12);
                                    i15 = i21;
                                    view5 = view3;
                                    view4 = viewZ;
                                } else {
                                    int i22 = h0Var2.f3241k;
                                    iMin2 = Math.min(i20, i13) - Math.max(i19, i12);
                                    i14 = i22;
                                    iMin = i11;
                                    view5 = viewZ;
                                }
                            }
                            i17 += i16;
                            f2Var2 = f2Var;
                            p2Var2 = p2Var;
                            iA = i18;
                            viewFindContainingItemView = view2;
                        }
                        z2 = false;
                        if (z2) {
                            if (viewZ.hasFocusable()) {
                                int i23 = h0Var2.f3241k;
                                iMin = Math.min(i20, i13) - Math.max(i19, i12);
                                i15 = i23;
                                view5 = view3;
                                view4 = viewZ;
                            } else {
                                int i24 = h0Var2.f3241k;
                                iMin2 = Math.min(i20, i13) - Math.max(i19, i12);
                                i14 = i24;
                                iMin = i11;
                                view5 = viewZ;
                            }
                        }
                        i17 += i16;
                        f2Var2 = f2Var;
                        p2Var2 = p2Var;
                        iA = i18;
                        viewFindContainingItemView = view2;
                    } else if (iMin3 <= iMin) {
                        if (iMin3 == iMin) {
                            if (z3 == (i19 > i15)) {
                            }
                            if (z2) {
                                if (viewZ.hasFocusable()) {
                                    int i25 = h0Var2.f3241k;
                                    iMin = Math.min(i20, i13) - Math.max(i19, i12);
                                    i15 = i25;
                                    view5 = view3;
                                    view4 = viewZ;
                                } else {
                                    int i26 = h0Var2.f3241k;
                                    iMin2 = Math.min(i20, i13) - Math.max(i19, i12);
                                    i14 = i26;
                                    iMin = i11;
                                    view5 = viewZ;
                                }
                            }
                            i17 += i16;
                            f2Var2 = f2Var;
                            p2Var2 = p2Var;
                            iA = i18;
                            viewFindContainingItemView = view2;
                        }
                    }
                    i11 = iMin;
                    z2 = false;
                    if (z2) {
                        if (viewZ.hasFocusable()) {
                            int i27 = h0Var2.f3241k;
                            iMin = Math.min(i20, i13) - Math.max(i19, i12);
                            i15 = i27;
                            view5 = view3;
                            view4 = viewZ;
                        } else {
                            int i28 = h0Var2.f3241k;
                            iMin2 = Math.min(i20, i13) - Math.max(i19, i12);
                            i14 = i28;
                            iMin = i11;
                            view5 = viewZ;
                        }
                    }
                    i17 += i16;
                    f2Var2 = f2Var;
                    p2Var2 = p2Var;
                    iA = i18;
                    viewFindContainingItemView = view2;
                } else {
                    view3 = view5;
                }
                i11 = iMin;
                z2 = true;
                if (z2) {
                    if (viewZ.hasFocusable()) {
                        int i29 = h0Var2.f3241k;
                        iMin = Math.min(i20, i13) - Math.max(i19, i12);
                        i15 = i29;
                        view5 = view3;
                        view4 = viewZ;
                    } else {
                        int i210 = h0Var2.f3241k;
                        iMin2 = Math.min(i20, i13) - Math.max(i19, i12);
                        i14 = i210;
                        iMin = i11;
                        view5 = viewZ;
                    }
                }
                i17 += i16;
                f2Var2 = f2Var;
                p2Var2 = p2Var;
                iA = i18;
                viewFindContainingItemView = view2;
            } else {
                if (view4 != null) {
                    break;
                }
                view2 = viewFindContainingItemView;
                view3 = view5;
                i11 = iMin;
            }
            iMin = i11;
            view5 = view3;
            i17 += i16;
            f2Var2 = f2Var;
            p2Var2 = p2Var;
            iA = i18;
            viewFindContainingItemView = view2;
        }
        return view4 != null ? view4 : view5;
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager
    public final View Y0(f2 f2Var, p2 p2Var, boolean z2, boolean z3) {
        int i6;
        int iA;
        int iA2 = A();
        int i10 = 1;
        if (z3) {
            iA = A() - 1;
            i6 = -1;
            i10 = -1;
        } else {
            i6 = iA2;
            iA = 0;
        }
        int iB = p2Var.b();
        P0();
        int iJ = this.f3091x.j();
        int iH = this.f3091x.h();
        View view = null;
        View view2 = null;
        while (iA != i6) {
            View viewZ = z(iA);
            int iK = x1.K(viewZ);
            if (iK >= 0 && iK < iB && t1(iK, f2Var, p2Var) == 0) {
                if (((y1) viewZ.getLayoutParams()).c()) {
                    if (view2 == null) {
                        view2 = viewZ;
                    }
                } else {
                    if (this.f3091x.f(viewZ) < iH && this.f3091x.d(viewZ) > iJ) {
                        return viewZ;
                    }
                    if (view == null) {
                        view = viewZ;
                    }
                }
            }
            iA += i10;
        }
        return view != null ? view : view2;
    }

    @Override // androidx.recyclerview.widget.x1
    public final void a0(f2 f2Var, p2 p2Var, z0.g gVar) {
        super.a0(f2Var, p2Var, gVar);
        gVar.h(GridView.class.getName());
    }

    @Override // androidx.recyclerview.widget.x1
    public final void c0(f2 f2Var, p2 p2Var, View view, z0.g gVar) {
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (!(layoutParams instanceof h0)) {
            b0(view, gVar);
            return;
        }
        h0 h0Var = (h0) layoutParams;
        int iS1 = s1(h0Var.a(), f2Var, p2Var);
        if (this.f3090v == 0) {
            gVar.j(y0.d(h0Var.f3241k, h0Var.f3242l, iS1, 1, false));
        } else {
            gVar.j(y0.d(iS1, 1, h0Var.f3241k, h0Var.f3242l, false));
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final void d0(int i6, int i10) {
        this.R.d();
        this.R.f3253b.clear();
    }

    @Override // androidx.recyclerview.widget.x1
    public final void e0() {
        this.R.d();
        this.R.f3253b.clear();
    }

    /* JADX WARN: Code duplicated, block: B:100:0x01c9  */
    /* JADX WARN: Code duplicated, block: B:102:0x01ce  */
    /* JADX WARN: Code duplicated, block: B:103:0x01d3  */
    /* JADX WARN: Code duplicated, block: B:106:0x01dd  */
    /* JADX WARN: Code duplicated, block: B:108:0x01ec  */
    /* JADX WARN: Code duplicated, block: B:110:0x01f2  */
    /* JADX WARN: Code duplicated, block: B:111:0x0209  */
    /* JADX WARN: Code duplicated, block: B:113:0x021e  */
    /* JADX WARN: Code duplicated, block: B:118:0x0244  */
    /* JADX WARN: Code duplicated, block: B:131:0x0113 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:134:0x013e A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:137:0x01ac A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:47:0x0098  */
    /* JADX WARN: Code duplicated, block: B:49:0x009b A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:50:0x009d  */
    /* JADX WARN: Code duplicated, block: B:51:0x00a1  */
    /* JADX WARN: Code duplicated, block: B:54:0x00a8 A[LOOP:1: B:53:0x00a6->B:54:0x00a8, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:57:0x00c8  */
    /* JADX WARN: Code duplicated, block: B:59:0x00d0 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:60:0x00d2  */
    /* JADX WARN: Code duplicated, block: B:61:0x00d7  */
    /* JADX WARN: Code duplicated, block: B:62:0x00dc  */
    /* JADX WARN: Code duplicated, block: B:64:0x00df  */
    /* JADX WARN: Code duplicated, block: B:65:0x00e5  */
    /* JADX WARN: Code duplicated, block: B:68:0x00f9  */
    /* JADX WARN: Code duplicated, block: B:71:0x0112  */
    /* JADX WARN: Code duplicated, block: B:74:0x0118  */
    /* JADX WARN: Code duplicated, block: B:76:0x012b  */
    /* JADX WARN: Code duplicated, block: B:78:0x013d  */
    /* JADX WARN: Code duplicated, block: B:82:0x0144  */
    /* JADX WARN: Code duplicated, block: B:84:0x0150  */
    /* JADX WARN: Code duplicated, block: B:86:0x017b  */
    /* JADX WARN: Code duplicated, block: B:87:0x018b  */
    /* JADX WARN: Code duplicated, block: B:90:0x01a7  */
    /* JADX WARN: Code duplicated, block: B:91:0x01ab  */
    /* JADX WARN: Code duplicated, block: B:95:0x01b7  */
    /* JADX WARN: Code duplicated, block: B:97:0x01bc  */
    /* JADX WARN: Code duplicated, block: B:98:0x01c1  */
    @Override // androidx.recyclerview.widget.LinearLayoutManager
    public final void e1(f2 f2Var, p2 p2Var, r0 r0Var, q0 q0Var) {
        int i6;
        int i10;
        int i11;
        int i12;
        int i13;
        float f10;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        int i20;
        int i21;
        int iP;
        View view;
        h0 h0Var;
        int iH;
        int iP2;
        int i22;
        View view2;
        h0 h0Var2;
        int i23;
        int i24;
        int iR1;
        int iB;
        int iB2;
        int i25;
        int iE;
        View view3;
        boolean z2;
        int iE2;
        float fP;
        View viewB;
        z0 z0Var = this.f3091x;
        int i26 = z0Var.f3559d;
        x1 x1Var = z0Var.f3105a;
        switch (i26) {
            case 0:
                i6 = x1Var.f3515s;
                break;
            default:
                i6 = x1Var.f3514r;
                break;
        }
        boolean z3 = i6 != 1073741824;
        int i27 = A() > 0 ? this.N[this.M] : 0;
        if (z3) {
            x1();
        }
        boolean z9 = r0Var.f3423e == 1;
        int iT1 = this.M;
        if (!z9) {
            iT1 = t1(r0Var.f3422d, f2Var, p2Var) + u1(r0Var.f3422d, f2Var, p2Var);
        }
        for (int i28 = 0; i28 < this.M; i28++) {
            int i29 = r0Var.f3422d;
            if ((i29 >= 0 && i29 < p2Var.b()) && iT1 > 0) {
                int i30 = r0Var.f3422d;
                int iU1 = u1(i30, f2Var, p2Var);
                if (iU1 > this.M) {
                    throw new IllegalArgumentException(com.honeyspace.ui.common.parser.a.l(android.support.v4.media.e.s("Item at position ", i30, " requires ", iU1, " spans but GridLayoutManager has only "), this.M, " spans."));
                }
                iT1 -= iU1;
                if (iT1 >= 0 && (viewB = r0Var.b(f2Var)) != null) {
                    this.O[i28] = viewB;
                }
            }
            if (i28 == 0) {
                q0Var.f3383b = true;
                return;
            }
            if (z9) {
                i12 = 1;
                i11 = i28;
                i10 = 0;
            } else {
                i10 = i28 - 1;
                i11 = -1;
                i12 = -1;
            }
            i13 = 0;
            while (i10 != i11) {
                View view4 = this.O[i10];
                h0 h0Var3 = (h0) view4.getLayoutParams();
                int iU2 = u1(x1.K(view4), f2Var, p2Var);
                h0Var3.f3242l = iU2;
                h0Var3.f3241k = i13;
                i13 += iU2;
                i10 += i12;
            }
            f10 = 0.0f;
            i15 = 0;
            for (i14 = 0; i14 < i28; i14++) {
                view3 = this.O[i14];
                if (r0Var.f3429k == null) {
                    z2 = false;
                    if (z9) {
                        e(view3, -1, true);
                    } else {
                        e(view3, 0, true);
                    }
                } else if (z9) {
                    d(view3);
                    z2 = false;
                } else {
                    z2 = false;
                    e(view3, 0, false);
                }
                g(this.S, view3);
                v1(view3, i6, z2);
                iE2 = this.f3091x.e(view3);
                if (iE2 > i15) {
                    i15 = iE2;
                }
                fP = (this.f3091x.p(view3) * 1.0f) / ((h0) view3.getLayoutParams()).f3242l;
                if (fP > f10) {
                    f10 = fP;
                }
            }
            if (z3) {
                q1(Math.max(Math.round(f10 * this.M), i27));
                i15 = 0;
                for (i25 = 0; i25 < i28; i25++) {
                    View view5 = this.O[i25];
                    v1(view5, 1073741824, true);
                    iE = this.f3091x.e(view5);
                    if (iE > i15) {
                        i15 = iE;
                    }
                }
            }
            for (i16 = 0; i16 < i28; i16++) {
                view2 = this.O[i16];
                if (this.f3091x.e(view2) != i15) {
                    h0Var2 = (h0) view2.getLayoutParams();
                    Rect rect = h0Var2.f3553h;
                    i23 = rect.top + rect.bottom + ((ViewGroup.MarginLayoutParams) h0Var2).topMargin + ((ViewGroup.MarginLayoutParams) h0Var2).bottomMargin;
                    i24 = rect.left + rect.right + ((ViewGroup.MarginLayoutParams) h0Var2).leftMargin + ((ViewGroup.MarginLayoutParams) h0Var2).rightMargin;
                    iR1 = r1(h0Var2.f3241k, h0Var2.f3242l);
                    if (this.f3090v == 1) {
                        iB2 = x1.B(iR1, 1073741824, i24, ((ViewGroup.MarginLayoutParams) h0Var2).width, false);
                        iB = View.MeasureSpec.makeMeasureSpec(i15 - i23, 1073741824);
                    } else {
                        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(i15 - i24, 1073741824);
                        iB = x1.B(iR1, 1073741824, i23, ((ViewGroup.MarginLayoutParams) h0Var2).height, false);
                        iB2 = iMakeMeasureSpec;
                    }
                    if (F0(view2, iB2, iB, (y1) view2.getLayoutParams())) {
                        view2.measure(iB2, iB);
                    }
                }
            }
            i17 = 0;
            q0Var.f3382a = i15;
            if (this.f3090v == 1) {
                if (r0Var.f3424f == -1) {
                    iP = r0Var.f3420b;
                    i22 = iP - i15;
                } else {
                    i22 = r0Var.f3420b;
                    iP = i22 + i15;
                }
                i20 = i22;
                i18 = 0;
                i21 = 0;
            } else {
                if (r0Var.f3424f == -1) {
                    i19 = r0Var.f3420b;
                    i18 = i19 - i15;
                } else {
                    i18 = r0Var.f3420b;
                    i19 = i18 + i15;
                }
                i20 = 0;
                i21 = 0;
                i17 = i19;
                iP = 0;
            }
            while (i21 < i28) {
                view = this.O[i21];
                h0Var = (h0) view.getLayoutParams();
                if (this.f3090v == 1) {
                    if (d1()) {
                        iP2 = H() + this.N[this.M - h0Var.f3241k];
                        iH = iP2 - this.f3091x.p(view);
                    } else {
                        iH = this.N[h0Var.f3241k] + H();
                        iP2 = this.f3091x.p(view) + iH;
                    }
                    i17 = iP2;
                    i18 = iH;
                } else {
                    int iJ = J() + this.N[h0Var.f3241k];
                    i20 = iJ;
                    iP = this.f3091x.p(view) + iJ;
                }
                x1.S(view, i18, i20, i17, iP);
                if (h0Var.c() || h0Var.b()) {
                    q0Var.f3384c = true;
                }
                q0Var.f3385d = view.hasFocusable() | q0Var.f3385d;
                i21++;
            }
            Arrays.fill(this.O, (Object) null);
        }
        if (i28 == 0) {
            q0Var.f3383b = true;
            return;
        }
        if (z9) {
            i12 = 1;
            i11 = i28;
            i10 = 0;
        } else {
            i10 = i28 - 1;
            i11 = -1;
            i12 = -1;
        }
        i13 = 0;
        while (i10 != i11) {
            View view6 = this.O[i10];
            h0 h0Var4 = (h0) view6.getLayoutParams();
            int iU3 = u1(x1.K(view6), f2Var, p2Var);
            h0Var4.f3242l = iU3;
            h0Var4.f3241k = i13;
            i13 += iU3;
            i10 += i12;
        }
        f10 = 0.0f;
        i15 = 0;
        while (i14 < i28) {
            view3 = this.O[i14];
            if (r0Var.f3429k == null) {
                z2 = false;
                if (z9) {
                    e(view3, -1, true);
                } else {
                    e(view3, 0, true);
                }
            } else if (z9) {
                d(view3);
                z2 = false;
            } else {
                z2 = false;
                e(view3, 0, false);
            }
            g(this.S, view3);
            v1(view3, i6, z2);
            iE2 = this.f3091x.e(view3);
            if (iE2 > i15) {
                i15 = iE2;
            }
            fP = (this.f3091x.p(view3) * 1.0f) / ((h0) view3.getLayoutParams()).f3242l;
            if (fP > f10) {
                f10 = fP;
            }
        }
        if (z3) {
            q1(Math.max(Math.round(f10 * this.M), i27));
            i15 = 0;
            while (i25 < i28) {
                View view7 = this.O[i25];
                v1(view7, 1073741824, true);
                iE = this.f3091x.e(view7);
                if (iE > i15) {
                    i15 = iE;
                }
            }
        }
        while (i16 < i28) {
            view2 = this.O[i16];
            if (this.f3091x.e(view2) != i15) {
                h0Var2 = (h0) view2.getLayoutParams();
                Rect rect2 = h0Var2.f3553h;
                i23 = rect2.top + rect2.bottom + ((ViewGroup.MarginLayoutParams) h0Var2).topMargin + ((ViewGroup.MarginLayoutParams) h0Var2).bottomMargin;
                i24 = rect2.left + rect2.right + ((ViewGroup.MarginLayoutParams) h0Var2).leftMargin + ((ViewGroup.MarginLayoutParams) h0Var2).rightMargin;
                iR1 = r1(h0Var2.f3241k, h0Var2.f3242l);
                if (this.f3090v == 1) {
                    iB2 = x1.B(iR1, 1073741824, i24, ((ViewGroup.MarginLayoutParams) h0Var2).width, false);
                    iB = View.MeasureSpec.makeMeasureSpec(i15 - i23, 1073741824);
                } else {
                    int iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(i15 - i24, 1073741824);
                    iB = x1.B(iR1, 1073741824, i23, ((ViewGroup.MarginLayoutParams) h0Var2).height, false);
                    iB2 = iMakeMeasureSpec2;
                }
                if (F0(view2, iB2, iB, (y1) view2.getLayoutParams())) {
                    view2.measure(iB2, iB);
                }
            }
        }
        i17 = 0;
        q0Var.f3382a = i15;
        if (this.f3090v == 1) {
            if (r0Var.f3424f == -1) {
                iP = r0Var.f3420b;
                i22 = iP - i15;
            } else {
                i22 = r0Var.f3420b;
                iP = i22 + i15;
            }
            i20 = i22;
            i18 = 0;
            i21 = 0;
        } else {
            if (r0Var.f3424f == -1) {
                i19 = r0Var.f3420b;
                i18 = i19 - i15;
            } else {
                i18 = r0Var.f3420b;
                i19 = i18 + i15;
            }
            i20 = 0;
            i21 = 0;
            i17 = i19;
            iP = 0;
        }
        while (i21 < i28) {
            view = this.O[i21];
            h0Var = (h0) view.getLayoutParams();
            if (this.f3090v == 1) {
                if (d1()) {
                    iP2 = H() + this.N[this.M - h0Var.f3241k];
                    iH = iP2 - this.f3091x.p(view);
                } else {
                    iH = this.N[h0Var.f3241k] + H();
                    iP2 = this.f3091x.p(view) + iH;
                }
                i17 = iP2;
                i18 = iH;
            } else {
                int iJ2 = J() + this.N[h0Var.f3241k];
                i20 = iJ2;
                iP = this.f3091x.p(view) + iJ2;
            }
            x1.S(view, i18, i20, i17, iP);
            if (h0Var.c()) {
                q0Var.f3384c = true;
            } else {
                q0Var.f3384c = true;
            }
            q0Var.f3385d = view.hasFocusable() | q0Var.f3385d;
            i21++;
        }
        Arrays.fill(this.O, (Object) null);
    }

    @Override // androidx.recyclerview.widget.x1
    public final void f0(int i6, int i10) {
        this.R.d();
        this.R.f3253b.clear();
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager
    public final void f1(f2 f2Var, p2 p2Var, p0 p0Var, int i6) {
        x1();
        if (p2Var.b() > 0 && !p2Var.f3369g) {
            boolean z2 = i6 == 1;
            int iT1 = t1(p0Var.f3357b, f2Var, p2Var);
            if (z2) {
                while (iT1 > 0) {
                    int i10 = p0Var.f3357b;
                    if (i10 <= 0) {
                        break;
                    }
                    int i11 = i10 - 1;
                    p0Var.f3357b = i11;
                    iT1 = t1(i11, f2Var, p2Var);
                }
            } else {
                int iB = p2Var.b() - 1;
                int i12 = p0Var.f3357b;
                while (i12 < iB) {
                    int i13 = i12 + 1;
                    int iT2 = t1(i13, f2Var, p2Var);
                    if (iT2 <= iT1) {
                        break;
                    }
                    i12 = i13;
                    iT1 = iT2;
                }
                p0Var.f3357b = i12;
            }
        }
        View[] viewArr = this.O;
        if (viewArr == null || viewArr.length != this.M) {
            this.O = new View[this.M];
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final void g0(int i6, int i10) {
        this.R.d();
        this.R.f3253b.clear();
    }

    @Override // androidx.recyclerview.widget.x1
    public final void i0(RecyclerView recyclerView, int i6, int i10) {
        this.R.d();
        this.R.f3253b.clear();
    }

    @Override // androidx.recyclerview.widget.x1
    public final boolean j(y1 y1Var) {
        return y1Var instanceof h0;
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.x1
    public void j0(f2 f2Var, p2 p2Var) {
        boolean z2 = p2Var.f3369g;
        SparseIntArray sparseIntArray = this.Q;
        SparseIntArray sparseIntArray2 = this.P;
        if (z2) {
            int iA = A();
            for (int i6 = 0; i6 < iA; i6++) {
                h0 h0Var = (h0) z(i6).getLayoutParams();
                int iA2 = h0Var.a();
                sparseIntArray2.put(iA2, h0Var.f3242l);
                sparseIntArray.put(iA2, h0Var.f3241k);
            }
        }
        super.j0(f2Var, p2Var);
        sparseIntArray2.clear();
        sparseIntArray.clear();
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.x1
    public void k0(p2 p2Var) {
        super.k0(p2Var);
        this.L = false;
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager
    public final void m1(boolean z2) {
        if (z2) {
            throw new UnsupportedOperationException("GridLayoutManager does not support stack from end. Consider using reverse layout");
        }
        super.m1(false);
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.x1
    public final int o(p2 p2Var) {
        return M0(p2Var);
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.x1
    public final int p(p2 p2Var) {
        return N0(p2Var);
    }

    public final void q1(int i6) {
        int i10;
        int[] iArr = this.N;
        int i11 = this.M;
        if (iArr == null || iArr.length != i11 + 1 || iArr[iArr.length - 1] != i6) {
            iArr = new int[i11 + 1];
        }
        int i12 = 0;
        iArr[0] = 0;
        int i13 = i6 / i11;
        int i14 = i6 % i11;
        int i15 = 0;
        for (int i16 = 1; i16 <= i11; i16++) {
            i12 += i14;
            if (i12 <= 0 || i11 - i12 >= i14) {
                i10 = i13;
            } else {
                i10 = i13 + 1;
                i12 -= i11;
            }
            i15 += i10;
            iArr[i16] = i15;
        }
        this.N = iArr;
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.x1
    public final int r(p2 p2Var) {
        return M0(p2Var);
    }

    public final int r1(int i6, int i10) {
        if (this.f3090v != 1 || !d1()) {
            int[] iArr = this.N;
            return iArr[i10 + i6] - iArr[i6];
        }
        int[] iArr2 = this.N;
        int i11 = this.M;
        return iArr2[i11 - i6] - iArr2[(i11 - i6) - i10];
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.x1
    public final int s(p2 p2Var) {
        return N0(p2Var);
    }

    public final int s1(int i6, f2 f2Var, p2 p2Var) {
        if (!p2Var.f3369g) {
            return this.R.a(i6, this.M);
        }
        int iB = f2Var.b(i6);
        if (iB != -1) {
            return this.R.a(iB, this.M);
        }
        Log.w("GridLayoutManager", "Cannot find span size for pre layout position. " + i6);
        return 0;
    }

    public final int t1(int i6, f2 f2Var, p2 p2Var) {
        if (!p2Var.f3369g) {
            return this.R.b(i6, this.M);
        }
        int i10 = this.Q.get(i6, -1);
        if (i10 != -1) {
            return i10;
        }
        int iB = f2Var.b(i6);
        if (iB != -1) {
            return this.R.b(iB, this.M);
        }
        Log.w("GridLayoutManager", "Cannot find span size for pre layout position. It is not cached, not in the adapter. Pos:" + i6);
        return 0;
    }

    public final int u1(int i6, f2 f2Var, p2 p2Var) {
        if (!p2Var.f3369g) {
            return this.R.c(i6);
        }
        int i10 = this.P.get(i6, -1);
        if (i10 != -1) {
            return i10;
        }
        int iB = f2Var.b(i6);
        if (iB != -1) {
            return this.R.c(iB);
        }
        Log.w("GridLayoutManager", "Cannot find span size for pre layout position. It is not cached, not in the adapter. Pos:" + i6);
        return 1;
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.x1
    public final y1 v() {
        return this.f3090v == 0 ? new h0(-2, -1) : new h0(-1, -2);
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.x1
    public final int v0(int i6, f2 f2Var, p2 p2Var) {
        x1();
        View[] viewArr = this.O;
        if (viewArr == null || viewArr.length != this.M) {
            this.O = new View[this.M];
        }
        return super.v0(i6, f2Var, p2Var);
    }

    public final void v1(View view, int i6, boolean z2) {
        int iB;
        int iB2;
        h0 h0Var = (h0) view.getLayoutParams();
        Rect rect = h0Var.f3553h;
        int i10 = rect.top + rect.bottom + ((ViewGroup.MarginLayoutParams) h0Var).topMargin + ((ViewGroup.MarginLayoutParams) h0Var).bottomMargin;
        int i11 = rect.left + rect.right + ((ViewGroup.MarginLayoutParams) h0Var).leftMargin + ((ViewGroup.MarginLayoutParams) h0Var).rightMargin;
        int iR1 = r1(h0Var.f3241k, h0Var.f3242l);
        if (this.f3090v == 1) {
            iB2 = x1.B(iR1, i6, i11, ((ViewGroup.MarginLayoutParams) h0Var).width, false);
            iB = x1.B(this.f3091x.k(), this.f3515s, i10, ((ViewGroup.MarginLayoutParams) h0Var).height, true);
        } else {
            int iB3 = x1.B(iR1, i6, i10, ((ViewGroup.MarginLayoutParams) h0Var).height, false);
            int iB4 = x1.B(this.f3091x.k(), this.f3514r, i11, ((ViewGroup.MarginLayoutParams) h0Var).width, true);
            iB = iB3;
            iB2 = iB4;
        }
        y1 y1Var = (y1) view.getLayoutParams();
        if (z2 ? F0(view, iB2, iB, y1Var) : D0(view, iB2, iB, y1Var)) {
            view.measure(iB2, iB);
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final y1 w(Context context, AttributeSet attributeSet) {
        return new h0(context, attributeSet);
    }

    public final void w1(int i6) {
        if (i6 == this.M) {
            return;
        }
        this.L = true;
        if (i6 < 1) {
            throw new IllegalArgumentException(android.support.v4.media.e.l("Span count should be at least 1. Provided ", i6));
        }
        this.M = i6;
        this.R.d();
        u0();
    }

    @Override // androidx.recyclerview.widget.x1
    public final y1 x(ViewGroup.LayoutParams layoutParams) {
        return layoutParams instanceof ViewGroup.MarginLayoutParams ? new h0((ViewGroup.MarginLayoutParams) layoutParams) : new h0(layoutParams);
    }

    @Override // androidx.recyclerview.widget.LinearLayoutManager, androidx.recyclerview.widget.x1
    public final int x0(int i6, f2 f2Var, p2 p2Var) {
        x1();
        View[] viewArr = this.O;
        if (viewArr == null || viewArr.length != this.M) {
            this.O = new View[this.M];
        }
        return super.x0(i6, f2Var, p2Var);
    }

    public final void x1() {
        int iG;
        int iJ;
        if (this.f3090v == 1) {
            iG = this.f3516t - I();
            iJ = H();
        } else {
            iG = this.f3517u - G();
            iJ = J();
        }
        q1(iG - iJ);
    }

    public GridLayoutManager(int i6) {
        this.L = false;
        this.M = -1;
        this.P = new SparseIntArray();
        this.Q = new SparseIntArray();
        this.R = new g0();
        this.S = new Rect();
        w1(i6);
    }

    public GridLayoutManager(int i6, int i10, boolean z2) {
        super(i10, z2);
        this.L = false;
        this.M = -1;
        this.P = new SparseIntArray();
        this.Q = new SparseIntArray();
        this.R = new g0();
        this.S = new Rect();
        w1(i6);
    }
}
