package com.google.android.flexbox;

import android.content.Context;
import android.graphics.PointF;
import android.graphics.Rect;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.SparseArray;
import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.a1;
import androidx.recyclerview.widget.c1;
import androidx.recyclerview.widget.f2;
import androidx.recyclerview.widget.j;
import androidx.recyclerview.widget.o2;
import androidx.recyclerview.widget.p2;
import androidx.recyclerview.widget.u0;
import androidx.recyclerview.widget.w1;
import androidx.recyclerview.widget.x1;
import androidx.recyclerview.widget.y1;
import androidx.recyclerview.widget.z0;
import java.util.ArrayList;
import java.util.List;
import r5.a;
import r5.c;
import r5.d;
import r5.e;
import r5.f;
import r5.g;
import r5.h;
import r5.i;

/* JADX INFO: loaded from: classes.dex */
public class FlexboxLayoutManager extends x1 implements a, o2 {
    public static final Rect U = new Rect();
    public boolean A;
    public boolean B;
    public f2 E;
    public p2 F;
    public h G;
    public z0 I;
    public z0 J;
    public i K;
    public final Context Q;
    public View R;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f4935v;
    public int w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f4936x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f4937y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final int f4938z = -1;
    public List C = new ArrayList();
    public final e D = new e(this);
    public final f H = new f(this);
    public int L = -1;
    public int M = Integer.MIN_VALUE;
    public int N = Integer.MIN_VALUE;
    public int O = Integer.MIN_VALUE;
    public final SparseArray P = new SparseArray();
    public int S = -1;
    public final d T = new d();

