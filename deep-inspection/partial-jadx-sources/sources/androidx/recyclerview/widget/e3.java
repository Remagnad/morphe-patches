package androidx.recyclerview.widget;

import android.view.View;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class e3 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f3198a = new ArrayList();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f3199b = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f3200c = Integer.MIN_VALUE;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f3201d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f3202e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final /* synthetic */ StaggeredGridLayoutManager f3203f;

    public e3(StaggeredGridLayoutManager staggeredGridLayoutManager, int i6) {
        this.f3203f = staggeredGridLayoutManager;
        this.f3202e = i6;
    }

    public static b3 h(View view) {
        return (b3) view.getLayoutParams();
    }

    public final void a() {
        ArrayList arrayList = this.f3198a;
        View view = (View) arrayList.get(arrayList.size() - 1);
        b3 b3VarH = h(view);
        this.f3200c = this.f3203f.f3095x.d(view);
        b3VarH.getClass();
    }

    public final void b() {
        this.f3198a.clear();
        this.f3199b = Integer.MIN_VALUE;
        this.f3200c = Integer.MIN_VALUE;
        this.f3201d = 0;
    }

    public final int c() {
        boolean z2 = this.f3203f.C;
        ArrayList arrayList = this.f3198a;
        return z2 ? e(arrayList.size() - 1, -1, false, true) : e(0, arrayList.size(), false, true);
    }

    public final int d() {
        boolean z2 = this.f3203f.C;
        ArrayList arrayList = this.f3198a;
        return z2 ? e(0, arrayList.size(), false, true) : e(arrayList.size() - 1, -1, false, true);
    }

    public final int e(int i6, int i10, boolean z2, boolean z3) {
        StaggeredGridLayoutManager staggeredGridLayoutManager = this.f3203f;
        int iJ = staggeredGridLayoutManager.f3095x.j();
        int iH = staggeredGridLayoutManager.f3095x.h();
        int i11 = i10 > i6 ? 1 : -1;
        while (i6 != i10) {
            View view = (View) this.f3198a.get(i6);
            int iF = staggeredGridLayoutManager.f3095x.f(view);
            int iD = staggeredGridLayoutManager.f3095x.d(view);
            boolean z9 = false;
            boolean z10 = !z3 ? iF >= iH : iF > iH;
            if (!z3 ? iD > iJ : iD >= iJ) {
                z9 = true;
            }
            if (z10 && z9) {
                if (z2) {
                    return x1.K(view);
                }
                if (iF < iJ || iD > iH) {
                    return x1.K(view);
                }
            }
            i6 += i11;
        }
        return -1;
    }

    public final int f(int i6) {
        int i10 = this.f3200c;
        if (i10 != Integer.MIN_VALUE) {
            return i10;
        }
        if (this.f3198a.size() == 0) {
            return i6;
        }
        a();
        return this.f3200c;
    }

    public final View g(int i6, int i10) {
        ArrayList arrayList = this.f3198a;
        StaggeredGridLayoutManager staggeredGridLayoutManager = this.f3203f;
        View view = null;
        if (i10 != -1) {
            int size = arrayList.size() - 1;
            while (size >= 0) {
                View view2 = (View) arrayList.get(size);
                if ((staggeredGridLayoutManager.C && x1.K(view2) >= i6) || ((!staggeredGridLayoutManager.C && x1.K(view2) <= i6) || !view2.hasFocusable())) {
                    break;
                }
                size--;
                view = view2;
            }
        } else {
            int size2 = arrayList.size();
            int i11 = 0;
            while (i11 < size2) {
                View view3 = (View) arrayList.get(i11);
                if ((staggeredGridLayoutManager.C && x1.K(view3) <= i6) || ((!staggeredGridLayoutManager.C && x1.K(view3) >= i6) || !view3.hasFocusable())) {
                    break;
                }
                i11++;
                view = view3;
            }
        }
        return view;
    }

    public final int i(int i6) {
        int i10 = this.f3199b;
        if (i10 != Integer.MIN_VALUE) {
            return i10;
        }
        ArrayList arrayList = this.f3198a;
        if (arrayList.size() == 0) {
            return i6;
        }
        View view = (View) arrayList.get(0);
        b3 b3VarH = h(view);
        this.f3199b = this.f3203f.f3095x.f(view);
        b3VarH.getClass();
        return this.f3199b;
    }
}
