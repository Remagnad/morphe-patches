package androidx.recyclerview.widget;

import android.view.View;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class r0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f3420b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f3421c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f3422d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f3423e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f3424f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f3425g;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f3428j;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f3430l;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f3419a = true;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f3426h = 0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f3427i = 0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public List f3429k = null;

    public final void a(View view) {
        int iA;
        int size = this.f3429k.size();
        View view2 = null;
        int i6 = Integer.MAX_VALUE;
        for (int i10 = 0; i10 < size; i10++) {
            View view3 = ((t2) this.f3429k.get(i10)).itemView;
            y1 y1Var = (y1) view3.getLayoutParams();
            if (view3 != view && !y1Var.c() && (iA = (y1Var.a() - this.f3422d) * this.f3423e) >= 0 && iA < i6) {
                view2 = view3;
                if (iA == 0) {
                    break;
                } else {
                    i6 = iA;
                }
            }
        }
        if (view2 == null) {
            this.f3422d = -1;
        } else {
            this.f3422d = ((y1) view2.getLayoutParams()).a();
        }
    }

    public final View b(f2 f2Var) {
        List list = this.f3429k;
        if (list == null) {
            View viewD = f2Var.d(this.f3422d);
            this.f3422d += this.f3423e;
            return viewD;
        }
        int size = list.size();
        for (int i6 = 0; i6 < size; i6++) {
            View view = ((t2) this.f3429k.get(i6)).itemView;
            y1 y1Var = (y1) view.getLayoutParams();
            if (!y1Var.c() && this.f3422d == y1Var.a()) {
                a(view);
                return view;
            }
        }
        return null;
    }
}