    public FlexboxLayoutManager(Context context) {
        h1(0);
        i1();
        g1(4);
        this.Q = context;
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

    private boolean k1(View view, int i6, int i10, g gVar) {
        return (!view.isLayoutRequested() && this.f3510n && R(view.getWidth(), i6, ((ViewGroup.MarginLayoutParams) gVar).width) && R(view.getHeight(), i10, ((ViewGroup.MarginLayoutParams) gVar).height)) ? false : true;
    }

    @Override // androidx.recyclerview.widget.x1
    public final void G0(RecyclerView recyclerView, p2 p2Var, int i6) {
        u0 u0Var = new u0(recyclerView.getContext());
        u0Var.f3461a = i6;
        H0(u0Var);
    }

    public final int J0(p2 p2Var) {
        if (A() == 0) {
            return 0;
        }
        int iB = p2Var.b();
        M0();
        View viewO0 = O0(iB);
        View viewQ0 = Q0(iB);
        if (p2Var.b() == 0 || viewO0 == null || viewQ0 == null) {
            return 0;
        }
        return Math.min(this.I.k(), this.I.d(viewQ0) - this.I.f(viewO0));
    }

    public final int K0(p2 p2Var) {
        if (A() == 0) {
            return 0;
        }
        int iB = p2Var.b();
        View viewO0 = O0(iB);
        View viewQ0 = Q0(iB);
        if (p2Var.b() != 0 && viewO0 != null && viewQ0 != null) {
            int iK = x1.K(viewO0);
            int iK2 = x1.K(viewQ0);
            int iAbs = Math.abs(this.I.d(viewQ0) - this.I.f(viewO0));
            int[] iArr = this.D.f21205c;
            int i6 = iArr[iK];
            if (i6 != 0 && i6 != -1) {
                return Math.round((i6 * (iAbs / ((iArr[iK2] - i6) + 1))) + (this.I.j() - this.I.f(viewO0)));
            }
        }
        return 0;
    }

    public final int L0(p2 p2Var) {
        if (A() == 0) {
            return 0;
        }
        int iB = p2Var.b();
        View viewO0 = O0(iB);
        View viewQ0 = Q0(iB);
        if (p2Var.b() == 0 || viewO0 == null || viewQ0 == null) {
            return 0;
        }
        View viewS0 = S0(0, A());
        int iK = viewS0 == null ? -1 : x1.K(viewS0);
        View viewS1 = S0(A() - 1, -1);
        return (int) ((Math.abs(this.I.d(viewQ0) - this.I.f(viewO0)) / (((viewS1 != null ? x1.K(viewS1) : -1) - iK) + 1)) * p2Var.b());
    }

    public final void M0() {
        if (this.I != null) {
            return;
        }
        if (e1()) {
            if (this.w == 0) {
                this.I = a1.a(this);
                this.J = a1.c(this);
                return;
            } else {
                this.I = a1.c(this);
                this.J = a1.a(this);
                return;
            }
        }
        if (this.w == 0) {
            this.I = a1.c(this);
            this.J = a1.a(this);
        } else {
            this.I = a1.a(this);
            this.J = a1.c(this);
        }
    }

    /* JADX WARN: Code duplicated, block: B:123:0x02d3  */
    /* JADX WARN: Code duplicated, block: B:125:0x02d9  */
    /* JADX WARN: Code duplicated, block: B:126:0x02e7  */
    /* JADX WARN: Code duplicated, block: B:128:0x0301  */
    /* JADX WARN: Code duplicated, block: B:131:0x031c  */
    /* JADX WARN: Code duplicated, block: B:132:0x0324  */
    /* JADX WARN: Code duplicated, block: B:135:0x033d  */
    /* JADX WARN: Code duplicated, block: B:137:0x0341  */
    /* JADX WARN: Code duplicated, block: B:138:0x0366  */
    /* JADX WARN: Code duplicated, block: B:139:0x038c  */
    /* JADX WARN: Code duplicated, block: B:141:0x0398  */
    /* JADX WARN: Code duplicated, block: B:142:0x03b6  */
    /* JADX WARN: Code duplicated, block: B:66:0x0120  */
    /* JADX WARN: Code duplicated, block: B:68:0x0126  */
    /* JADX WARN: Code duplicated, block: B:69:0x0131  */
    /* JADX WARN: Code duplicated, block: B:71:0x013a  */
    /* JADX WARN: Code duplicated, block: B:72:0x0141  */
    /* JADX WARN: Code duplicated, block: B:75:0x0161  */
    /* JADX WARN: Code duplicated, block: B:78:0x0180  */
    /* JADX WARN: Code duplicated, block: B:79:0x01af  */
    public final int N0(f2 f2Var, p2 p2Var, h hVar) {
        int i6;
        boolean z2;
        float f10;
        float f11;
        float f12;
        float f13;
        float fMax;
        int i10;
        float fO;
        int i11;
        int i12;
        int i13;
        int i14;
        View viewZ0;
        float f14;
        int i15;
        int i16;
        g gVar;
        float fO2;
        float fY;
        int iF;
        int iM;
        boolean z3;
        View view;
        int i17;
        int i18;
        float f15;
        float f16;
        float f17;
        float f18;
        float F;
        float fMax2;
        int i19;
        int i20;
        int i21;
        View viewZ1;
        int i22;
        int i23;
        g gVar2;
        float F2;
        float fM;
        int iO;
        int i24;
        int i25 = hVar.f21230f;
        if (i25 != Integer.MIN_VALUE) {
            int i26 = hVar.f21225a;
            if (i26 < 0) {
                hVar.f21230f = i25 + i26;
            }
            f1(f2Var, hVar);
        }
        int i27 = hVar.f21225a;
        boolean zE1 = e1();
        int i28 = i27;
        int i29 = 0;
        while (true) {
            if (i28 <= 0 && !this.G.f21226b) {
                break;
            }
            List list = this.C;
            int i30 = hVar.f21228d;
            if (!(i30 >= 0 && i30 < p2Var.b() && (i24 = hVar.f21227c) >= 0 && i24 < list.size())) {
                break;
            }
            c cVar = (c) this.C.get(hVar.f21227c);
            hVar.f21228d = cVar.f21197k;
            boolean zE2 = e1();
            Rect rect = U;
            e eVar = this.D;
            f fVar = this.H;
            if (zE2) {
                int iH = H();
                int I = I();
                int i31 = this.f3516t;
                int i32 = hVar.f21229e;
                if (hVar.f21233i == -1) {
                    i32 -= cVar.f21189c;
                }
                int i33 = hVar.f21228d;
                int i34 = this.f4936x;
                if (i34 == 0) {
                    f15 = iH;
                    f16 = i31 - I;
                } else if (i34 != 1) {
                    if (i34 == 2) {
                        float f19 = (i31 - cVar.f21187a) / 2.0f;
                        f15 = iH + f19;
                        f16 = (i31 - I) - f19;
                    } else if (i34 == 3) {
                        f15 = iH;
                        int i35 = cVar.f21190d;
                        f17 = (i31 - cVar.f21187a) / (i35 != 1 ? i35 - 1 : 1.0f);
                        f16 = i31 - I;
                    } else if (i34 == 4) {
                        int i36 = cVar.f21190d;
                        f17 = i36 != 0 ? (i31 - cVar.f21187a) / i36 : 0.0f;
                        float f20 = iH;
                        float f21 = f17 / 2.0f;
                        f15 = f20 + f21;
                        f16 = (i31 - I) - f21;
                    } else {
                        if (i34 != 5) {
                            throw new IllegalStateException("Invalid justifyContent is set: " + this.f4936x);
                        }
                        int i37 = cVar.f21190d;
                        f17 = i37 != 0 ? (i31 - cVar.f21187a) / (i37 + 1) : 0.0f;
                        f15 = iH + f17;
                        f16 = (i31 - I) - f17;
                    }
                    float f22 = fVar.f21211d;
                    f18 = f15 - f22;
                    F = f16 - f22;
                    fMax2 = Math.max(f17, 0.0f);
                    i19 = cVar.f21190d;
                    i20 = i33;
                    i21 = 0;
                    while (i20 < i33 + i19) {
                        viewZ1 = Z0(i20);
                        if (viewZ1 == null) {
                            i32 = i32;
                            i20 = i20;
                        } else {
                            if (hVar.f21233i == 1) {
                                g(rect, viewZ1);
                                d(viewZ1);
                            } else {
                                g(rect, viewZ1);
                                e(viewZ1, i21, false);
                                i21++;
                            }
                            int i38 = i21;
                            long j10 = eVar.f21206d[i20];
                            i22 = (int) j10;
                            i23 = (int) (j10 >> 32);
                            gVar2 = (g) viewZ1.getLayoutParams();
                            if (k1(viewZ1, i22, i23, gVar2)) {
                                viewZ1.measure(i22, i23);
                            }
                            F2 = f18 + x1.F(viewZ1) + ((ViewGroup.MarginLayoutParams) gVar2).leftMargin;
                            fM = F - (x1.M(viewZ1) + ((ViewGroup.MarginLayoutParams) gVar2).rightMargin);
                            iO = x1.O(viewZ1) + i32;
                            if (this.A) {
                                this.D.l(viewZ1, cVar, Math.round(fM) - viewZ1.getMeasuredWidth(), iO, Math.round(fM), viewZ1.getMeasuredHeight() + iO);
                            } else {
                                this.D.l(viewZ1, cVar, Math.round(F2), iO, viewZ1.getMeasuredWidth() + Math.round(F2), viewZ1.getMeasuredHeight() + iO);
                            }
                            float fM2 = x1.M(viewZ1) + viewZ1.getMeasuredWidth() + ((ViewGroup.MarginLayoutParams) gVar2).rightMargin + fMax2 + F2;
                            F = fM - ((x1.F(viewZ1) + (viewZ1.getMeasuredWidth() + ((ViewGroup.MarginLayoutParams) gVar2).leftMargin)) + fMax2);
                            f18 = fM2;
                            i21 = i38;
                        }
                        i20++;
                        eVar = eVar;
                        i33 = i33;
                        i19 = i19;
                        i32 = i32;
                    }
                    hVar.f21227c += this.G.f21233i;
                    i14 = cVar.f21189c;
                    z2 = zE1;
                    i13 = i29;
                } else {
                    int i39 = cVar.f21187a;
                    f16 = i39 - iH;
                    f15 = (i31 - i39) + I;
                }
                f17 = 0.0f;
                float f23 = fVar.f21211d;
                f18 = f15 - f23;
                F = f16 - f23;
                fMax2 = Math.max(f17, 0.0f);
                i19 = cVar.f21190d;
                i20 = i33;
                i21 = 0;
                while (i20 < i33 + i19) {
                    viewZ1 = Z0(i20);
                    if (viewZ1 == null) {
                        i32 = i32;
                        i20 = i20;
                    } else {
                        if (hVar.f21233i == 1) {
                            g(rect, viewZ1);
                            d(viewZ1);
                        } else {
                            g(rect, viewZ1);
                            e(viewZ1, i21, false);
                            i21++;
                        }
                        int i310 = i21;
                        long j11 = eVar.f21206d[i20];
                        i22 = (int) j11;
                        i23 = (int) (j11 >> 32);
                        gVar2 = (g) viewZ1.getLayoutParams();
                        if (k1(viewZ1, i22, i23, gVar2)) {
                            viewZ1.measure(i22, i23);
                        }
                        F2 = f18 + x1.F(viewZ1) + ((ViewGroup.MarginLayoutParams) gVar2).leftMargin;
                        fM = F - (x1.M(viewZ1) + ((ViewGroup.MarginLayoutParams) gVar2).rightMargin);
                        iO = x1.O(viewZ1) + i32;
                        if (this.A) {
                            this.D.l(viewZ1, cVar, Math.round(fM) - viewZ1.getMeasuredWidth(), iO, Math.round(fM), viewZ1.getMeasuredHeight() + iO);
                        } else {
                            this.D.l(viewZ1, cVar, Math.round(F2), iO, viewZ1.getMeasuredWidth() + Math.round(F2), viewZ1.getMeasuredHeight() + iO);
                        }
                        float fM3 = x1.M(viewZ1) + viewZ1.getMeasuredWidth() + ((ViewGroup.MarginLayoutParams) gVar2).rightMargin + fMax2 + F2;
                        F = fM - ((x1.F(viewZ1) + (viewZ1.getMeasuredWidth() + ((ViewGroup.MarginLayoutParams) gVar2).leftMargin)) + fMax2);
                        f18 = fM3;
                        i21 = i310;
                    }
                    i20++;
                    eVar = eVar;
                    i33 = i33;
                    i19 = i19;
                    i32 = i32;
                }
                hVar.f21227c += this.G.f21233i;
                i14 = cVar.f21189c;
                z2 = zE1;
                i13 = i29;
            } else {
                int iJ = J();
                int iG = G();
                int i40 = this.f3517u;
                int i41 = hVar.f21229e;
                if (hVar.f21233i == -1) {
                    int i42 = cVar.f21189c;
                    int i43 = i41 - i42;
                    i6 = i41 + i42;
                    i41 = i43;
                } else {
                    i6 = i41;
                }
                int i44 = hVar.f21228d;
                int i45 = this.f4936x;
                if (i45 != 0) {
                    z2 = zE1;
                    if (i45 != 1) {
                        if (i45 == 2) {
                            float f24 = (i40 - cVar.f21187a) / 2.0f;
                            f10 = iJ + f24;
                            f11 = (i40 - iG) - f24;
                        } else if (i45 == 3) {
                            f10 = iJ;
                            int i46 = cVar.f21190d;
                            f12 = (i40 - cVar.f21187a) / (i46 != 1 ? i46 - 1 : 1.0f);
                            f11 = i40 - iG;
                        } else if (i45 == 4) {
                            int i47 = cVar.f21190d;
                            f12 = i47 != 0 ? (i40 - cVar.f21187a) / i47 : 0.0f;
                            float f25 = f12 / 2.0f;
                            f10 = iJ + f25;
                            f11 = (i40 - iG) - f25;
                        } else {
                            if (i45 != 5) {
                                throw new IllegalStateException("Invalid justifyContent is set: " + this.f4936x);
                            }
                            int i48 = cVar.f21190d;
                            f12 = i48 != 0 ? (i40 - cVar.f21187a) / (i48 + 1) : 0.0f;
                            f10 = iJ + f12;
                            f11 = (i40 - iG) - f12;
                        }
                        float f26 = fVar.f21211d;
                        f13 = f10 - f26;
                        float f27 = f11 - f26;
                        fMax = Math.max(f12, 0.0f);
                        i10 = cVar.f21190d;
                        fO = f27;
                        i11 = i44;
                        i12 = 0;
                        while (i11 < i44 + i10) {
                            viewZ0 = Z0(i11);
                            if (viewZ0 == null) {
                                f14 = fMax;
                                i17 = i44;
                                i18 = i11;
                            } else {
                                f14 = fMax;
                                long j12 = eVar.f21206d[i11];
                                i15 = (int) j12;
                                i16 = (int) (j12 >> 32);
                                gVar = (g) viewZ0.getLayoutParams();
                                if (k1(viewZ0, i15, i16, gVar)) {
                                    viewZ0.measure(i15, i16);
                                }
                                fO2 = f13 + x1.O(viewZ0) + ((ViewGroup.MarginLayoutParams) gVar).topMargin;
                                fY = fO - (x1.y(viewZ0) + ((ViewGroup.MarginLayoutParams) gVar).rightMargin);
                                if (hVar.f21233i == 1) {
                                    g(rect, viewZ0);
                                    d(viewZ0);
                                } else {
                                    g(rect, viewZ0);
                                    e(viewZ0, i12, false);
                                    i12++;
                                }
                                iF = x1.F(viewZ0) + i41;
                                iM = i6 - x1.M(viewZ0);
                                z3 = this.A;
                                if (z3) {
                                    view = viewZ0;
                                    i17 = i44;
                                    i18 = i11;
                                    if (this.B) {
                                        this.D.m(view, cVar, z3, iF, Math.round(fY) - view.getMeasuredHeight(), view.getMeasuredWidth() + iF, Math.round(fY));
                                    } else {
                                        this.D.m(view, cVar, z3, iF, Math.round(fO2), view.getMeasuredWidth() + iF, view.getMeasuredHeight() + Math.round(fO2));
                                    }
                                } else if (this.B) {
                                    view = viewZ0;
                                    i17 = i44;
                                    i18 = i11;
                                    this.D.m(viewZ0, cVar, z3, iM - viewZ0.getMeasuredWidth(), Math.round(fY) - viewZ0.getMeasuredHeight(), iM, Math.round(fY));
                                } else {
                                    view = viewZ0;
                                    i17 = i44;
                                    i18 = i11;
                                    this.D.m(view, cVar, z3, iM - view.getMeasuredWidth(), Math.round(fO2), iM, view.getMeasuredHeight() + Math.round(fO2));
                                }
                                float fY2 = x1.y(view) + view.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) gVar).topMargin + f14 + fO2;
                                fO = fY - ((x1.O(view) + (view.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) gVar).bottomMargin)) + f14);
                                f13 = fY2;
                            }
                            i11 = i18 + 1;
                            i10 = i10;
                            i29 = i29;
                            fMax = f14;
                            i44 = i17;
                        }
                        i13 = i29;
                        hVar.f21227c += this.G.f21233i;
                        i14 = cVar.f21189c;
                    } else {
                        int i49 = cVar.f21187a;
                        float f28 = (i40 - i49) + iG;
                        f11 = i49 - iJ;
                        f10 = f28;
                    }
                } else {
                    z2 = zE1;
                    f10 = iJ;
                    f11 = i40 - iG;
                }
                f12 = 0.0f;
                float f29 = fVar.f21211d;
                f13 = f10 - f29;
                float f210 = f11 - f29;
                fMax = Math.max(f12, 0.0f);
                i10 = cVar.f21190d;
                fO = f210;
                i11 = i44;
                i12 = 0;
                while (i11 < i44 + i10) {
                    viewZ0 = Z0(i11);
                    if (viewZ0 == null) {
                        f14 = fMax;
                        i17 = i44;
                        i18 = i11;
                    } else {
                        f14 = fMax;
                        long j13 = eVar.f21206d[i11];
                        i15 = (int) j13;
                        i16 = (int) (j13 >> 32);
                        gVar = (g) viewZ0.getLayoutParams();
                        if (k1(viewZ0, i15, i16, gVar)) {
                            viewZ0.measure(i15, i16);
                        }
                        fO2 = f13 + x1.O(viewZ0) + ((ViewGroup.MarginLayoutParams) gVar).topMargin;
                        fY = fO - (x1.y(viewZ0) + ((ViewGroup.MarginLayoutParams) gVar).rightMargin);
                        if (hVar.f21233i == 1) {
                            g(rect, viewZ0);
                            d(viewZ0);
                        } else {
                            g(rect, viewZ0);
                            e(viewZ0, i12, false);
                            i12++;
                        }
                        iF = x1.F(viewZ0) + i41;
                        iM = i6 - x1.M(viewZ0);
                        z3 = this.A;
                        if (z3) {
                            view = viewZ0;
                            i17 = i44;
                            i18 = i11;
                            if (this.B) {
                                this.D.m(view, cVar, z3, iF, Math.round(fY) - view.getMeasuredHeight(), view.getMeasuredWidth() + iF, Math.round(fY));
                            } else {
                                this.D.m(view, cVar, z3, iF, Math.round(fO2), view.getMeasuredWidth() + iF, view.getMeasuredHeight() + Math.round(fO2));
                            }
                        } else if (this.B) {
                            view = viewZ0;
                            i17 = i44;
                            i18 = i11;
                            this.D.m(viewZ0, cVar, z3, iM - viewZ0.getMeasuredWidth(), Math.round(fY) - viewZ0.getMeasuredHeight(), iM, Math.round(fY));
                        } else {
                            view = viewZ0;
                            i17 = i44;
                            i18 = i11;
                            this.D.m(view, cVar, z3, iM - view.getMeasuredWidth(), Math.round(fO2), iM, view.getMeasuredHeight() + Math.round(fO2));
                        }
                        float fY3 = x1.y(view) + view.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) gVar).topMargin + f14 + fO2;
                        fO = fY - ((x1.O(view) + (view.getMeasuredHeight() + ((ViewGroup.MarginLayoutParams) gVar).bottomMargin)) + f14);
                        f13 = fY3;
                    }
                    i11 = i18 + 1;
                    i10 = i10;
                    i29 = i29;
                    fMax = f14;
                    i44 = i17;
                }
                i13 = i29;
                hVar.f21227c += this.G.f21233i;
                i14 = cVar.f21189c;
            }
            i29 = i13 + i14;
            if (z2 || !this.A) {
                hVar.f21229e += cVar.f21189c * hVar.f21233i;
            } else {
                hVar.f21229e -= cVar.f21189c * hVar.f21233i;
            }
            i28 -= cVar.f21189c;
            i27 = i27;
            zE1 = z2;
        }
        int i50 = i27;
        int i51 = i29;
        int i52 = hVar.f21225a - i51;
        hVar.f21225a = i52;
        int i53 = hVar.f21230f;
        if (i53 != Integer.MIN_VALUE) {
            int i54 = i53 + i51;
            hVar.f21230f = i54;
            if (i52 < 0) {
                hVar.f21230f = i54 + i52;
            }
            f1(f2Var, hVar);
        }
        return i50 - hVar.f21225a;
    }

    public final View O0(int i6) {
        View viewT0 = T0(0, A(), i6);
        if (viewT0 == null) {
            return null;
        }
        int i10 = this.D.f21205c[x1.K(viewT0)];
        if (i10 == -1) {
            return null;
        }
        return P0(viewT0, (c) this.C.get(i10));
    }

    /* JADX WARN: Code duplicated, block: B:17:0x003b  */
    public final View P0(View view, c cVar) {
        boolean zE1 = e1();
        int i6 = cVar.f21190d;
        for (int i10 = 1; i10 < i6; i10++) {
            View viewZ = z(i10);
            if (viewZ != null && viewZ.getVisibility() != 8) {
                if (!this.A || zE1) {
                    if (this.I.f(view) > this.I.f(viewZ)) {
                        view = viewZ;
                    }
                } else if (this.I.d(view) < this.I.d(viewZ)) {
                    view = viewZ;
                }
            }
        }
        return view;
    }

    @Override // androidx.recyclerview.widget.x1
    public final boolean Q() {
        return true;
    }

    public final View Q0(int i6) {
        View viewT0 = T0(A() - 1, -1, i6);
        if (viewT0 == null) {
            return null;
        }
        return R0(viewT0, (c) this.C.get(this.D.f21205c[x1.K(viewT0)]));
    }

    /* JADX WARN: Code duplicated, block: B:17:0x0047  */
    public final View R0(View view, c cVar) {
        boolean zE1 = e1();
        int iA = (A() - cVar.f21190d) - 1;
        for (int iA2 = A() - 2; iA2 > iA; iA2--) {
            View viewZ = z(iA2);
            if (viewZ != null && viewZ.getVisibility() != 8) {
                if (!this.A || zE1) {
                    if (this.I.d(view) < this.I.d(viewZ)) {
                        view = viewZ;
                    }
                } else if (this.I.f(view) > this.I.f(viewZ)) {
                    view = viewZ;
                }
            }
        }
        return view;
    }

    public final View S0(int i6, int i10) {
        int i11 = i10 > i6 ? 1 : -1;
        while (i6 != i10) {
            View viewZ = z(i6);
            int iH = H();
            int iJ = J();
            int I = this.f3516t - I();
            int iG = this.f3517u - G();
            int left = (viewZ.getLeft() - x1.F(viewZ)) - ((ViewGroup.MarginLayoutParams) ((y1) viewZ.getLayoutParams())).leftMargin;
            int top = (viewZ.getTop() - x1.O(viewZ)) - ((ViewGroup.MarginLayoutParams) ((y1) viewZ.getLayoutParams())).topMargin;
            int iM = x1.M(viewZ) + viewZ.getRight() + ((ViewGroup.MarginLayoutParams) ((y1) viewZ.getLayoutParams())).rightMargin;
            int iY = x1.y(viewZ) + viewZ.getBottom() + ((ViewGroup.MarginLayoutParams) ((y1) viewZ.getLayoutParams())).bottomMargin;
            boolean z2 = false;
            boolean z3 = left >= I || iM >= iH;
            boolean z9 = top >= iG || iY >= iJ;
            if (z3 && z9) {
                z2 = true;
            }
            if (z2) {
                return viewZ;
            }
            i6 += i11;
        }
        return null;
    }

    public final View T0(int i6, int i10, int i11) {
        int iK;
        M0();
        if (this.G == null) {
            this.G = new h();
        }
        int iJ = this.I.j();
        int iH = this.I.h();
        int i12 = i10 > i6 ? 1 : -1;
        View view = null;
        View view2 = null;
        while (i6 != i10) {
            View viewZ = z(i6);
            if (viewZ != null && (iK = x1.K(viewZ)) >= 0 && iK < i11) {
                if (((y1) viewZ.getLayoutParams()).c()) {
                    if (view2 == null) {
                        view2 = viewZ;
                    }
                } else {
                    if (this.I.f(viewZ) >= iJ && this.I.d(viewZ) <= iH) {
                        return viewZ;
                    }
                    if (view == null) {
                        view = viewZ;
                    }
                }
            }
            i6 += i12;
        }
        return view != null ? view : view2;
    }

    public final int U0(int i6, f2 f2Var, p2 p2Var, boolean z2) {
        int iC1;
        int iH;
        if (!e1() && this.A) {
            int iJ = i6 - this.I.j();
            if (iJ <= 0) {
                return 0;
            }
            iC1 = c1(iJ, f2Var, p2Var);
        } else {
            int iH2 = this.I.h() - i6;
            if (iH2 <= 0) {
                return 0;
            }
            iC1 = -c1(-iH2, f2Var, p2Var);
        }
        int i10 = i6 + iC1;
        if (!z2 || (iH = this.I.h() - i10) <= 0) {
            return iC1;
        }
        this.I.o(iH);
        return iH + iC1;
    }

    @Override // androidx.recyclerview.widget.x1
    public final void V() {
        p0();
    }

    public final int V0(int i6, f2 f2Var, p2 p2Var, boolean z2) {
        int iC1;
        int iJ;
        if (e1() || !this.A) {
            int iJ2 = i6 - this.I.j();
            if (iJ2 <= 0) {
                return 0;
            }
            iC1 = -c1(iJ2, f2Var, p2Var);
        } else {
            int iH = this.I.h() - i6;
            if (iH <= 0) {
                return 0;
            }
            iC1 = c1(-iH, f2Var, p2Var);
        }
        int i10 = i6 + iC1;
        if (!z2 || (iJ = i10 - this.I.j()) <= 0) {
            return iC1;
        }
        this.I.o(-iJ);
        return iC1 - iJ;
    }

    @Override // androidx.recyclerview.widget.x1
    public final void W(RecyclerView recyclerView) {
        this.R = (View) recyclerView.getParent();
    }

    public final int W0(int i6, int i10) {
        return x1.B(this.f3517u, this.f3515s, i6, i10, i());
    }

    @Override // androidx.recyclerview.widget.x1
    public final void X(RecyclerView recyclerView) {
    }

    public final int X0(int i6, int i10) {
        return x1.B(this.f3516t, this.f3514r, i6, i10, h());
    }

    public final int Y0(View view) {
        int iF;
        int iM;
        if (e1()) {
            iF = x1.O(view);
            iM = x1.y(view);
        } else {
            iF = x1.F(view);
            iM = x1.M(view);
        }
        return iM + iF;
    }

    public final View Z0(int i6) {
        View view = (View) this.P.get(i6);
        return view != null ? view : this.E.d(i6);
    }

    @Override // androidx.recyclerview.widget.o2
    public final PointF a(int i6) {
        View viewZ;
        if (A() == 0 || (viewZ = z(0)) == null) {
            return null;
        }
        int i10 = i6 < x1.K(viewZ) ? -1 : 1;
        return e1() ? new PointF(0.0f, i10) : new PointF(i10, 0.0f);
    }

    public final int a1() {
        return this.F.b();
    }

    @Override // r5.a
    public int b() {
        return this.f4938z;
    }

    public final int b1() {
        if (this.C.size() == 0) {
            return 0;
        }
        int size = this.C.size();
        int iMax = Integer.MIN_VALUE;
        for (int i6 = 0; i6 < size; i6++) {
            iMax = Math.max(iMax, ((c) this.C.get(i6)).f21187a);
        }
        return iMax;
    }

    @Override // r5.a
    public List c() {
        return this.C;
    }

    /* JADX WARN: Code duplicated, block: B:75:0x01e8  */
    public final int c1(int i6, f2 f2Var, p2 p2Var) {
        int i10;
        if (A() == 0 || i6 == 0) {
            return 0;
        }
        M0();
        this.G.f21234j = true;
        boolean z2 = !e1() && this.A;
        int i11 = (!z2 ? i6 > 0 : i6 < 0) ? -1 : 1;
        int iAbs = Math.abs(i6);
        this.G.f21233i = i11;
        boolean zE1 = e1();
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(this.f3516t, this.f3514r);
        int iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(this.f3517u, this.f3515s);
        boolean z3 = !zE1 && this.A;
        e eVar = this.D;
        if (i11 == 1) {
            View viewZ = z(A() - 1);
            if (viewZ != null) {
                this.G.f21229e = this.I.d(viewZ);
                int iK = x1.K(viewZ);
                View viewR0 = R0(viewZ, (c) this.C.get(eVar.f21205c[iK]));
                h hVar = this.G;
                hVar.f21232h = 1;
                int i12 = iK + 1;
                hVar.f21228d = i12;
                int[] iArr = eVar.f21205c;
                if (iArr.length <= i12) {
                    hVar.f21227c = -1;
                } else {
                    hVar.f21227c = iArr[i12];
                }
                if (z3) {
                    hVar.f21229e = this.I.f(viewR0);
                    this.G.f21230f = this.I.j() + (-this.I.f(viewR0));
                    h hVar2 = this.G;
                    hVar2.f21230f = Math.max(hVar2.f21230f, 0);
                } else {
                    hVar.f21229e = this.I.d(viewR0);
                    this.G.f21230f = this.I.d(viewR0) - this.I.h();
                }
                int i13 = this.G.f21227c;
                if ((i13 == -1 || i13 > this.C.size() - 1) && this.G.f21228d <= a1()) {
                    h hVar3 = this.G;
                    int i14 = iAbs - hVar3.f21230f;
                    d dVar = this.T;
                    dVar.f21201a = null;
                    dVar.f21202b = 0;
                    if (i14 > 0) {
                        if (zE1) {
                            this.D.b(dVar, iMakeMeasureSpec, iMakeMeasureSpec2, i14, hVar3.f21228d, -1, this.C);
                        } else {
                            this.D.b(dVar, iMakeMeasureSpec2, iMakeMeasureSpec, i14, hVar3.f21228d, -1, this.C);
                        }
                        eVar.e(iMakeMeasureSpec, iMakeMeasureSpec2, this.G.f21228d);
                        eVar.q(this.G.f21228d);
                    }
                }
                h hVar4 = this.G;
                hVar4.f21225a = iAbs - hVar4.f21230f;
            }
        } else {
            View viewZ2 = z(0);
            if (viewZ2 != null) {
                this.G.f21229e = this.I.f(viewZ2);
                int iK2 = x1.K(viewZ2);
                View viewP0 = P0(viewZ2, (c) this.C.get(eVar.f21205c[iK2]));
                h hVar5 = this.G;
                hVar5.f21232h = 1;
                int i15 = eVar.f21205c[iK2];
                if (i15 == -1) {
                    i15 = 0;
                }
                if (i15 > 0) {
                    this.G.f21228d = iK2 - ((c) this.C.get(i15 - 1)).f21190d;
                } else {
                    hVar5.f21228d = -1;
                }
                h hVar6 = this.G;
                hVar6.f21227c = i15 > 0 ? i15 - 1 : 0;
                if (z3) {
                    hVar6.f21229e = this.I.d(viewP0);
                    this.G.f21230f = this.I.d(viewP0) - this.I.h();
                    h hVar7 = this.G;
                    hVar7.f21230f = Math.max(hVar7.f21230f, 0);
                } else {
                    hVar6.f21229e = this.I.f(viewP0);
                    this.G.f21230f = this.I.j() + (-this.I.f(viewP0));
                }
                h hVar8 = this.G;
                hVar8.f21225a = iAbs - hVar8.f21230f;
            }
        }
        h hVar9 = this.G;
        int iN0 = N0(f2Var, p2Var, hVar9) + hVar9.f21230f;
        if (iN0 < 0) {
            return 0;
        }
        if (z2) {
            if (iAbs > iN0) {
                i10 = (-i11) * iN0;
            } else {
                i10 = i6;
            }
        } else if (iAbs > iN0) {
            i10 = i11 * iN0;
        } else {
            i10 = i6;
        }
        this.I.o(-i10);
        this.G.f21231g = i10;
        return i10;
    }

    @Override // androidx.recyclerview.widget.x1
    public final void d0(int i6, int i10) {
        l1(i6);
    }

    /* JADX WARN: Code duplicated, block: B:29:0x005a A[PHI: r5
      0x005a: PHI (r5v5 int) = (r5v2 int), (r5v7 int) binds: [B:27:0x0057, B:22:0x0045] A[DONT_GENERATE, DONT_INLINE]] */
    public final int d1(int i6) {
        int i10;
        if (A() == 0 || i6 == 0) {
            return 0;
        }
        M0();
        boolean zE1 = e1();
        View view = this.R;
        int width = zE1 ? view.getWidth() : view.getHeight();
        int i11 = zE1 ? this.f3516t : this.f3517u;
        boolean z2 = E() == 1;
        f fVar = this.H;
        if (z2) {
            int iAbs = Math.abs(i6);
            if (i6 < 0) {
                return -Math.min((i11 + fVar.f21211d) - width, iAbs);
            }
            i10 = fVar.f21211d;
            if (i10 + i6 > 0) {
                i6 = -i10;
            }
        } else {
            if (i6 > 0) {
                return Math.min((i11 - fVar.f21211d) - width, i6);
            }
            i10 = fVar.f21211d;
            if (i10 + i6 < 0) {
                i6 = -i10;
            }
        }
        return i6;
    }

    public final boolean e1() {
        int i6 = this.f4935v;
        return i6 == 0 || i6 == 1;
    }

    @Override // androidx.recyclerview.widget.x1
    public final void f0(int i6, int i10) {
        l1(Math.min(i6, i10));
    }

    public final void f1(f2 f2Var, h hVar) {
        int iA;
        View viewZ;
        int i6;
        int iA2;
        int i10;
        View viewZ2;
        int i11;
        if (hVar.f21234j) {
            int i12 = hVar.f21233i;
            int i13 = -1;
            e eVar = this.D;
            if (i12 == -1) {
                if (hVar.f21230f < 0 || (iA2 = A()) == 0 || (viewZ2 = z((i10 = iA2 - 1))) == null || (i11 = eVar.f21205c[x1.K(viewZ2)]) == -1) {
                    return;
                }
                c cVar = (c) this.C.get(i11);
                for (int i14 = i10; i14 >= 0; i14--) {
                    View viewZ3 = z(i14);
                    if (viewZ3 != null) {
                        int i15 = hVar.f21230f;
                        if (!(e1() || !this.A ? this.I.f(viewZ3) >= this.I.g() - i15 : this.I.d(viewZ3) <= i15)) {
                            break;
                        }
                        if (cVar.f21197k != x1.K(viewZ3)) {
                            continue;
                        } else if (i11 <= 0) {
                            iA2 = i14;
                            break;
                        } else {
                            i11 += hVar.f21233i;
                            cVar = (c) this.C.get(i11);
                            iA2 = i14;
                        }
                    }
                }
                while (i10 >= iA2) {
                    View viewZ4 = z(i10);
                    if (z(i10) != null) {
                        j jVar = this.f3503e;
                        int iF = jVar.f(i10);
                        c1 c1Var = jVar.f3256a;
                        View childAt = c1Var.f3157a.getChildAt(iF);
                        if (childAt != null) {
                            if (jVar.f3257b.f(iF)) {
                                jVar.k(childAt);
                            }
                            c1Var.c(iF);
                        }
                    }
                    f2Var.j(viewZ4);
                    i10--;
                }
                return;
            }
            if (hVar.f21230f < 0 || (iA = A()) == 0 || (viewZ = z(0)) == null || (i6 = eVar.f21205c[x1.K(viewZ)]) == -1) {
                return;
            }
            c cVar2 = (c) this.C.get(i6);
            for (int i16 = 0; i16 < iA; i16++) {
                View viewZ5 = z(i16);
                if (viewZ5 != null) {
                    int i17 = hVar.f21230f;
                    if (!(e1() || !this.A ? this.I.d(viewZ5) <= i17 : this.I.g() - this.I.f(viewZ5) <= i17)) {
                        break;
                    }
                    if (cVar2.f21198l != x1.K(viewZ5)) {
                        continue;
                    } else if (i6 >= this.C.size() - 1) {
                        i13 = i16;
                        break;
                    } else {
                        i6 += hVar.f21233i;
                        cVar2 = (c) this.C.get(i6);
                        i13 = i16;
                    }
                }
            }
            while (i13 >= 0) {
                View viewZ6 = z(i13);
                if (z(i13) != null) {
                    j jVar2 = this.f3503e;
                    int iF2 = jVar2.f(i13);
                    c1 c1Var2 = jVar2.f3256a;
                    View childAt2 = c1Var2.f3157a.getChildAt(iF2);
                    if (childAt2 != null) {
                        if (jVar2.f3257b.f(iF2)) {
                            jVar2.k(childAt2);
                        }
                        c1Var2.c(iF2);
                    }
                }
                f2Var.j(viewZ6);
                i13--;
            }
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final void g0(int i6, int i10) {
        l1(i6);
    }

    public final void g1(int i6) {
        int i10 = this.f4937y;
        if (i10 != i6) {
            if (i10 == 4 || i6 == 4) {
                p0();
                this.C.clear();
                f fVar = this.H;
                f.b(fVar);
                fVar.f21211d = 0;
            }
            this.f4937y = i6;
            u0();
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final boolean h() {
        if (this.w == 0) {
            return e1();
        }
        if (e1()) {
            int i6 = this.f3516t;
            View view = this.R;
            if (i6 <= (view != null ? view.getWidth() : 0)) {
                return false;
            }
        }
        return true;
    }

    @Override // androidx.recyclerview.widget.x1
    public final void h0(int i6) {
        l1(i6);
    }

    public final void h1(int i6) {
        if (this.f4935v != i6) {
            p0();
            this.f4935v = i6;
            this.I = null;
            this.J = null;
            this.C.clear();
            f fVar = this.H;
            f.b(fVar);
            fVar.f21211d = 0;
            u0();
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final boolean i() {
        if (this.w == 0) {
            return !e1();
        }
        if (e1()) {
            return true;
        }
        int i6 = this.f3517u;
        View view = this.R;
        return i6 > (view != null ? view.getHeight() : 0);
    }

    @Override // androidx.recyclerview.widget.x1
    public final void i0(RecyclerView recyclerView, int i6, int i10) {
        l1(i6);
        l1(i6);
    }

    public final void i1() {
        int i6 = this.w;
        if (i6 != 1) {
            if (i6 == 0) {
                p0();
                this.C.clear();
                f fVar = this.H;
                f.b(fVar);
                fVar.f21211d = 0;
            }
            this.w = 1;
            this.I = null;
            this.J = null;
            u0();
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final boolean j(y1 y1Var) {
        return y1Var instanceof g;
    }

    /* JADX WARN: Code duplicated, block: B:103:0x0176  */
    /* JADX WARN: Code duplicated, block: B:104:0x0178  */
    /* JADX WARN: Code duplicated, block: B:107:0x017f  */
    /* JADX WARN: Code duplicated, block: B:112:0x0195  */
    /* JADX WARN: Code duplicated, block: B:154:0x023c  */
    /* JADX WARN: Code duplicated, block: B:79:0x00f3  */
    /* JADX WARN: Code duplicated, block: B:81:0x00f7  */
    /* JADX WARN: Code duplicated, block: B:83:0x00ff  */
    /* JADX WARN: Code duplicated, block: B:85:0x010d  */
    /* JADX WARN: Code duplicated, block: B:86:0x0112  */
    /* JADX WARN: Code duplicated, block: B:88:0x0121  */
    /* JADX WARN: Code duplicated, block: B:89:0x012d  */
    /* JADX WARN: Code duplicated, block: B:91:0x013c  */
    /* JADX WARN: Code duplicated, block: B:92:0x0147  */
    /* JADX WARN: Code duplicated, block: B:94:0x014b  */
    /* JADX WARN: Code duplicated, block: B:95:0x0159  */
    /* JADX WARN: Code duplicated, block: B:97:0x0162  */
    @Override // androidx.recyclerview.widget.x1
    public final void j0(f2 f2Var, p2 p2Var) {
        boolean z2;
        boolean z3;
        int i6;
        View viewU;
        View viewZ;
        boolean z9;
        int iF;
        boolean z10;
        int i10;
        boolean z11;
        int i11;
        int i12;
        this.E = f2Var;
        this.F = p2Var;
        int iB = p2Var.b();
        if (iB == 0 && p2Var.f3369g) {
            return;
        }
        int iE = E();
        int i13 = this.f4935v;
        if (i13 == 0) {
            this.A = iE == 1;
            this.B = this.w == 2;
        } else if (i13 == 1) {
            this.A = iE != 1;
            this.B = this.w == 2;
        } else if (i13 == 2) {
            boolean z12 = iE == 1;
            this.A = z12;
            if (this.w == 2) {
                this.A = !z12;
            }
            this.B = false;
        } else if (i13 != 3) {
            this.A = false;
            this.B = false;
        } else {
            boolean z13 = iE == 1;
            this.A = z13;
            if (this.w == 2) {
                this.A = !z13;
            }
            this.B = true;
        }
        M0();
        if (this.G == null) {
            this.G = new h();
        }
        e eVar = this.D;
        eVar.g(iB);
        eVar.h(iB);
        eVar.f(iB);
        this.G.f21234j = false;
        i iVar = this.K;
        if (iVar != null) {
            int i14 = iVar.f21235e;
            if (i14 >= 0 && i14 < iB) {
                this.L = i14;
            }
        }
        f fVar = this.H;
        if (!fVar.f21213f || this.L != -1 || iVar != null) {
            f.b(fVar);
            i iVar2 = this.K;
            if (p2Var.f3369g || (i6 = this.L) == -1) {
                z2 = false;
            } else if (i6 < 0 || i6 >= p2Var.b()) {
                this.L = -1;
                this.M = Integer.MIN_VALUE;
                z2 = false;
            } else {
                int i15 = this.L;
                fVar.f21208a = i15;
                fVar.f21209b = eVar.f21205c[i15];
                i iVar3 = this.K;
                if (iVar3 != null) {
                    int iB2 = p2Var.b();
                    int i16 = iVar3.f21235e;
                    if (i16 >= 0 && i16 < iB2) {
                        fVar.f21210c = this.I.j() + iVar2.f21236h;
                        fVar.f21214g = true;
                        fVar.f21209b = -1;
                    } else if (this.M == Integer.MIN_VALUE) {
                        viewU = u(this.L);
                        if (viewU != null) {
                            if (A() > 0 && (viewZ = z(0)) != null) {
                                if (this.L < x1.K(viewZ)) {
                                    z9 = true;
                                } else {
                                    z9 = false;
                                }
                                fVar.f21212e = z9;
                            }
                            f.a(fVar);
                        } else if (this.I.e(viewU) > this.I.k()) {
                            f.a(fVar);
                        } else if (this.I.f(viewU) - this.I.j() < 0) {
                            fVar.f21210c = this.I.j();
                            fVar.f21212e = false;
                        } else if (this.I.h() - this.I.d(viewU) < 0) {
                            fVar.f21210c = this.I.h();
                            fVar.f21212e = true;
                        } else {
                            if (fVar.f21212e) {
                                iF = this.I.l() + this.I.d(viewU);
                            } else {
                                iF = this.I.f(viewU);
                            }
                            fVar.f21210c = iF;
                        }
                    } else if (e1() && this.A) {
                        fVar.f21210c = this.M - this.I.q();
                    } else {
                        fVar.f21210c = this.I.j() + this.M;
                    }
                } else if (this.M == Integer.MIN_VALUE) {
                    viewU = u(this.L);
                    if (viewU != null) {
                        if (A() > 0) {
                            if (this.L < x1.K(viewZ)) {
                                z9 = true;
                            } else {
                                z9 = false;
                            }
                            fVar.f21212e = z9;
                        }
                        f.a(fVar);
                    } else if (this.I.e(viewU) > this.I.k()) {
                        f.a(fVar);
                    } else if (this.I.f(viewU) - this.I.j() < 0) {
                        fVar.f21210c = this.I.j();
                        fVar.f21212e = false;
                    } else if (this.I.h() - this.I.d(viewU) < 0) {
                        fVar.f21210c = this.I.h();
                        fVar.f21212e = true;
                    } else {
                        if (fVar.f21212e) {
                            iF = this.I.l() + this.I.d(viewU);
                        } else {
                            iF = this.I.f(viewU);
                        }
                        fVar.f21210c = iF;
                    }
                } else if (e1()) {
                    fVar.f21210c = this.I.j() + this.M;
                } else {
                    fVar.f21210c = this.I.j() + this.M;
                }
                z2 = true;
            }
            if (!z2) {
                if (A() != 0) {
                    View viewQ0 = fVar.f21212e ? Q0(p2Var.b()) : O0(p2Var.b());
                    if (viewQ0 != null) {
                        FlexboxLayoutManager flexboxLayoutManager = fVar.f21215h;
                        z0 z0Var = flexboxLayoutManager.w == 0 ? flexboxLayoutManager.J : flexboxLayoutManager.I;
                        if (flexboxLayoutManager.e1() || !flexboxLayoutManager.A) {
                            if (fVar.f21212e) {
                                fVar.f21210c = z0Var.l() + z0Var.d(viewQ0);
                            } else {
                                fVar.f21210c = z0Var.f(viewQ0);
                            }
                        } else if (fVar.f21212e) {
                            fVar.f21210c = z0Var.l() + z0Var.f(viewQ0);
                        } else {
                            fVar.f21210c = z0Var.d(viewQ0);
                        }
                        int iK = x1.K(viewQ0);
                        fVar.f21208a = iK;
                        fVar.f21214g = false;
                        int[] iArr = flexboxLayoutManager.D.f21205c;
                        if (iK == -1) {
                            iK = 0;
                        }
                        int i17 = iArr[iK];
                        if (i17 == -1) {
                            i17 = 0;
                        }
                        fVar.f21209b = i17;
                        int size = flexboxLayoutManager.C.size();
                        int i18 = fVar.f21209b;
                        if (size > i18) {
                            fVar.f21208a = ((c) flexboxLayoutManager.C.get(i18)).f21197k;
                        }
                        z3 = true;
                    } else {
                        z3 = false;
                    }
                } else {
                    z3 = false;
                }
                if (!z3) {
                    f.a(fVar);
                    fVar.f21208a = 0;
                    fVar.f21209b = 0;
                }
            }
            fVar.f21213f = true;
        }
        t(f2Var);
        if (fVar.f21212e) {
            n1(fVar, false, true);
        } else {
            m1(fVar, false, true);
        }
        int iMakeMeasureSpec = View.MeasureSpec.makeMeasureSpec(this.f3516t, this.f3514r);
        int iMakeMeasureSpec2 = View.MeasureSpec.makeMeasureSpec(this.f3517u, this.f3515s);
        int i19 = this.f3516t;
        int i20 = this.f3517u;
        boolean zE1 = e1();
        Context context = this.Q;
        if (zE1) {
            int i21 = this.N;
            z10 = (i21 == Integer.MIN_VALUE || i21 == i19) ? false : true;
            h hVar = this.G;
            i10 = hVar.f21226b ? context.getResources().getDisplayMetrics().heightPixels : hVar.f21225a;
        } else {
            int i22 = this.O;
            z10 = (i22 == Integer.MIN_VALUE || i22 == i20) ? false : true;
            h hVar2 = this.G;
            i10 = hVar2.f21226b ? context.getResources().getDisplayMetrics().widthPixels : hVar2.f21225a;
        }
        int i23 = i10;
        this.N = i19;
        this.O = i20;
        int i24 = this.S;
        d dVar = this.T;
        if (i24 != -1 || (this.L == -1 && !z10)) {
            int iMin = i24 != -1 ? Math.min(i24, fVar.f21208a) : fVar.f21208a;
            dVar.f21201a = null;
            dVar.f21202b = 0;
            if (e1()) {
                if (this.C.size() > 0) {
                    eVar.d(iMin, this.C);
                    this.D.b(this.T, iMakeMeasureSpec, iMakeMeasureSpec2, i23, iMin, fVar.f21208a, this.C);
                } else {
                    eVar.f(iB);
                    this.D.b(this.T, iMakeMeasureSpec, iMakeMeasureSpec2, i23, 0, -1, this.C);
                }
            } else if (this.C.size() > 0) {
                eVar.d(iMin, this.C);
                this.D.b(this.T, iMakeMeasureSpec2, iMakeMeasureSpec, i23, iMin, fVar.f21208a, this.C);
            } else {
                eVar.f(iB);
                this.D.b(this.T, iMakeMeasureSpec2, iMakeMeasureSpec, i23, 0, -1, this.C);
            }
            this.C = dVar.f21201a;
            eVar.e(iMakeMeasureSpec, iMakeMeasureSpec2, iMin);
            eVar.q(iMin);
        } else if (!fVar.f21212e) {
            this.C.clear();
            dVar.f21201a = null;
            dVar.f21202b = 0;
            if (e1()) {
                this.D.b(this.T, iMakeMeasureSpec, iMakeMeasureSpec2, i23, 0, fVar.f21208a, this.C);
            } else {
                this.D.b(this.T, iMakeMeasureSpec2, iMakeMeasureSpec, i23, 0, fVar.f21208a, this.C);
            }
            this.C = dVar.f21201a;
            eVar.e(iMakeMeasureSpec, iMakeMeasureSpec2, 0);
            eVar.q(0);
            int i25 = eVar.f21205c[fVar.f21208a];
            fVar.f21209b = i25;
            this.G.f21227c = i25;
        }
        N0(f2Var, p2Var, this.G);
        if (fVar.f21212e) {
            i12 = this.G.f21229e;
            z11 = true;
            m1(fVar, true, false);
            N0(f2Var, p2Var, this.G);
            i11 = this.G.f21229e;
        } else {
            z11 = true;
            i11 = this.G.f21229e;
            n1(fVar, true, false);
            N0(f2Var, p2Var, this.G);
            i12 = this.G.f21229e;
        }
        if (A() > 0) {
            if (fVar.f21212e) {
                V0(U0(i11, f2Var, p2Var, z11) + i12, f2Var, p2Var, false);
            } else {
                U0(V0(i12, f2Var, p2Var, z11) + i11, f2Var, p2Var, false);
            }
        }
    }

    public final void j1() {
        if (this.f4936x != 0) {
            this.f4936x = 0;
            u0();
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final void k0(p2 p2Var) {
        this.K = null;
        this.L = -1;
        this.M = Integer.MIN_VALUE;
        this.S = -1;
        f.b(this.H);
        this.P.clear();
    }

    @Override // androidx.recyclerview.widget.x1
    public final void l0(Parcelable parcelable) {
        if (parcelable instanceof i) {
            this.K = (i) parcelable;
            u0();
        }
    }

    public final void l1(int i6) {
        View viewS0 = S0(A() - 1, -1);
        if (i6 >= (viewS0 != null ? x1.K(viewS0) : -1)) {
            return;
        }
        int iA = A();
        e eVar = this.D;
        eVar.g(iA);
        eVar.h(iA);
        eVar.f(iA);
        if (i6 >= eVar.f21205c.length) {
            return;
        }
        this.S = i6;
        View viewZ = z(0);
        if (viewZ == null) {
            return;
        }
        this.L = x1.K(viewZ);
        if (e1() || !this.A) {
            this.M = this.I.f(viewZ) - this.I.j();
        } else {
            this.M = this.I.q() + this.I.d(viewZ);
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final Parcelable m0() {
        i iVar = this.K;
        if (iVar != null) {
            return new i(iVar);
        }
        i iVar2 = new i();
        if (A() > 0) {
            View viewZ = z(0);
            iVar2.f21235e = x1.K(viewZ);
            iVar2.f21236h = this.I.f(viewZ) - this.I.j();
        } else {
            iVar2.f21235e = -1;
        }
        return iVar2;
    }

    public final void m1(f fVar, boolean z2, boolean z3) {
        int i6;
        if (z3) {
            int i10 = e1() ? this.f3515s : this.f3514r;
            this.G.f21226b = i10 == 0 || i10 == Integer.MIN_VALUE;
        } else {
            this.G.f21226b = false;
        }
        if (e1() || !this.A) {
            this.G.f21225a = this.I.h() - fVar.f21210c;
        } else {
            this.G.f21225a = fVar.f21210c - I();
        }
        h hVar = this.G;
        hVar.f21228d = fVar.f21208a;
        hVar.f21232h = 1;
        hVar.f21233i = 1;
        hVar.f21229e = fVar.f21210c;
        hVar.f21230f = Integer.MIN_VALUE;
        hVar.f21227c = fVar.f21209b;
        if (!z2 || this.C.size() <= 1 || (i6 = fVar.f21209b) < 0 || i6 >= this.C.size() - 1) {
            return;
        }
        c cVar = (c) this.C.get(fVar.f21209b);
        h hVar2 = this.G;
        hVar2.f21227c++;
        hVar2.f21228d += cVar.f21190d;
    }

    @Override // androidx.recyclerview.widget.x1
    public final int n(p2 p2Var) {
        return J0(p2Var);
    }

    public final void n1(f fVar, boolean z2, boolean z3) {
        if (z3) {
            int i6 = e1() ? this.f3515s : this.f3514r;
            this.G.f21226b = i6 == 0 || i6 == Integer.MIN_VALUE;
        } else {
            this.G.f21226b = false;
        }
        if (e1() || !this.A) {
            this.G.f21225a = fVar.f21210c - this.I.j();
        } else {
            this.G.f21225a = (this.R.getWidth() - fVar.f21210c) - this.I.j();
        }
        h hVar = this.G;
        hVar.f21228d = fVar.f21208a;
        hVar.f21232h = 1;
        hVar.f21233i = -1;
        hVar.f21229e = fVar.f21210c;
        hVar.f21230f = Integer.MIN_VALUE;
        int i10 = fVar.f21209b;
        hVar.f21227c = i10;
        if (!z2 || i10 <= 0) {
            return;
        }
        int size = this.C.size();
        int i11 = fVar.f21209b;
        if (size > i11) {
            c cVar = (c) this.C.get(i11);
            h hVar2 = this.G;
            hVar2.f21227c--;
            hVar2.f21228d -= cVar.f21190d;
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final int o(p2 p2Var) {
        return K0(p2Var);
    }

    public final void o1(int i6, View view) {
        this.P.put(i6, view);
    }

    @Override // androidx.recyclerview.widget.x1
    public final int p(p2 p2Var) {
        return L0(p2Var);
    }

    @Override // androidx.recyclerview.widget.x1
    public final int q(p2 p2Var) {
        return J0(p2Var);
    }

    @Override // androidx.recyclerview.widget.x1
    public final int r(p2 p2Var) {
        return K0(p2Var);
    }

    @Override // androidx.recyclerview.widget.x1
    public final int s(p2 p2Var) {
        return L0(p2Var);
    }

    @Override // androidx.recyclerview.widget.x1
    public final y1 v() {
        return new g();
    }

    @Override // androidx.recyclerview.widget.x1
    public final int v0(int i6, f2 f2Var, p2 p2Var) {
        if (!e1() || this.w == 0) {
            int iC1 = c1(i6, f2Var, p2Var);
            this.P.clear();
            return iC1;
        }
        int iD1 = d1(i6);
        this.H.f21211d += iD1;
        this.J.o(-iD1);
        return iD1;
    }

    @Override // androidx.recyclerview.widget.x1
    public final y1 w(Context context, AttributeSet attributeSet) {
        return new g(context, attributeSet);
    }

    @Override // androidx.recyclerview.widget.x1
    public final void w0(int i6) {
        this.L = i6;
        this.M = Integer.MIN_VALUE;
        i iVar = this.K;
        if (iVar != null) {
            iVar.f21235e = -1;
        }
        u0();
    }

    @Override // androidx.recyclerview.widget.x1
    public final int x0(int i6, f2 f2Var, p2 p2Var) {
        if (e1() || (this.w == 0 && !e1())) {
            int iC1 = c1(i6, f2Var, p2Var);
            this.P.clear();
            return iC1;
        }
        int iD1 = d1(i6);
        this.H.f21211d += iD1;
        this.J.o(-iD1);
        return iD1;
    }

    public FlexboxLayoutManager(Context context, AttributeSet attributeSet, int i6, int i10) {
        w1 w1VarL = x1.L(context, attributeSet, i6, i10);
        int i11 = w1VarL.f3494a;
        if (i11 != 0) {
            if (i11 == 1) {
                if (w1VarL.f3496c) {
                    h1(3);
                } else {
                    h1(2);
                }
            }
        } else if (w1VarL.f3496c) {
            h1(1);
        } else {
            h1(0);
        }
        i1();
        g1(4);
        this.Q = context;
    }
}
