package androidx.recyclerview.widget;

import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.view.View;
import android.view.ViewPropertyAnimator;
import android.view.animation.PathInterpolator;
import java.util.ArrayList;
import java.util.List;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public class r extends y2 {

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static TimeInterpolator f3405x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final PathInterpolator f3406y = new PathInterpolator(0.4f, 0.6f, 0.0f, 1.0f);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayList f3407k = new ArrayList();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList f3408l = new ArrayList();

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ArrayList f3409m = new ArrayList();

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final ArrayList f3410n = new ArrayList();

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ArrayList f3411o = new ArrayList();

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final ArrayList f3412p = new ArrayList();

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final ArrayList f3413q = new ArrayList();

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final ArrayList f3414r = new ArrayList();

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final ArrayList f3415s = new ArrayList();

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final ArrayList f3416t = new ArrayList();

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final ArrayList f3417u = new ArrayList();

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f3418v = 0;
    public int w = 0;

    @Override // androidx.recyclerview.widget.t1
    public final boolean c(t2 t2Var, List list) {
        return !list.isEmpty() || p(t2Var);
    }

    @Override // androidx.recyclerview.widget.t1
    public final void f(t2 t2Var) {
        View view = t2Var.itemView;
        view.animate().cancel();
        ArrayList arrayList = this.f3409m;
        int size = arrayList.size();
        while (true) {
            size--;
            if (size < 0) {
                break;
            }
            if (((q) arrayList.get(size)).f3377a == t2Var) {
                view.setTranslationY(0.0f);
                view.setTranslationX(0.0f);
                d(t2Var);
                arrayList.remove(size);
            }
        }
        s(t2Var, this.f3410n);
        if (this.f3407k.remove(t2Var)) {
            view.setAlpha(1.0f);
            d(t2Var);
        }
        if (this.f3408l.remove(t2Var)) {
            view.setAlpha(1.0f);
            d(t2Var);
        }
        ArrayList arrayList2 = this.f3413q;
        int size2 = arrayList2.size();
        while (true) {
            size2--;
            if (size2 < 0) {
                break;
            }
            ArrayList arrayList3 = (ArrayList) arrayList2.get(size2);
            s(t2Var, arrayList3);
            if (arrayList3.isEmpty()) {
                arrayList2.remove(size2);
            }
        }
        ArrayList arrayList4 = this.f3412p;
        int size3 = arrayList4.size();
        while (true) {
            size3--;
            if (size3 < 0) {
                break;
            }
            ArrayList arrayList5 = (ArrayList) arrayList4.get(size3);
            int size4 = arrayList5.size();
            while (true) {
                size4--;
                if (size4 < 0) {
                    break;
                }
                if (((q) arrayList5.get(size4)).f3377a == t2Var) {
                    view.setTranslationY(0.0f);
                    view.setTranslationX(0.0f);
                    d(t2Var);
                    arrayList5.remove(size4);
                    if (!arrayList5.isEmpty()) {
                        break;
                    }
                    arrayList4.remove(size3);
                    break;
                }
            }
        }
        ArrayList arrayList6 = this.f3411o;
        int size5 = arrayList6.size();
        while (true) {
            size5--;
            if (size5 < 0) {
                this.f3416t.remove(t2Var);
                this.f3414r.remove(t2Var);
                this.f3417u.remove(t2Var);
                this.f3415s.remove(t2Var);
                r();
                return;
            }
            ArrayList arrayList7 = (ArrayList) arrayList6.get(size5);
            if (arrayList7.remove(t2Var)) {
                view.setAlpha(1.0f);
                d(t2Var);
                if (arrayList7.isEmpty()) {
                    arrayList6.remove(size5);
                }
            }
        }
    }

    @Override // androidx.recyclerview.widget.t1
    public final void g() {
        ArrayList arrayList = this.f3409m;
        int size = arrayList.size();
        while (true) {
            size--;
            if (size < 0) {
                break;
            }
            q qVar = (q) arrayList.get(size);
            View view = qVar.f3377a.itemView;
            view.setTranslationY(0.0f);
            view.setTranslationX(0.0f);
            d(qVar.f3377a);
            arrayList.remove(size);
        }
        ArrayList arrayList2 = this.f3407k;
        int size2 = arrayList2.size();
        while (true) {
            size2--;
            if (size2 < 0) {
                break;
            }
            d((t2) arrayList2.get(size2));
            arrayList2.remove(size2);
        }
        ArrayList arrayList3 = this.f3408l;
        int size3 = arrayList3.size();
        while (true) {
            size3--;
            if (size3 < 0) {
                break;
            }
            t2 t2Var = (t2) arrayList3.get(size3);
            t2Var.itemView.setAlpha(1.0f);
            d(t2Var);
            arrayList3.remove(size3);
        }
        ArrayList arrayList4 = this.f3410n;
        int size4 = arrayList4.size();
        while (true) {
            size4--;
            if (size4 < 0) {
                break;
            }
            p pVar = (p) arrayList4.get(size4);
            t2 t2Var2 = pVar.f3350a;
            if (t2Var2 != null) {
                t(pVar, t2Var2);
            }
            t2 t2Var3 = pVar.f3351b;
            if (t2Var3 != null) {
                t(pVar, t2Var3);
            }
        }
        arrayList4.clear();
        if (!j()) {
            return;
        }
        ArrayList arrayList5 = this.f3412p;
        int size5 = arrayList5.size();
        while (true) {
            size5--;
            if (size5 < 0) {
                break;
            }
            ArrayList arrayList6 = (ArrayList) arrayList5.get(size5);
            int size6 = arrayList6.size();
            while (true) {
                size6--;
                if (size6 >= 0) {
                    q qVar2 = (q) arrayList6.get(size6);
                    View view2 = qVar2.f3377a.itemView;
                    view2.setTranslationY(0.0f);
                    view2.setTranslationX(0.0f);
                    d(qVar2.f3377a);
                    arrayList6.remove(size6);
                    if (arrayList6.isEmpty()) {
                        arrayList5.remove(arrayList6);
                    }
                }
            }
        }
        ArrayList arrayList7 = this.f3411o;
        int size7 = arrayList7.size();
        while (true) {
            size7--;
            if (size7 < 0) {
                break;
            }
            ArrayList arrayList8 = (ArrayList) arrayList7.get(size7);
            int size8 = arrayList8.size();
            while (true) {
                size8--;
                if (size8 >= 0) {
                    t2 t2Var4 = (t2) arrayList8.get(size8);
                    t2Var4.itemView.setAlpha(1.0f);
                    d(t2Var4);
                    arrayList8.remove(size8);
                    if (arrayList8.isEmpty()) {
                        arrayList7.remove(arrayList8);
                    }
                }
            }
        }
        ArrayList arrayList9 = this.f3413q;
        int size9 = arrayList9.size();
        while (true) {
            size9--;
            if (size9 < 0) {
                q(this.f3416t);
                q(this.f3415s);
                q(this.f3414r);
                q(this.f3417u);
                e();
                return;
            }
            ArrayList arrayList10 = (ArrayList) arrayList9.get(size9);
            int size10 = arrayList10.size();
            while (true) {
                size10--;
                if (size10 >= 0) {
                    p pVar2 = (p) arrayList10.get(size10);
                    t2 t2Var5 = pVar2.f3350a;
                    if (t2Var5 != null) {
                        t(pVar2, t2Var5);
                    }
                    t2 t2Var6 = pVar2.f3351b;
                    if (t2Var6 != null) {
                        t(pVar2, t2Var6);
                    }
                    if (arrayList10.isEmpty()) {
                        arrayList9.remove(arrayList10);
                    }
                }
            }
        }
    }

    @Override // androidx.recyclerview.widget.t1
    public final void h() {
    }

    @Override // androidx.recyclerview.widget.t1
    public final long i() {
        return 100L;
    }

    @Override // androidx.recyclerview.widget.t1
    public final boolean j() {
        return (this.f3408l.isEmpty() && this.f3410n.isEmpty() && this.f3409m.isEmpty() && this.f3407k.isEmpty() && this.f3415s.isEmpty() && this.f3416t.isEmpty() && this.f3414r.isEmpty() && this.f3417u.isEmpty() && this.f3412p.isEmpty() && this.f3411o.isEmpty() && this.f3413q.isEmpty()) ? false : true;
    }

    @Override // androidx.recyclerview.widget.t1
    public final void k() {
        ArrayList<t2> arrayList = this.f3407k;
        boolean z2 = !arrayList.isEmpty();
        ArrayList arrayList2 = this.f3409m;
        boolean z3 = !arrayList2.isEmpty();
        ArrayList arrayList3 = this.f3410n;
        boolean z9 = !arrayList3.isEmpty();
        ArrayList arrayList4 = this.f3408l;
        boolean z10 = !arrayList4.isEmpty();
        if (z2 || z3 || z10 || z9) {
            for (t2 t2Var : arrayList) {
                View view = t2Var.itemView;
                ViewPropertyAnimator viewPropertyAnimatorAnimate = view.animate();
                long j10 = (view.getTag() == null || !view.getTag().equals("preferencecategory")) ? 100L : 0L;
                this.f3416t.add(t2Var);
                viewPropertyAnimatorAnimate.setDuration(j10).alpha(0.0f).setListener(new l(this, t2Var, viewPropertyAnimatorAnimate, view, 0)).start();
                z2 = z2;
            }
            boolean z11 = z2;
            arrayList.clear();
            int i6 = 0;
            if (z3) {
                ArrayList arrayList5 = new ArrayList();
                arrayList5.addAll(arrayList2);
                this.f3412p.add(arrayList5);
                arrayList2.clear();
                new k(this, arrayList5, i6).run();
            }
            if (z9) {
                ArrayList arrayList6 = new ArrayList();
                arrayList6.addAll(arrayList3);
                this.f3413q.add(arrayList6);
                arrayList3.clear();
                new k(this, arrayList6, 1).run();
            }
            if (z10) {
                ArrayList arrayList7 = new ArrayList();
                arrayList7.addAll(arrayList4);
                this.f3411o.add(arrayList7);
                arrayList4.clear();
                k kVar = new k(this, arrayList7, 2);
                if (!z11 && !z3 && !z9) {
                    kVar.run();
                    return;
                }
                View view2 = ((t2) arrayList7.get(0)).itemView;
                if (view2.getTag() != null && view2.getTag().equals("preferencecategory")) {
                    kVar.run();
                } else {
                    WeakHashMap weakHashMap = y0.y0.f25901a;
                    y0.k0.n(view2, kVar, 100L);
                }
            }
        }
    }

    @Override // androidx.recyclerview.widget.y2
    public boolean l(t2 t2Var) {
        u(t2Var);
        t2Var.itemView.setAlpha(0.0f);
        this.f3408l.add(t2Var);
        int i6 = this.f3418v;
        if ((i6 & 8) != 0) {
            return true;
        }
        this.f3418v = i6 | 8;
        return true;
    }

    @Override // androidx.recyclerview.widget.y2
    public boolean m(t2 t2Var, t2 t2Var2, int i6, int i10, int i11, int i12) {
        if (t2Var == t2Var2) {
            return n(t2Var, i6, i10, i11, i12);
        }
        float translationX = t2Var.itemView.getTranslationX();
        float translationY = t2Var.itemView.getTranslationY();
        float alpha = t2Var.itemView.getAlpha();
        u(t2Var);
        int i13 = (int) ((i11 - i6) - translationX);
        int i14 = (int) ((i12 - i10) - translationY);
        t2Var.itemView.setTranslationX(translationX);
        t2Var.itemView.setTranslationY(translationY);
        t2Var.itemView.setAlpha(alpha);
        if (t2Var2 != null) {
            u(t2Var2);
            t2Var2.itemView.setTranslationX(-i13);
            t2Var2.itemView.setTranslationY(-i14);
            t2Var2.itemView.setAlpha(0.0f);
        }
        this.f3410n.add(new p(t2Var, t2Var2, i6, i10, i11, i12));
        int i15 = this.f3418v;
        if ((i15 & 4) != 0) {
            return true;
        }
        this.f3418v = i15 | 4;
        return true;
    }

    @Override // androidx.recyclerview.widget.y2
    public boolean n(t2 t2Var, int i6, int i10, int i11, int i12) {
        View view = t2Var.itemView;
        int translationX = i6 + ((int) view.getTranslationX());
        int translationY = i10 + ((int) t2Var.itemView.getTranslationY());
        u(t2Var);
        int i13 = i11 - translationX;
        int i14 = i12 - translationY;
        if (i13 == 0 && i14 == 0) {
            d(t2Var);
            return false;
        }
        if (i13 != 0) {
            view.setTranslationX(-i13);
        }
        if (i14 != 0) {
            view.setTranslationY(-i14);
        }
        this.f3409m.add(new q(t2Var, translationX, translationY, i11, i12));
        int i15 = this.f3418v;
        if ((i15 & 2) != 0) {
            return true;
        }
        this.f3418v = i15 | 2;
        return true;
    }

    @Override // androidx.recyclerview.widget.y2
    public boolean o(t2 t2Var) {
        u(t2Var);
        this.f3407k.add(t2Var);
        if (t2Var.itemView.getBottom() > this.w) {
            this.w = t2Var.itemView.getBottom();
        }
        int i6 = this.f3418v;
        if ((i6 & 1) == 0) {
            this.f3418v = i6 | 1;
        }
        return true;
    }

    public final void q(ArrayList arrayList) {
        int size = arrayList.size();
        while (true) {
            size--;
            if (size < 0) {
                return;
            } else {
                ((t2) arrayList.get(size)).itemView.animate().cancel();
            }
        }
    }

    public final void r() {
        if (j()) {
            return;
        }
        e();
    }

    public final void s(t2 t2Var, ArrayList arrayList) {
        int size = arrayList.size();
        while (true) {
            size--;
            if (size < 0) {
                return;
            }
            p pVar = (p) arrayList.get(size);
            if (t(pVar, t2Var) && pVar.f3350a == null && pVar.f3351b == null) {
                arrayList.remove(pVar);
            }
        }
    }

    public final boolean t(p pVar, t2 t2Var) {
        if (pVar.f3351b == t2Var) {
            pVar.f3351b = null;
        } else {
            if (pVar.f3350a != t2Var) {
                return false;
            }
            pVar.f3350a = null;
        }
        t2Var.itemView.setAlpha(1.0f);
        t2Var.itemView.setTranslationX(0.0f);
        t2Var.itemView.setTranslationY(0.0f);
        d(t2Var);
        return true;
    }

    public final void u(t2 t2Var) {
        if (f3405x == null) {
            f3405x = new ValueAnimator().getInterpolator();
        }
        t2Var.itemView.animate().setInterpolator(f3405x);
        f(t2Var);
    }
}
