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
import android.view.animation.PathInterpolator;
import com.samsung.android.service.EngineeringMode.EngineeringModeManager;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class LinearLayoutManager extends x1 implements o2 {
    public boolean A;
    public boolean B;
    public final boolean C;
    public int D;
    public int E;
    public final PathInterpolator F;
    public s0 G;
    public final p0 H;
    public final q0 I;
    public final int J;
    public final int[] K;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f3090v;
    public r0 w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public z0 f3091x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f3092y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f3093z;

    public LinearLayoutManager() {
        this(1, false);
    }

    /* JADX WARN: Code duplicated, block: B:17:0x002b  */
    /* JADX WARN: Code duplicated, block: B:25:? A[RETURN, SYNTHETIC] */
    @Override // androidx.recyclerview.widget.x1
    public final boolean E0() {
        boolean z2;
        if (this.f3515s == 1073741824 || this.f3514r == 1073741824) {
            return false;
        }
        int iA = A();
        for (int i6 = 0; i6 < iA; i6++) {
            ViewGroup.LayoutParams layoutParams = z(i6).getLayoutParams();
            if (layoutParams.width < 0 && layoutParams.height < 0) {
                z2 = true;
                if (z2) {
                    return true;
                }
                return false;
            }
        }
        z2 = false;
        if (z2) {
            return true;
        }
        return false;
    }

    @Override // androidx.recyclerview.widget.x1
    public void G0(RecyclerView recyclerView, p2 p2Var, int i6) {
        u0 u0Var = new u0(recyclerView.getContext());
        recyclerView.showGoToTop();
        u0Var.f3461a = i6;
        H0(u0Var);
        Log.d("SeslLinearLayoutManager", "SS pos to : " + i6);
    }

    @Override // androidx.recyclerview.widget.x1
    public boolean I0() {
        return this.G == null && this.f3092y == this.B;
    }

    public void J0(p2 p2Var, int[] iArr) {
        int i6;
        int iK = p2Var.f3363a != -1 ? this.f3091x.k() : 0;
        if (this.w.f3424f == -1) {
            i6 = 0;
        } else {
            i6 = iK;
            iK = 0;
        }
        iArr[0] = iK;
        iArr[1] = i6;
    }

    public void K0(p2 p2Var, r0 r0Var, d0 d0Var) {
        int i6 = r0Var.f3422d;
        if (i6 < 0 || i6 >= p2Var.b()) {
            return;
        }
        d0Var.a(i6, Math.max(0, r0Var.f3425g));
    }

    public final int L0(p2 p2Var) {
        if (A() == 0) {
            return 0;
        }
        P0();
        z0 z0Var = this.f3091x;
        boolean z2 = !this.C;
        return k9.a.n(p2Var, z0Var, S0(z2), R0(z2), this, this.C);
    }

    public final int M0(p2 p2Var) {
        if (A() == 0) {
            return 0;
        }
        P0();
        z0 z0Var = this.f3091x;
        boolean z2 = !this.C;
        return k9.a.o(p2Var, z0Var, S0(z2), R0(z2), this, this.C, this.A);
    }

    public final int N0(p2 p2Var) {
        if (A() == 0) {
            return 0;
        }
        P0();
        z0 z0Var = this.f3091x;
        boolean z2 = !this.C;
        return k9.a.p(p2Var, z0Var, S0(z2), R0(z2), this, this.C);
    }

    public final int O0(int i6) {
        if (i6 == 1) {
            return (this.f3090v != 1 && d1()) ? 1 : -1;
        }
        if (i6 == 2) {
            return (this.f3090v != 1 && d1()) ? -1 : 1;
        }
        if (i6 == 17) {
            return this.f3090v == 0 ? -1 : Integer.MIN_VALUE;
        }
        if (i6 == 33) {
            return this.f3090v == 1 ? -1 : Integer.MIN_VALUE;
        }
        if (i6 != 66) {
            return (i6 == 130 && this.f3090v == 1) ? 1 : Integer.MIN_VALUE;
        }
        return this.f3090v == 0 ? 1 : Integer.MIN_VALUE;
    }

    public final void P0() {
        if (this.w == null) {
            this.w = new r0();
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final boolean Q() {
        return true;
    }

    public final int Q0(f2 f2Var, r0 r0Var, p2 p2Var, boolean z2) {
        int i6 = r0Var.f3421c;
        int i10 = r0Var.f3425g;
        if (i10 != Integer.MIN_VALUE) {
            if (i6 < 0) {
                r0Var.f3425g = i10 + i6;
            }
            g1(f2Var, r0Var);
        }
        int i11 = r0Var.f3421c + r0Var.f3426h;
        while (true) {
            if (!r0Var.f3430l && i11 <= 0) {
                break;
            }
            int i12 = r0Var.f3422d;
            if (!(i12 >= 0 && i12 < p2Var.b())) {
                break;
            }
            q0 q0Var = this.I;
            q0Var.f3382a = 0;
            q0Var.f3383b = false;
            q0Var.f3384c = false;
            q0Var.f3385d = false;
            e1(f2Var, p2Var, r0Var, q0Var);
            if (!q0Var.f3383b) {
                int i13 = r0Var.f3420b;
                int i14 = q0Var.f3382a;
                r0Var.f3420b = (r0Var.f3424f * i14) + i13;
                if (!q0Var.f3384c || r0Var.f3429k != null || !p2Var.f3369g) {
                    r0Var.f3421c -= i14;
                    i11 -= i14;
                }
                int i15 = r0Var.f3425g;
                if (i15 != Integer.MIN_VALUE) {
                    int i16 = i15 + i14;
                    r0Var.f3425g = i16;
                    int i17 = r0Var.f3421c;
                    if (i17 < 0) {
                        r0Var.f3425g = i16 + i17;
                    }
                    g1(f2Var, r0Var);
                }
                if (z2 && q0Var.f3385d) {
                    break;
                }
            } else {
                break;
            }
        }
        return i6 - r0Var.f3421c;
    }

    public final View R0(boolean z2) {
        return this.A ? X0(0, A(), z2, true) : X0(A() - 1, -1, z2, true);
    }

    public final View S0(boolean z2) {
        return this.A ? X0(A() - 1, -1, z2, true) : X0(0, A(), z2, true);
    }

    public final int T0() {
        View viewX0 = X0(0, A(), false, true);
        if (viewX0 == null) {
            return -1;
        }
        return x1.K(viewX0);
    }

    public final int U0() {
        View viewX0 = X0(A() - 1, -1, true, false);
        if (viewX0 == null) {
            return -1;
        }
        return x1.K(viewX0);
    }

    public final int V0() {
        View viewX0 = X0(A() - 1, -1, false, true);
        if (viewX0 == null) {
            return -1;
        }
        return x1.K(viewX0);
    }

    public final View W0(int i6, int i10) {
        byte b3;
        int i11;
        int i12;
        P0();
        if (i10 > i6) {
            b3 = 1;
        } else {
            b3 = i10 < i6 ? (byte) -1 : (byte) 0;
        }
        if (b3 == 0) {
            return z(i6);
        }
        if (this.f3091x.f(z(i6)) < this.f3091x.j()) {
            i11 = 16644;
            i12 = 16388;
        } else {
            i11 = 4161;
            i12 = EngineeringModeManager.EmPacketManager.EmType.ISSU_SYSTEM_ID;
        }
        return this.f3090v == 0 ? this.f3505i.c(i6, i10, i11, i12) : this.f3506j.c(i6, i10, i11, i12);
    }

    @Override // androidx.recyclerview.widget.x1
    public final void X(RecyclerView recyclerView) {
    }

    public final View X0(int i6, int i10, boolean z2, boolean z3) {
        P0();
        int i11 = z2 ? 24579 : 320;
        int i12 = z3 ? 320 : 0;
        return this.f3090v == 0 ? this.f3505i.c(i6, i10, i11, i12) : this.f3506j.c(i6, i10, i11, i12);
    }

    @Override // androidx.recyclerview.widget.x1
    public View Y(View view, int i6, f2 f2Var, p2 p2Var) {
        int iO0;
        View viewW0;
        i1();
        if (A() == 0 || (iO0 = O0(i6)) == Integer.MIN_VALUE) {
            return null;
        }
        P0();
        n1(iO0, (int) (this.f3091x.k() * 0.33333334f), false, p2Var);
        r0 r0Var = this.w;
        r0Var.f3425g = Integer.MIN_VALUE;
        r0Var.f3419a = false;
        Q0(f2Var, r0Var, p2Var, true);
        if (iO0 == -1) {
            viewW0 = this.A ? W0(A() - 1, -1) : W0(0, A());
        } else {
            viewW0 = this.A ? W0(0, A()) : W0(A() - 1, -1);
        }
        View viewC1 = iO0 == -1 ? c1() : b1();
        if (!viewC1.hasFocusable()) {
            return viewW0;
        }
        if (viewW0 == null) {
            return null;
        }
        return viewC1;
    }

    /* JADX WARN: Code duplicated, block: B:33:0x0073  */
    /* JADX WARN: Code duplicated, block: B:35:0x0077  */
    public View Y0(f2 f2Var, p2 p2Var, boolean z2, boolean z3) {
        int i6;
        int iA;
        int i10;
        P0();
        int iA2 = A();
        if (z3) {
            iA = A() - 1;
            i6 = -1;
            i10 = -1;
        } else {
            i6 = iA2;
            iA = 0;
            i10 = 1;
        }
        int iB = p2Var.b();
        int iJ = this.f3091x.j();
        int iH = this.f3091x.h();
        View view = null;
        View view2 = null;
        View view3 = null;
        while (iA != i6) {
            View viewZ = z(iA);
            int iK = x1.K(viewZ);
            int iF = this.f3091x.f(viewZ);
            int iD = this.f3091x.d(viewZ);
            if (iK >= 0 && iK < iB) {
                if (!((y1) viewZ.getLayoutParams()).c()) {
                    boolean z9 = iD <= iJ && iF < iJ;
                    boolean z10 = iF >= iH && iD > iH;
                    if (!z9 && !z10) {
                        return viewZ;
                    }
                    if (z2) {
                        if (z10) {
                            view2 = viewZ;
                        } else if (view == null) {
                            view = viewZ;
                        }
                    } else if (z9) {
                        view2 = viewZ;
                    } else if (view == null) {
                        view = viewZ;
                    }
                } else if (view3 == null) {
                    view3 = viewZ;
                }
            }
            iA += i10;
        }
        if (view != null) {
            return view;
        }
        return view2 != null ? view2 : view3;
    }

    @Override // androidx.recyclerview.widget.x1
    public final void Z(AccessibilityEvent accessibilityEvent) {
        super.Z(accessibilityEvent);
        if (A() > 0) {
            accessibilityEvent.setFromIndex(T0());
            accessibilityEvent.setToIndex(V0());
        }
    }

    public final int Z0(int i6, f2 f2Var, p2 p2Var, boolean z2) {
        int iH;
        int iH2 = this.f3091x.h() - i6;
        if (iH2 <= 0) {
            return 0;
        }
        int i10 = -j1(-iH2, f2Var, p2Var);
        int i11 = i6 + i10;
        if (!z2 || (iH = this.f3091x.h() - i11) <= 0) {
            return i10;
        }
        this.f3091x.o(iH);
        return iH + i10;
    }

    @Override // androidx.recyclerview.widget.o2
    public final PointF a(int i6) {
        if (A() == 0) {
            return null;
        }
        int i10 = (i6 < x1.K(z(0))) != this.A ? -1 : 1;
        return this.f3090v == 0 ? new PointF(i10, 0.0f) : new PointF(0.0f, i10);
    }

    public final int a1(int i6, f2 f2Var, p2 p2Var, boolean z2) {
        int iJ;
        int iJ2 = i6 - this.f3091x.j();
        if (iJ2 <= 0) {
            return 0;
        }
        int i10 = -j1(iJ2, f2Var, p2Var);
        int i11 = i6 + i10;
        if (!z2 || (iJ = i11 - this.f3091x.j()) <= 0) {
            return i10;
        }
        this.f3091x.o(-iJ);
        return i10 - iJ;
    }

    public final View b1() {
        return z(this.A ? 0 : A() - 1);
    }

    public final View c1() {
        return z(this.A ? A() - 1 : 0);
    }

    public final boolean d1() {
        return E() == 1;
    }

    public void e1(f2 f2Var, p2 p2Var, r0 r0Var, q0 q0Var) {
        int i6;
        int iP;
        int i10;
        int iP2;
        View viewB = r0Var.b(f2Var);
        if (viewB == null) {
            q0Var.f3383b = true;
            return;
        }
        y1 y1Var = (y1) viewB.getLayoutParams();
        if (r0Var.f3429k == null) {
            if (this.A == (r0Var.f3424f == -1)) {
                d(viewB);
            } else {
                e(viewB, 0, false);
            }
        } else {
            if (this.A == (r0Var.f3424f == -1)) {
                e(viewB, -1, true);
            } else {
                e(viewB, 0, true);
            }
        }
        y1 y1Var2 = (y1) viewB.getLayoutParams();
        Rect itemDecorInsetsForChild = this.f3504h.getItemDecorInsetsForChild(viewB);
        int i11 = itemDecorInsetsForChild.left + itemDecorInsetsForChild.right + 0;
        int i12 = itemDecorInsetsForChild.top + itemDecorInsetsForChild.bottom + 0;
        int iB = x1.B(this.f3516t, this.f3514r, I() + H() + ((ViewGroup.MarginLayoutParams) y1Var2).leftMargin + ((ViewGroup.MarginLayoutParams) y1Var2).rightMargin + i11, ((ViewGroup.MarginLayoutParams) y1Var2).width, h());
        int iB2 = x1.B(this.f3517u, this.f3515s, G() + J() + ((ViewGroup.MarginLayoutParams) y1Var2).topMargin + ((ViewGroup.MarginLayoutParams) y1Var2).bottomMargin + i12, ((ViewGroup.MarginLayoutParams) y1Var2).height, i());
        if (D0(viewB, iB, iB2, y1Var2)) {
            viewB.measure(iB, iB2);
        }
        q0Var.f3382a = this.f3091x.e(viewB);
        if (this.f3090v == 1) {
            if (d1()) {
                iP2 = this.f3516t - I();
                iP = iP2 - this.f3091x.p(viewB);
            } else {
                int iH = H();
                iP2 = this.f3091x.p(viewB) + iH;
                iP = iH;
            }
            if (r0Var.f3424f == -1) {
                i6 = r0Var.f3420b;
                i10 = i6 - q0Var.f3382a;
            } else {
                i10 = r0Var.f3420b;
                i6 = q0Var.f3382a + i10;
            }
        } else {
            int iJ = J();
            int iP3 = this.f3091x.p(viewB) + iJ;
            if (r0Var.f3424f == -1) {
                int i13 = r0Var.f3420b;
                int i14 = i13 - q0Var.f3382a;
                i6 = iP3;
                iP = i14;
                i10 = iJ;
                iP2 = i13;
            } else {
                int i15 = r0Var.f3420b;
                int i16 = q0Var.f3382a + i15;
                i6 = iP3;
                iP = i15;
                i10 = iJ;
                iP2 = i16;
            }
        }
        x1.S(viewB, iP, i10, iP2, i6);
        if (y1Var.c() || y1Var.b()) {
            q0Var.f3384c = true;
        }
        q0Var.f3385d = viewB.hasFocusable();
    }

    @Override // androidx.recyclerview.widget.x1
    public final void f(String str) {
        if (this.G == null) {
            super.f(str);
        }
    }

    public void f1(f2 f2Var, p2 p2Var, p0 p0Var, int i6) {
    }

    public final void g1(f2 f2Var, r0 r0Var) {
        if (!r0Var.f3419a || r0Var.f3430l) {
            return;
        }
        int i6 = r0Var.f3425g;
        int i10 = r0Var.f3427i;
        if (r0Var.f3424f == -1) {
            int iA = A();
            if (i6 < 0) {
                return;
            }
            int iG = (this.f3091x.g() - i6) + i10;
            if (this.A) {
                for (int i11 = 0; i11 < iA; i11++) {
                    View viewZ = z(i11);
                    if (this.f3091x.f(viewZ) < iG || this.f3091x.n(viewZ) < iG) {
                        h1(f2Var, 0, i11);
                        return;
                    }
                }
                return;
            }
            int i12 = iA - 1;
            for (int i13 = i12; i13 >= 0; i13--) {
                View viewZ2 = z(i13);
                if (this.f3091x.f(viewZ2) < iG || this.f3091x.n(viewZ2) < iG) {
                    h1(f2Var, i12, i13);
                    return;
                }
            }
            return;
        }
        if (i6 < 0) {
            return;
        }
        int i14 = i6 - i10;
        int iA2 = A();
        if (!this.A) {
            for (int i15 = 0; i15 < iA2; i15++) {
                View viewZ3 = z(i15);
                if (this.f3091x.d(viewZ3) > i14 || this.f3091x.m(viewZ3) > i14) {
                    h1(f2Var, 0, i15);
                    return;
                }
            }
            return;
        }
        int i16 = iA2 - 1;
        for (int i17 = i16; i17 >= 0; i17--) {
            View viewZ4 = z(i17);
            if (this.f3091x.d(viewZ4) > i14 || this.f3091x.m(viewZ4) > i14) {
                h1(f2Var, i16, i17);
                return;
            }
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final boolean h() {
        return this.f3090v == 0;
    }

    public final void h1(f2 f2Var, int i6, int i10) {
        if (i6 == i10) {
            return;
        }
        if (i10 <= i6) {
            while (i6 > i10) {
                View viewZ = z(i6);
                if (z(i6) != null) {
                    j jVar = this.f3503e;
                    int iF = jVar.f(i6);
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
                i6--;
            }
            return;
        }
        while (true) {
            i10--;
            if (i10 < i6) {
                return;
            }
            View viewZ2 = z(i10);
            if (z(i10) != null) {
                j jVar2 = this.f3503e;
                int iF2 = jVar2.f(i10);
                c1 c1Var2 = jVar2.f3256a;
                View childAt2 = c1Var2.f3157a.getChildAt(iF2);
                if (childAt2 != null) {
                    if (jVar2.f3257b.f(iF2)) {
                        jVar2.k(childAt2);
                    }
                    c1Var2.c(iF2);
                }
            }
            f2Var.j(viewZ2);
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final boolean i() {
        return this.f3090v == 1;
    }

    public final void i1() {
        if (this.f3090v == 1 || !d1()) {
            this.A = this.f3093z;
        } else {
            this.A = !this.f3093z;
        }
    }

    /* JADX WARN: Code duplicated, block: B:120:0x01d3  */
    /* JADX WARN: Code duplicated, block: B:133:0x0211  */
    /* JADX WARN: Code duplicated, block: B:137:0x0218  */
    /* JADX WARN: Code duplicated, block: B:140:0x021d  */
    /* JADX WARN: Code duplicated, block: B:142:0x0221  */
    /* JADX WARN: Code duplicated, block: B:145:0x0226  */
    /* JADX WARN: Code duplicated, block: B:59:0x00d4  */
    /* JADX WARN: Code duplicated, block: B:61:0x00d8  */
    /* JADX WARN: Code duplicated, block: B:63:0x00de  */
    /* JADX WARN: Code duplicated, block: B:65:0x00ec  */
    /* JADX WARN: Code duplicated, block: B:66:0x00f1  */
    /* JADX WARN: Code duplicated, block: B:68:0x0100  */
    /* JADX WARN: Code duplicated, block: B:69:0x010c  */
    /* JADX WARN: Code duplicated, block: B:71:0x011b  */
    /* JADX WARN: Code duplicated, block: B:72:0x0126  */
    /* JADX WARN: Code duplicated, block: B:74:0x012a  */
    /* JADX WARN: Code duplicated, block: B:75:0x0138  */
    /* JADX WARN: Code duplicated, block: B:77:0x0141  */
    /* JADX WARN: Code duplicated, block: B:79:0x0147  */
    /* JADX WARN: Code duplicated, block: B:81:0x0153  */
    /* JADX WARN: Code duplicated, block: B:82:0x0155  */
    /* JADX WARN: Code duplicated, block: B:85:0x015a  */
    /* JADX WARN: Code duplicated, block: B:86:0x015c  */
    /* JADX WARN: Code duplicated, block: B:89:0x0163  */
    /* JADX WARN: Code duplicated, block: B:91:0x0169  */
    /* JADX WARN: Code duplicated, block: B:92:0x0175  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v2 */
    /* JADX WARN: Type inference failed for: r4v3, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r4v4 */
    @Override // androidx.recyclerview.widget.x1
    public void j0(f2 f2Var, p2 p2Var) {
        View focusedChild;
        boolean z2;
        boolean z3;
        View focusedChild2;
        boolean z9;
        boolean z10;
        View viewY0;
        int iF;
        int iD;
        int iJ;
        int iH;
        boolean z11;
        boolean z12;
        int i6;
        boolean z13;
        View viewU;
        boolean z14;
        boolean z15;
        int iF2;
        int i10;
        int i11;
        ?? r10;
        List list;
        int i12;
        int i13;
        int iZ0;
        int i14;
        View viewU2;
        int iF3;
        int iH2;
        if (!(this.G == null && this.D == -1) && p2Var.b() == 0) {
            q0(f2Var);
            return;
        }
        s0 s0Var = this.G;
        boolean z16 = false;
        if (s0Var != null) {
            int i15 = s0Var.f3434e;
            if (i15 >= 0) {
                this.D = i15;
            }
        }
        P0();
        this.w.f3419a = false;
        i1();
        RecyclerView recyclerView = this.f3504h;
        if (recyclerView == null || (focusedChild = recyclerView.getFocusedChild()) == null || this.f3503e.j(focusedChild)) {
            focusedChild = null;
        }
        p0 p0Var = this.H;
        if (!p0Var.f3360e || this.D != -1 || this.G != null) {
            p0Var.d();
            p0Var.f3359d = this.A ^ this.B;
            if (p2Var.f3369g || (i6 = this.D) == -1) {
                z2 = false;
            } else if (i6 < 0 || i6 >= p2Var.b()) {
                this.D = -1;
                this.E = Integer.MIN_VALUE;
                z2 = false;
            } else {
                int i16 = this.D;
                p0Var.f3357b = i16;
                s0 s0Var2 = this.G;
                if (s0Var2 != null) {
                    if (s0Var2.f3434e >= 0) {
                        boolean z17 = s0Var2.f3436i;
                        p0Var.f3359d = z17;
                        if (z17) {
                            p0Var.f3358c = this.f3091x.h() - this.G.f3435h;
                        } else {
                            p0Var.f3358c = this.f3091x.j() + this.G.f3435h;
                        }
                    } else if (this.E == Integer.MIN_VALUE) {
                        viewU = u(i16);
                        if (viewU != null) {
                            if (A() > 0) {
                                if (this.D < x1.K(z(0))) {
                                    z14 = true;
                                } else {
                                    z14 = false;
                                }
                                if (z14 == this.A) {
                                    z15 = true;
                                } else {
                                    z15 = false;
                                }
                                p0Var.f3359d = z15;
                            }
                            p0Var.a();
                        } else if (this.f3091x.e(viewU) > this.f3091x.k()) {
                            p0Var.a();
                        } else if (this.f3091x.f(viewU) - this.f3091x.j() < 0) {
                            p0Var.f3358c = this.f3091x.j();
                            p0Var.f3359d = false;
                        } else if (this.f3091x.h() - this.f3091x.d(viewU) < 0) {
                            p0Var.f3358c = this.f3091x.h();
                            p0Var.f3359d = true;
                        } else {
                            if (p0Var.f3359d) {
                                iF2 = this.f3091x.l() + this.f3091x.d(viewU);
                            } else {
                                iF2 = this.f3091x.f(viewU);
                            }
                            p0Var.f3358c = iF2;
                        }
                    } else {
                        z13 = this.A;
                        p0Var.f3359d = z13;
                        if (z13) {
                            p0Var.f3358c = this.f3091x.h() - this.E;
                        } else {
                            p0Var.f3358c = this.f3091x.j() + this.E;
                        }
                    }
                } else if (this.E == Integer.MIN_VALUE) {
                    viewU = u(i16);
                    if (viewU != null) {
                        if (A() > 0) {
                            if (this.D < x1.K(z(0))) {
                                z14 = true;
                            } else {
                                z14 = false;
                            }
                            if (z14 == this.A) {
                                z15 = true;
                            } else {
                                z15 = false;
                            }
                            p0Var.f3359d = z15;
                        }
                        p0Var.a();
                    } else if (this.f3091x.e(viewU) > this.f3091x.k()) {
                        p0Var.a();
                    } else if (this.f3091x.f(viewU) - this.f3091x.j() < 0) {
                        p0Var.f3358c = this.f3091x.j();
                        p0Var.f3359d = false;
                    } else if (this.f3091x.h() - this.f3091x.d(viewU) < 0) {
                        p0Var.f3358c = this.f3091x.h();
                        p0Var.f3359d = true;
                    } else {
                        if (p0Var.f3359d) {
                            iF2 = this.f3091x.l() + this.f3091x.d(viewU);
                        } else {
                            iF2 = this.f3091x.f(viewU);
                        }
                        p0Var.f3358c = iF2;
                    }
                } else {
                    z13 = this.A;
                    p0Var.f3359d = z13;
                    if (z13) {
                        p0Var.f3358c = this.f3091x.h() - this.E;
                    } else {
                        p0Var.f3358c = this.f3091x.j() + this.E;
                    }
                }
                z2 = true;
            }
            if (!z2) {
                if (A() != 0) {
                    RecyclerView recyclerView2 = this.f3504h;
                    if (recyclerView2 == null || (focusedChild2 = recyclerView2.getFocusedChild()) == null || this.f3503e.j(focusedChild2)) {
                        focusedChild2 = null;
                    }
                    if (focusedChild2 != null) {
                        y1 y1Var = (y1) focusedChild2.getLayoutParams();
                        if (!y1Var.c() && y1Var.a() >= 0 && y1Var.a() < p2Var.b()) {
                            p0Var.c(x1.K(focusedChild2), focusedChild2);
                        } else {
                            z9 = this.f3092y;
                            z10 = this.B;
                            if (z9 == z10 && (viewY0 = Y0(f2Var, p2Var, p0Var.f3359d, z10)) != null) {
                                p0Var.b(x1.K(viewY0), viewY0);
                                if (!p2Var.f3369g && I0()) {
                                    iF = this.f3091x.f(viewY0);
                                    iD = this.f3091x.d(viewY0);
                                    iJ = this.f3091x.j();
                                    iH = this.f3091x.h();
                                    if (iD <= iJ || iF >= iJ) {
                                        z11 = false;
                                    } else {
                                        z11 = true;
                                    }
                                    if (iF >= iH || iD <= iH) {
                                        z12 = false;
                                    } else {
                                        z12 = true;
                                    }
                                    if (z11 || z12) {
                                        if (p0Var.f3359d) {
                                            iJ = iH;
                                        }
                                        p0Var.f3358c = iJ;
                                    }
                                }
                            } else {
                                z3 = false;
                            }
                        }
                        z3 = true;
                    } else {
                        z9 = this.f3092y;
                        z10 = this.B;
                        if (z9 == z10) {
                            p0Var.b(x1.K(viewY0), viewY0);
                            if (!p2Var.f3369g) {
                                iF = this.f3091x.f(viewY0);
                                iD = this.f3091x.d(viewY0);
                                iJ = this.f3091x.j();
                                iH = this.f3091x.h();
                                if (iD <= iJ) {
                                    z11 = false;
                                } else {
                                    z11 = false;
                                }
                                if (iF >= iH) {
                                    z12 = false;
                                } else {
                                    z12 = false;
                                }
                                if (z11) {
                                    if (p0Var.f3359d) {
                                        iJ = iH;
                                    }
                                    p0Var.f3358c = iJ;
                                } else {
                                    if (p0Var.f3359d) {
                                        iJ = iH;
                                    }
                                    p0Var.f3358c = iJ;
                                }
                            }
                            z3 = true;
                        }
                        z3 = false;
                    }
                } else {
                    z3 = false;
                }
                if (!z3) {
                    p0Var.a();
                    p0Var.f3357b = this.B ? p2Var.b() - 1 : 0;
                }
            }
            p0Var.f3360e = true;
        } else if (focusedChild != null && (this.f3091x.f(focusedChild) >= this.f3091x.h() || this.f3091x.d(focusedChild) <= this.f3091x.j())) {
            p0Var.c(x1.K(focusedChild), focusedChild);
        }
        r0 r0Var = this.w;
        r0Var.f3424f = r0Var.f3428j >= 0 ? 1 : -1;
        int[] iArr = this.K;
        iArr[0] = 0;
        iArr[1] = 0;
        J0(p2Var, iArr);
        int iJ2 = this.f3091x.j() + Math.max(0, iArr[0]);
        int iQ = this.f3091x.q() + Math.max(0, iArr[1]);
        if (p2Var.f3369g && (i14 = this.D) != -1 && this.E != Integer.MIN_VALUE && (viewU2 = u(i14)) != null) {
            if (this.A) {
                iH2 = this.f3091x.h() - this.f3091x.d(viewU2);
                iF3 = this.E;
            } else {
                iF3 = this.f3091x.f(viewU2) - this.f3091x.j();
                iH2 = this.E;
            }
            int i17 = iH2 - iF3;
            if (i17 > 0) {
                iJ2 += i17;
            } else {
                iQ -= i17;
            }
        }
        f1(f2Var, p2Var, p0Var, (!p0Var.f3359d ? this.A : !this.A) ? 1 : -1);
        t(f2Var);
        this.w.f3430l = this.f3091x.i() == 0 && this.f3091x.g() == 0;
        this.w.getClass();
        this.w.f3427i = 0;
        if (p0Var.f3359d) {
            p1(p0Var.f3357b, p0Var.f3358c);
            r0 r0Var2 = this.w;
            r0Var2.f3426h = iJ2;
            Q0(f2Var, r0Var2, p2Var, false);
            r0 r0Var3 = this.w;
            i11 = r0Var3.f3420b;
            int i18 = r0Var3.f3422d;
            int i19 = r0Var3.f3421c;
            if (i19 > 0) {
                iQ += i19;
            }
            o1(p0Var.f3357b, p0Var.f3358c);
            r0 r0Var4 = this.w;
            r0Var4.f3426h = iQ;
            r0Var4.f3422d += r0Var4.f3423e;
            Q0(f2Var, r0Var4, p2Var, false);
            r0 r0Var5 = this.w;
            i10 = r0Var5.f3420b;
            int i20 = r0Var5.f3421c;
            if (i20 > 0) {
                p1(i18, i11);
                r0 r0Var6 = this.w;
                r0Var6.f3426h = i20;
                Q0(f2Var, r0Var6, p2Var, false);
                i11 = this.w.f3420b;
            }
        } else {
            o1(p0Var.f3357b, p0Var.f3358c);
            r0 r0Var7 = this.w;
            r0Var7.f3426h = iQ;
            Q0(f2Var, r0Var7, p2Var, false);
            r0 r0Var8 = this.w;
            i10 = r0Var8.f3420b;
            int i21 = r0Var8.f3422d;
            int i22 = r0Var8.f3421c;
            if (i22 > 0) {
                iJ2 += i22;
            }
            p1(p0Var.f3357b, p0Var.f3358c);
            r0 r0Var9 = this.w;
            r0Var9.f3426h = iJ2;
            r0Var9.f3422d += r0Var9.f3423e;
            Q0(f2Var, r0Var9, p2Var, false);
            r0 r0Var10 = this.w;
            int i23 = r0Var10.f3420b;
            int i24 = r0Var10.f3421c;
            if (i24 > 0) {
                o1(i21, i10);
                r0 r0Var11 = this.w;
                r0Var11.f3426h = i24;
                Q0(f2Var, r0Var11, p2Var, false);
                i10 = this.w.f3420b;
            }
            i11 = i23;
        }
        if (A() > 0) {
            if (this.A ^ this.B) {
                int iZ1 = Z0(i10, f2Var, p2Var, true);
                i12 = i11 + iZ1;
                i13 = i10 + iZ1;
                iZ0 = a1(i12, f2Var, p2Var, false);
            } else {
                int iA1 = a1(i11, f2Var, p2Var, true);
                i12 = i11 + iA1;
                i13 = i10 + iA1;
                iZ0 = Z0(i13, f2Var, p2Var, false);
            }
            i11 = i12 + iZ0;
            i10 = i13 + iZ0;
        }
        if (p2Var.f3373k && A() != 0 && !p2Var.f3369g && I0()) {
            List list2 = f2Var.f3216d;
            int size = list2.size();
            int iK = x1.K(z(0));
            int i25 = 0;
            int iE = 0;
            int iE2 = 0;
            while (i25 < size) {
                t2 t2Var = (t2) list2.get(i25);
                if (!t2Var.isRemoved()) {
                    if (((t2Var.getLayoutPosition() < iK ? true : z16) != this.A ? (byte) -1 : (byte) 1) == -1) {
                        iE += this.f3091x.e(t2Var.itemView);
                    } else {
                        iE2 += this.f3091x.e(t2Var.itemView);
                    }
                }
                i25++;
                z16 = false;
            }
            this.w.f3429k = list2;
            if (iE > 0) {
                p1(x1.K(c1()), i11);
                r0 r0Var12 = this.w;
                r0Var12.f3426h = iE;
                r10 = 0;
                r0Var12.f3421c = 0;
                r0Var12.a(null);
                Q0(f2Var, this.w, p2Var, false);
            } else {
                r10 = 0;
            }
            if (iE2 > 0) {
                o1(x1.K(b1()), i10);
                r0 r0Var13 = this.w;
                r0Var13.f3426h = iE2;
                r0Var13.f3421c = r10;
                list = null;
                r0Var13.a(null);
                Q0(f2Var, this.w, p2Var, r10);
            } else {
                list = null;
            }
            this.w.f3429k = list;
        }
        if (p2Var.f3369g) {
            p0Var.d();
        } else {
            z0 z0Var = this.f3091x;
            z0Var.f3106b = z0Var.k();
        }
        this.f3092y = this.B;
    }

    public final int j1(int i6, f2 f2Var, p2 p2Var) {
        if (A() == 0 || i6 == 0) {
            return 0;
        }
        P0();
        this.w.f3419a = true;
        int i10 = i6 > 0 ? 1 : -1;
        int iAbs = Math.abs(i6);
        n1(i10, iAbs, true, p2Var);
        r0 r0Var = this.w;
        int iQ0 = Q0(f2Var, r0Var, p2Var, false) + r0Var.f3425g;
        if (iQ0 < 0) {
            return 0;
        }
        if (iAbs > iQ0) {
            i6 = i10 * iQ0;
        }
        this.f3091x.o(-i6);
        this.w.f3428j = i6;
        if (p2Var.f3366d != 2) {
            this.f3504h.showGoToTop();
        }
        return i6;
    }

    @Override // androidx.recyclerview.widget.x1
    public void k0(p2 p2Var) {
        this.G = null;
        this.D = -1;
        this.E = Integer.MIN_VALUE;
        this.H.d();
    }

    public final void k1(int i6, int i10) {
        this.D = i6;
        this.E = i10;
        s0 s0Var = this.G;
        if (s0Var != null) {
            s0Var.f3434e = -1;
        }
        RecyclerView recyclerView = this.f3504h;
        if (recyclerView != null) {
            recyclerView.showGoToTop();
        }
        u0();
    }

    @Override // androidx.recyclerview.widget.x1
    public final void l(int i6, int i10, p2 p2Var, d0 d0Var) {
        if (this.f3090v != 0) {
            i6 = i10;
        }
        if (A() == 0 || i6 == 0) {
            return;
        }
        P0();
        n1(i6 > 0 ? 1 : -1, Math.abs(i6), true, p2Var);
        K0(p2Var, this.w, d0Var);
    }

    @Override // androidx.recyclerview.widget.x1
    public final void l0(Parcelable parcelable) {
        if (parcelable instanceof s0) {
            s0 s0Var = (s0) parcelable;
            this.G = s0Var;
            if (this.D != -1) {
                s0Var.f3434e = -1;
            }
            u0();
        }
    }

    public final void l1(int i6) {
        if (i6 != 0 && i6 != 1) {
            throw new IllegalArgumentException(android.support.v4.media.e.l("invalid orientation:", i6));
        }
        f(null);
        if (i6 != this.f3090v || this.f3091x == null) {
            z0 z0VarB = a1.b(this, i6);
            this.f3091x = z0VarB;
            this.H.f3356a = z0VarB;
            this.f3090v = i6;
            u0();
        }
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0013  */
    /* JADX WARN: Code duplicated, block: B:12:0x001c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:13:0x001e  */
    /* JADX WARN: Code duplicated, block: B:14:0x0021  */
    @Override // androidx.recyclerview.widget.x1
    public final void m(int i6, d0 d0Var) {
        boolean z2;
        int i10;
        s0 s0Var = this.G;
        if (s0Var == null) {
            i1();
            z2 = this.A;
            i10 = this.D;
            if (i10 == -1) {
                if (z2) {
                    i10 = i6 - 1;
                } else {
                    i10 = 0;
                }
            }
        } else {
            i10 = s0Var.f3434e;
            if (i10 >= 0) {
                z2 = s0Var.f3436i;
            } else {
                i1();
                z2 = this.A;
                i10 = this.D;
                if (i10 == -1) {
                    if (z2) {
                        i10 = i6 - 1;
                    } else {
                        i10 = 0;
                    }
                }
            }
        }
        int i11 = z2 ? -1 : 1;
        for (int i12 = 0; i12 < this.J && i10 >= 0 && i10 < i6; i12++) {
            d0Var.a(i10, 0);
            i10 += i11;
        }
    }

    @Override // androidx.recyclerview.widget.x1
    public final Parcelable m0() {
        s0 s0Var = this.G;
        if (s0Var != null) {
            return new s0(s0Var);
        }
        s0 s0Var2 = new s0();
        if (A() > 0) {
            P0();
            boolean z2 = this.f3092y ^ this.A;
            s0Var2.f3436i = z2;
            if (z2) {
                View viewB1 = b1();
                s0Var2.f3435h = this.f3091x.h() - this.f3091x.d(viewB1);
                s0Var2.f3434e = x1.K(viewB1);
            } else {
                View viewC1 = c1();
                s0Var2.f3434e = x1.K(viewC1);
                s0Var2.f3435h = this.f3091x.f(viewC1) - this.f3091x.j();
            }
        } else {
            s0Var2.f3434e = -1;
        }
        return s0Var2;
    }

    public void m1(boolean z2) {
        f(null);
        if (this.B == z2) {
            return;
        }
        this.B = z2;
        u0();
    }

    @Override // androidx.recyclerview.widget.x1
    public final int n(p2 p2Var) {
        return L0(p2Var);
    }

    public final void n1(int i6, int i10, boolean z2, p2 p2Var) {
        int iJ;
        this.w.f3430l = this.f3091x.i() == 0 && this.f3091x.g() == 0;
        this.w.f3424f = i6;
        int[] iArr = this.K;
        iArr[0] = 0;
        iArr[1] = 0;
        J0(p2Var, iArr);
        int iMax = Math.max(0, iArr[0]);
        int iMax2 = Math.max(0, iArr[1]);
        boolean z3 = i6 == 1;
        r0 r0Var = this.w;
        int i11 = z3 ? iMax2 : iMax;
        r0Var.f3426h = i11;
        if (!z3) {
            iMax = iMax2;
        }
        r0Var.f3427i = iMax;
        if (z3) {
            r0Var.f3426h = this.f3091x.q() + i11;
            View viewB1 = b1();
            r0 r0Var2 = this.w;
            r0Var2.f3423e = this.A ? -1 : 1;
            int iK = x1.K(viewB1);
            r0 r0Var3 = this.w;
            r0Var2.f3422d = iK + r0Var3.f3423e;
            r0Var3.f3420b = this.f3091x.d(viewB1);
            iJ = this.f3091x.d(viewB1) - this.f3091x.h();
        } else {
            View viewC1 = c1();
            r0 r0Var4 = this.w;
            r0Var4.f3426h = this.f3091x.j() + r0Var4.f3426h;
            r0 r0Var5 = this.w;
            r0Var5.f3423e = this.A ? 1 : -1;
            int iK2 = x1.K(viewC1);
            r0 r0Var6 = this.w;
            r0Var5.f3422d = iK2 + r0Var6.f3423e;
            r0Var6.f3420b = this.f3091x.f(viewC1);
            iJ = (-this.f3091x.f(viewC1)) + this.f3091x.j();
        }
        r0 r0Var7 = this.w;
        r0Var7.f3421c = i10;
        if (z2) {
            r0Var7.f3421c = i10 - iJ;
        }
        r0Var7.f3425g = iJ;
    }

    @Override // androidx.recyclerview.widget.x1
    public int o(p2 p2Var) {
        return M0(p2Var);
    }

    public final void o1(int i6, int i10) {
        this.w.f3421c = this.f3091x.h() - i10;
        r0 r0Var = this.w;
        r0Var.f3423e = this.A ? -1 : 1;
        r0Var.f3422d = i6;
        r0Var.f3424f = 1;
        r0Var.f3420b = i10;
        r0Var.f3425g = Integer.MIN_VALUE;
    }

    @Override // androidx.recyclerview.widget.x1
    public int p(p2 p2Var) {
        return N0(p2Var);
    }

    public final void p1(int i6, int i10) {
        this.w.f3421c = i10 - this.f3091x.j();
        r0 r0Var = this.w;
        r0Var.f3422d = i6;
        r0Var.f3423e = this.A ? 1 : -1;
        r0Var.f3424f = -1;
        r0Var.f3420b = i10;
        r0Var.f3425g = Integer.MIN_VALUE;
    }

    @Override // androidx.recyclerview.widget.x1
    public final int q(p2 p2Var) {
        return L0(p2Var);
    }

    @Override // androidx.recyclerview.widget.x1
    public int r(p2 p2Var) {
        return M0(p2Var);
    }

    @Override // androidx.recyclerview.widget.x1
    public int s(p2 p2Var) {
        return N0(p2Var);
    }

    @Override // androidx.recyclerview.widget.x1
    public final View u(int i6) {
        int iA = A();
        if (iA == 0) {
            return null;
        }
        int iK = i6 - x1.K(z(0));
        if (iK >= 0 && iK < iA) {
            View viewZ = z(iK);
            if (x1.K(viewZ) == i6) {
                return viewZ;
            }
        }
        return super.u(i6);
    }

    @Override // androidx.recyclerview.widget.x1
    public y1 v() {
        return new y1(-2, -2);
    }

    @Override // androidx.recyclerview.widget.x1
    public int v0(int i6, f2 f2Var, p2 p2Var) {
        if (this.f3090v == 1) {
            return 0;
        }
        return j1(i6, f2Var, p2Var);
    }

    @Override // androidx.recyclerview.widget.x1
    public final void w0(int i6) {
        this.D = i6;
        this.E = Integer.MIN_VALUE;
        s0 s0Var = this.G;
        if (s0Var != null) {
            s0Var.f3434e = -1;
        }
        RecyclerView recyclerView = this.f3504h;
        if (recyclerView != null) {
            recyclerView.showGoToTop();
        }
        u0();
    }

    @Override // androidx.recyclerview.widget.x1
    public int x0(int i6, f2 f2Var, p2 p2Var) {
        if (this.f3090v == 0) {
            return 0;
        }
        return j1(i6, f2Var, p2Var);
    }

    public LinearLayoutManager(int i6, boolean z2) {
        this.f3090v = 1;
        this.f3093z = false;
        this.A = false;
        this.B = false;
        this.C = true;
        this.D = -1;
        this.E = Integer.MIN_VALUE;
        this.F = new PathInterpolator(0.22f, 0.5f, 0.0f, 1.0f);
        this.G = null;
        this.H = new p0();
        this.I = new q0();
        this.J = 2;
        this.K = new int[2];
        l1(i6);
        f(null);
        if (z2 == this.f3093z) {
            return;
        }
        this.f3093z = z2;
        u0();
    }

    public LinearLayoutManager(Context context, AttributeSet attributeSet, int i6, int i10) {
        this.f3090v = 1;
        this.f3093z = false;
        this.A = false;
        this.B = false;
        this.C = true;
        this.D = -1;
        this.E = Integer.MIN_VALUE;
        this.F = new PathInterpolator(0.22f, 0.5f, 0.0f, 1.0f);
        this.G = null;
        this.H = new p0();
        this.I = new q0();
        this.J = 2;
        this.K = new int[2];
        w1 w1VarL = x1.L(context, attributeSet, i6, i10);
        l1(w1VarL.f3494a);
        boolean z2 = w1VarL.f3496c;
        f(null);
        if (z2 != this.f3093z) {
            this.f3093z = z2;
            u0();
        }
        m1(w1VarL.f3497d);
    }
}
