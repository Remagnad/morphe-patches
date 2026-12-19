package w3;

import android.view.View;
import android.view.ViewGroup;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.c2;
import androidx.recyclerview.widget.x1;
import androidx.viewpager2.widget.ViewPager2;
import java.lang.reflect.Array;
import java.util.Arrays;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class e extends c2 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public k f24637a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ViewPager2 f24638b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final RecyclerView f24639c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final LinearLayoutManager f24640d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f24641e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f24642f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final d f24643g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f24644h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f24645i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f24646j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f24647k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f24648l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f24649m;

    public e(ViewPager2 viewPager2) {
        this.f24638b = viewPager2;
        o oVar = viewPager2.f3607p;
        this.f24639c = oVar;
        this.f24640d = (LinearLayoutManager) oVar.getLayoutManager();
        this.f24643g = new d();
        e();
    }

    @Override // androidx.recyclerview.widget.c2
    public final void a(RecyclerView recyclerView, int i6) {
        k kVar;
        int i10 = this.f24641e;
        boolean z2 = true;
        if (!(i10 == 1 && this.f24642f == 1) && i6 == 1) {
            f(false);
            return;
        }
        if ((i10 == 1 || i10 == 4) && i6 == 2) {
            if (this.f24647k) {
                d(2);
                this.f24646j = true;
                return;
            }
            return;
        }
        boolean z3 = i10 == 1 || i10 == 4;
        d dVar = this.f24643g;
        if (z3 && i6 == 0) {
            g();
            if (!this.f24647k) {
                int i11 = dVar.f24634a;
                if (i11 != -1 && (kVar = this.f24637a) != null) {
                    kVar.b(i11, 0.0f, 0);
                }
            } else if (dVar.f24636c == 0) {
                int i12 = this.f24644h;
                int i13 = dVar.f24634a;
                if (i12 != i13) {
                    c(i13);
                }
            } else {
                z2 = false;
            }
            if (z2) {
                d(0);
                e();
            }
        }
        if (this.f24641e == 2 && i6 == 0 && this.f24648l) {
            g();
            if (dVar.f24636c == 0) {
                int i14 = this.f24645i;
                int i15 = dVar.f24634a;
                if (i14 != i15) {
                    if (i15 == -1) {
                        i15 = 0;
                    }
                    c(i15);
                }
                d(0);
                e();
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:17:0x002b  */
    @Override // androidx.recyclerview.widget.c2
    public final void b(RecyclerView recyclerView, int i6, int i10) {
        boolean z2;
        this.f24647k = true;
        g();
        boolean z3 = this.f24646j;
        d dVar = this.f24643g;
        if (z3) {
            this.f24646j = false;
            if (i10 > 0) {
                z2 = true;
            } else {
                if (i10 == 0) {
                    if ((i6 < 0) == (this.f24638b.f3604m.E() == 1)) {
                        z2 = true;
                    }
                }
                z2 = false;
            }
            int i11 = (!z2 || dVar.f24636c == 0) ? dVar.f24634a : dVar.f24634a + 1;
            this.f24645i = i11;
            if (this.f24644h != i11) {
                c(i11);
            }
        } else if (this.f24641e == 0) {
            int i12 = dVar.f24634a;
            if (i12 == -1) {
                i12 = 0;
            }
            c(i12);
        }
        int i13 = dVar.f24634a;
        if (i13 == -1) {
            i13 = 0;
        }
        float f10 = dVar.f24635b;
        int i14 = dVar.f24636c;
        k kVar = this.f24637a;
        if (kVar != null) {
            kVar.b(i13, f10, i14);
        }
        int i15 = dVar.f24634a;
        int i16 = this.f24645i;
        if ((i15 == i16 || i16 == -1) && dVar.f24636c == 0 && this.f24642f != 1) {
            d(0);
            e();
        }
    }

    public final void c(int i6) {
        k kVar = this.f24637a;
        if (kVar != null) {
            kVar.c(i6);
        }
    }

    public final void d(int i6) {
        if ((this.f24641e == 3 && this.f24642f == 0) || this.f24642f == i6) {
            return;
        }
        this.f24642f = i6;
        k kVar = this.f24637a;
        if (kVar != null) {
            kVar.a(i6);
        }
    }

    public final void e() {
        this.f24641e = 0;
        this.f24642f = 0;
        d dVar = this.f24643g;
        dVar.f24634a = -1;
        dVar.f24635b = 0.0f;
        dVar.f24636c = 0;
        this.f24644h = -1;
        this.f24645i = -1;
        this.f24646j = false;
        this.f24647k = false;
        this.f24649m = false;
        this.f24648l = false;
    }

    public final void f(boolean z2) {
        this.f24649m = z2;
        this.f24641e = z2 ? 4 : 1;
        int i6 = this.f24645i;
        if (i6 != -1) {
            this.f24644h = i6;
            this.f24645i = -1;
        } else if (this.f24644h == -1) {
            this.f24644h = this.f24640d.T0();
        }
        d(1);
    }

    /* JADX WARN: Code duplicated, block: B:66:0x0125  */
    /* JADX WARN: Code duplicated, block: B:80:0x014b  */
    public final void g() {
        int top;
        boolean z2;
        boolean z3;
        boolean z9;
        int top2;
        int i6;
        int bottom;
        int i10;
        LinearLayoutManager linearLayoutManager = this.f24640d;
        int iT0 = linearLayoutManager.T0();
        d dVar = this.f24643g;
        dVar.f24634a = iT0;
        if (iT0 == -1) {
            dVar.f24634a = -1;
            dVar.f24635b = 0.0f;
            dVar.f24636c = 0;
            return;
        }
        View viewU = linearLayoutManager.u(iT0);
        if (viewU == null) {
            dVar.f24634a = -1;
            dVar.f24635b = 0.0f;
            dVar.f24636c = 0;
            return;
        }
        int iF = x1.F(viewU);
        int iM = x1.M(viewU);
        int iO = x1.O(viewU);
        int iY = x1.y(viewU);
        ViewGroup.LayoutParams layoutParams = viewU.getLayoutParams();
        if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
            ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams) layoutParams;
            iF += marginLayoutParams.leftMargin;
            iM += marginLayoutParams.rightMargin;
            iO += marginLayoutParams.topMargin;
            iY += marginLayoutParams.bottomMargin;
        }
        int height = viewU.getHeight() + iO + iY;
        int width = viewU.getWidth() + iF + iM;
        int i11 = 1;
        boolean z10 = linearLayoutManager.f3090v == 0;
        RecyclerView recyclerView = this.f24639c;
        if (z10) {
            top = (viewU.getLeft() - iF) - recyclerView.getPaddingLeft();
            if (this.f24638b.f3604m.E() == 1) {
                top = -top;
            }
            height = width;
        } else {
            top = (viewU.getTop() - iO) - recyclerView.getPaddingTop();
        }
        int i12 = -top;
        dVar.f24636c = i12;
        if (i12 >= 0) {
            dVar.f24635b = height != 0 ? i12 / height : 0.0f;
            return;
        }
        a aVar = new a(linearLayoutManager);
        int iA = linearLayoutManager.A();
        if (iA != 0) {
            boolean z11 = linearLayoutManager.f3090v == 0;
            int[][] iArr = (int[][]) Array.newInstance((Class<?>) Integer.TYPE, iA, 2);
            for (int i13 = 0; i13 < iA; i13++) {
                View viewZ = linearLayoutManager.z(i13);
                if (viewZ == null) {
                    throw new IllegalStateException("null view contained in the view hierarchy");
                }
                ViewGroup.LayoutParams layoutParams2 = viewZ.getLayoutParams();
                ViewGroup.MarginLayoutParams marginLayoutParams2 = layoutParams2 instanceof ViewGroup.MarginLayoutParams ? (ViewGroup.MarginLayoutParams) layoutParams2 : a.f24622a;
                int[] iArr2 = iArr[i13];
                if (z11) {
                    top2 = viewZ.getLeft();
                    i6 = marginLayoutParams2.leftMargin;
                } else {
                    top2 = viewZ.getTop();
                    i6 = marginLayoutParams2.topMargin;
                }
                iArr2[0] = top2 - i6;
                int[] iArr3 = iArr[i13];
                if (z11) {
                    bottom = viewZ.getRight();
                    i10 = marginLayoutParams2.rightMargin;
                } else {
                    bottom = viewZ.getBottom();
                    i10 = marginLayoutParams2.bottomMargin;
                }
                iArr3[1] = bottom + i10;
            }
            Arrays.sort(iArr, new e0.g(i11, aVar));
            int i14 = 1;
            while (true) {
                if (i14 >= iA) {
                    int[] iArr4 = iArr[0];
                    int i15 = iArr4[1];
                    int i16 = iArr4[0];
                    int i17 = i15 - i16;
                    if (i16 <= 0 && iArr[iA - 1][1] >= i17) {
                        z2 = true;
                    }
                } else if (iArr[i14 - 1][1] == iArr[i14][0]) {
                    i14++;
                }
                z2 = false;
            }
        } else {
            z2 = true;
        }
        if (!z2 || linearLayoutManager.A() <= 1) {
            int iA2 = linearLayoutManager.A();
            int i18 = 0;
            while (true) {
                if (i18 >= iA2) {
                    z3 = false;
                    break;
                } else {
                    if (a.a(linearLayoutManager.z(i18))) {
                        z3 = true;
                        break;
                    }
                    i18++;
                }
            }
            if (z3) {
                z9 = true;
            } else {
                z9 = false;
            }
        } else {
            z9 = false;
        }
        if (!z9) {
            throw new IllegalStateException(String.format(Locale.US, "Page can only be offset by a positive amount, not by %d", Integer.valueOf(dVar.f24636c)));
        }
        throw new IllegalStateException("Page(s) contain a ViewGroup with a LayoutTransition (or animateLayoutChanges=\"true\"), which interferes with the scrolling animation. Make sure to call getLayoutTransition().setAnimateParentHierarchy(false) on all ViewGroups with a LayoutTransition before an animation is started.");
    }
}
