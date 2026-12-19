package r3;

import android.animation.Animator;
import android.animation.TimeInterpolator;
import android.util.SparseArray;
import android.util.SparseIntArray;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ListView;
import androidx.appcompat.widget.d4;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.item.ItemKt;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.WeakHashMap;
import y0.k0;
import y0.q0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public abstract class r implements Cloneable {
    public static final int[] A = {2, 1, 3, 4};
    public static final e2.b B = new e2.b();
    public static final ThreadLocal C = new ThreadLocal();

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public ArrayList f21168q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public ArrayList f21169r;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public gi.k f21175y;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f21158e = getClass().getName();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f21159h = -1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f21160i = -1;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public TimeInterpolator f21161j = null;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayList f21162k = new ArrayList();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList f21163l = new ArrayList();

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public w8.h0 f21164m = new w8.h0(8);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public w8.h0 f21165n = new w8.h0(8);

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public w f21166o = null;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final int[] f21167p = A;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final ArrayList f21170s = new ArrayList();

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f21171t = 0;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public boolean f21172u = false;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f21173v = false;
    public ArrayList w = null;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public ArrayList f21174x = new ArrayList();

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public e2.b f21176z = B;

    public static void c(w8.h0 h0Var, View view, x xVar) {
        ((androidx.collection.b) h0Var.f24860a).put(view, xVar);
        int id2 = view.getId();
        if (id2 >= 0) {
            if (((SparseArray) h0Var.f24861b).indexOfKey(id2) >= 0) {
                ((SparseArray) h0Var.f24861b).put(id2, null);
            } else {
                ((SparseArray) h0Var.f24861b).put(id2, view);
            }
        }
        WeakHashMap weakHashMap = y0.f25901a;
        String strK = q0.k(view);
        if (strK != null) {
            if (((androidx.collection.b) h0Var.f24863d).containsKey(strK)) {
                ((androidx.collection.b) h0Var.f24863d).put(strK, null);
            } else {
                ((androidx.collection.b) h0Var.f24863d).put(strK, view);
            }
        }
        if (view.getParent() instanceof ListView) {
            ListView listView = (ListView) view.getParent();
            if (listView.getAdapter().hasStableIds()) {
                long itemIdAtPosition = listView.getItemIdAtPosition(listView.getPositionForView(view));
                androidx.collection.d dVar = (androidx.collection.d) h0Var.f24862c;
                if (dVar.f1411e) {
                    dVar.c();
                }
                if (k9.c.g(dVar.f1412h, dVar.f1414j, itemIdAtPosition) < 0) {
                    k0.r(view, true);
                    ((androidx.collection.d) h0Var.f24862c).e(view, itemIdAtPosition);
                    return;
                }
                View view2 = (View) ((androidx.collection.d) h0Var.f24862c).d(null, itemIdAtPosition);
                if (view2 != null) {
                    k0.r(view2, false);
                    ((androidx.collection.d) h0Var.f24862c).e(null, itemIdAtPosition);
                }
            }
        }
    }

    public static androidx.collection.b p() {
        ThreadLocal threadLocal = C;
        androidx.collection.b bVar = (androidx.collection.b) threadLocal.get();
        if (bVar != null) {
            return bVar;
        }
        androidx.collection.b bVar2 = new androidx.collection.b();
        threadLocal.set(bVar2);
        return bVar2;
    }

    public static boolean u(x xVar, x xVar2, String str) {
        Object obj = xVar.f21183a.get(str);
        Object obj2 = xVar2.f21183a.get(str);
        if (obj == null && obj2 == null) {
            return false;
        }
        if (obj == null || obj2 == null) {
            return true;
        }
        return !obj.equals(obj2);
    }

    public void A(long j10) {
        this.f21160i = j10;
    }

    public void B(gi.k kVar) {
        this.f21175y = kVar;
    }

    public void C(TimeInterpolator timeInterpolator) {
        this.f21161j = timeInterpolator;
    }

    public void D(e2.b bVar) {
        if (bVar == null) {
            this.f21176z = B;
        } else {
            this.f21176z = bVar;
        }
    }

    public void E() {
    }

    public void F(long j10) {
        this.f21159h = j10;
    }

    public final void G() {
        if (this.f21171t == 0) {
            ArrayList arrayList = this.w;
            if (arrayList != null && arrayList.size() > 0) {
                ArrayList arrayList2 = (ArrayList) this.w.clone();
                int size = arrayList2.size();
                for (int i6 = 0; i6 < size; i6++) {
                    ((q) arrayList2.get(i6)).e(this);
                }
            }
            this.f21173v = false;
        }
        this.f21171t++;
    }

    public String H(String str) {
        StringBuilder sbO = com.honeyspace.ui.common.parser.a.o(str);
        sbO.append(getClass().getSimpleName());
        sbO.append(ItemKt.OLD_TYPE_DELIMITER);
        sbO.append(Integer.toHexString(hashCode()));
        sbO.append(": ");
        String string = sbO.toString();
        if (this.f21160i != -1) {
            StringBuilder sbQ = com.honeyspace.ui.common.parser.a.q(string, "dur(");
            sbQ.append(this.f21160i);
            sbQ.append(") ");
            string = sbQ.toString();
        }
        if (this.f21159h != -1) {
            StringBuilder sbQ2 = com.honeyspace.ui.common.parser.a.q(string, "dly(");
            sbQ2.append(this.f21159h);
            sbQ2.append(") ");
            string = sbQ2.toString();
        }
        if (this.f21161j != null) {
            StringBuilder sbQ3 = com.honeyspace.ui.common.parser.a.q(string, "interp(");
            sbQ3.append(this.f21161j);
            sbQ3.append(") ");
            string = sbQ3.toString();
        }
        ArrayList arrayList = this.f21162k;
        int size = arrayList.size();
        ArrayList arrayList2 = this.f21163l;
        if (size <= 0 && arrayList2.size() <= 0) {
            return string;
        }
        String strJ = com.honeyspace.ui.common.parser.a.j(string, "tgts(");
        if (arrayList.size() > 0) {
            for (int i6 = 0; i6 < arrayList.size(); i6++) {
                if (i6 > 0) {
                    strJ = com.honeyspace.ui.common.parser.a.j(strJ, ", ");
                }
                StringBuilder sbO2 = com.honeyspace.ui.common.parser.a.o(strJ);
                sbO2.append(arrayList.get(i6));
                strJ = sbO2.toString();
            }
        }
        if (arrayList2.size() > 0) {
            for (int i10 = 0; i10 < arrayList2.size(); i10++) {
                if (i10 > 0) {
                    strJ = com.honeyspace.ui.common.parser.a.j(strJ, ", ");
                }
                StringBuilder sbO3 = com.honeyspace.ui.common.parser.a.o(strJ);
                sbO3.append(arrayList2.get(i10));
                strJ = sbO3.toString();
            }
        }
        return com.honeyspace.ui.common.parser.a.j(strJ, ")");
    }

    public void a(q qVar) {
        if (this.w == null) {
            this.w = new ArrayList();
        }
        this.w.add(qVar);
    }

    public void b(View view) {
        this.f21163l.add(view);
    }

    public void d() {
        ArrayList arrayList = this.f21170s;
        int size = arrayList.size();
        while (true) {
            size--;
            if (size < 0) {
                break;
            } else {
                ((Animator) arrayList.get(size)).cancel();
            }
        }
        ArrayList arrayList2 = this.w;
        if (arrayList2 == null || arrayList2.size() <= 0) {
            return;
        }
        ArrayList arrayList3 = (ArrayList) this.w.clone();
        int size2 = arrayList3.size();
        for (int i6 = 0; i6 < size2; i6++) {
            ((q) arrayList3.get(i6)).b();
        }
    }

    public abstract void e(x xVar);

    public final void f(View view, boolean z2) {
        if (view == null) {
            return;
        }
        view.getId();
        if (view.getParent() instanceof ViewGroup) {
            x xVar = new x(view);
            if (z2) {
                h(xVar);
            } else {
                e(xVar);
            }
            xVar.f21185c.add(this);
            g(xVar);
            if (z2) {
                c(this.f21164m, view, xVar);
            } else {
                c(this.f21165n, view, xVar);
            }
        }
        if (view instanceof ViewGroup) {
            ViewGroup viewGroup = (ViewGroup) view;
            for (int i6 = 0; i6 < viewGroup.getChildCount(); i6++) {
                f(viewGroup.getChildAt(i6), z2);
            }
        }
    }

    public void g(x xVar) {
    }

    public abstract void h(x xVar);

    public final void i(ViewGroup viewGroup, boolean z2) {
        j(z2);
        ArrayList arrayList = this.f21162k;
        int size = arrayList.size();
        ArrayList arrayList2 = this.f21163l;
        if (size <= 0 && arrayList2.size() <= 0) {
            f(viewGroup, z2);
            return;
        }
        for (int i6 = 0; i6 < arrayList.size(); i6++) {
            View viewFindViewById = viewGroup.findViewById(((Integer) arrayList.get(i6)).intValue());
            if (viewFindViewById != null) {
                x xVar = new x(viewFindViewById);
                if (z2) {
                    h(xVar);
                } else {
                    e(xVar);
                }
                xVar.f21185c.add(this);
                g(xVar);
                if (z2) {
                    c(this.f21164m, viewFindViewById, xVar);
                } else {
                    c(this.f21165n, viewFindViewById, xVar);
                }
            }
        }
        for (int i10 = 0; i10 < arrayList2.size(); i10++) {
            View view = (View) arrayList2.get(i10);
            x xVar2 = new x(view);
            if (z2) {
                h(xVar2);
            } else {
                e(xVar2);
            }
            xVar2.f21185c.add(this);
            g(xVar2);
            if (z2) {
                c(this.f21164m, view, xVar2);
            } else {
                c(this.f21165n, view, xVar2);
            }
        }
    }

    public final void j(boolean z2) {
        if (z2) {
            ((androidx.collection.b) this.f21164m.f24860a).clear();
            ((SparseArray) this.f21164m.f24861b).clear();
            ((androidx.collection.d) this.f21164m.f24862c).a();
        } else {
            ((androidx.collection.b) this.f21165n.f24860a).clear();
            ((SparseArray) this.f21165n.f24861b).clear();
            ((androidx.collection.d) this.f21165n.f24862c).a();
        }
    }

    @Override // 
    /* JADX INFO: renamed from: k */
    public r clone() {
        try {
            r rVar = (r) super.clone();
            rVar.f21174x = new ArrayList();
            rVar.f21164m = new w8.h0(8);
            rVar.f21165n = new w8.h0(8);
            rVar.f21168q = null;
            rVar.f21169r = null;
            return rVar;
        } catch (CloneNotSupportedException unused) {
            return null;
        }
    }

    public Animator l(ViewGroup viewGroup, x xVar, x xVar2) {
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:15:0x003e  */
    public void m(ViewGroup viewGroup, w8.h0 h0Var, w8.h0 h0Var2, ArrayList arrayList, ArrayList arrayList2) {
        Animator animatorL;
        View view;
        Animator animator;
        x xVar;
        Animator animator2;
        x xVar2;
        androidx.collection.b bVarP = p();
        SparseIntArray sparseIntArray = new SparseIntArray();
        int size = arrayList.size();
        for (int i6 = 0; i6 < size; i6++) {
            x xVar3 = (x) arrayList.get(i6);
            x xVar4 = (x) arrayList2.get(i6);
            if (xVar3 != null && !xVar3.f21185c.contains(this)) {
                xVar3 = null;
            }
            if (xVar4 != null && !xVar4.f21185c.contains(this)) {
                xVar4 = null;
            }
            if (xVar3 != null || xVar4 != null) {
                if ((xVar3 == null || xVar4 == null || s(xVar3, xVar4)) && (animatorL = l(viewGroup, xVar3, xVar4)) != null) {
                    if (xVar4 != null) {
                        String[] strArrQ = q();
                        view = xVar4.f21184b;
                        if (strArrQ != null && strArrQ.length > 0) {
                            xVar2 = new x(view);
                            x xVar5 = (x) ((androidx.collection.b) h0Var2.f24860a).get(view);
                            if (xVar5 != null) {
                                int i10 = 0;
                                while (i10 < strArrQ.length) {
                                    HashMap map = xVar2.f21183a;
                                    Animator animator3 = animatorL;
                                    String str = strArrQ[i10];
                                    map.put(str, xVar5.f21183a.get(str));
                                    i10++;
                                    animatorL = animator3;
                                    strArrQ = strArrQ;
                                }
                            }
                            Animator animator4 = animatorL;
                            int size2 = bVarP.size();
                            int i11 = 0;
                            while (true) {
                                if (i11 >= size2) {
                                    animator2 = animator4;
                                    break;
                                }
                                p pVar = (p) bVarP.get((Animator) bVarP.keyAt(i11));
                                if (pVar.f21155c != null && pVar.f21153a == view && pVar.f21154b.equals(this.f21158e) && pVar.f21155c.equals(xVar2)) {
                                    animator2 = null;
                                    break;
                                }
                                i11++;
                            }
                        } else {
                            animator2 = animatorL;
                            xVar2 = null;
                        }
                        animator = animator2;
                        xVar = xVar2;
                    } else {
                        view = xVar3.f21184b;
                        animator = animatorL;
                        xVar = null;
                    }
                    if (animator != null) {
                        String str2 = this.f21158e;
                        d4 d4Var = y.f21186a;
                        bVarP.put(animator, new p(view, str2, this, new h0(viewGroup), xVar));
                        this.f21174x.add(animator);
                    }
                }
            }
        }
        if (sparseIntArray.size() != 0) {
            for (int i12 = 0; i12 < sparseIntArray.size(); i12++) {
                Animator animator5 = (Animator) this.f21174x.get(sparseIntArray.keyAt(i12));
                animator5.setStartDelay(animator5.getStartDelay() + (((long) sparseIntArray.valueAt(i12)) - Long.MAX_VALUE));
            }
        }
    }

    public final void n() {
        int i6 = this.f21171t - 1;
        this.f21171t = i6;
        if (i6 == 0) {
            ArrayList arrayList = this.w;
            if (arrayList != null && arrayList.size() > 0) {
                ArrayList arrayList2 = (ArrayList) this.w.clone();
                int size = arrayList2.size();
                for (int i10 = 0; i10 < size; i10++) {
                    ((q) arrayList2.get(i10)).c(this);
                }
            }
            for (int i11 = 0; i11 < ((androidx.collection.d) this.f21164m.f24862c).f(); i11++) {
                View view = (View) ((androidx.collection.d) this.f21164m.f24862c).g(i11);
                if (view != null) {
                    WeakHashMap weakHashMap = y0.f25901a;
                    k0.r(view, false);
                }
            }
            for (int i12 = 0; i12 < ((androidx.collection.d) this.f21165n.f24862c).f(); i12++) {
                View view2 = (View) ((androidx.collection.d) this.f21165n.f24862c).g(i12);
                if (view2 != null) {
                    WeakHashMap weakHashMap2 = y0.f25901a;
                    k0.r(view2, false);
                }
            }
            this.f21173v = true;
        }
    }

    public final x o(View view, boolean z2) {
        w wVar = this.f21166o;
        if (wVar != null) {
            return wVar.o(view, z2);
        }
        ArrayList arrayList = z2 ? this.f21168q : this.f21169r;
        if (arrayList == null) {
            return null;
        }
        int size = arrayList.size();
        int i6 = 0;
        while (true) {
            if (i6 >= size) {
                i6 = -1;
                break;
            }
            x xVar = (x) arrayList.get(i6);
            if (xVar == null) {
                return null;
            }
            if (xVar.f21184b == view) {
                break;
            }
            i6++;
        }
        if (i6 >= 0) {
            return (x) (z2 ? this.f21169r : this.f21168q).get(i6);
        }
        return null;
    }

    public String[] q() {
        return null;
    }

    public final x r(View view, boolean z2) {
        w wVar = this.f21166o;
        if (wVar != null) {
            return wVar.r(view, z2);
        }
        return (x) ((androidx.collection.b) (z2 ? this.f21164m : this.f21165n).f24860a).get(view);
    }

    public boolean s(x xVar, x xVar2) {
        if (xVar == null || xVar2 == null) {
            return false;
        }
        String[] strArrQ = q();
        if (strArrQ == null) {
            Iterator it = xVar.f21183a.keySet().iterator();
            while (it.hasNext()) {
                if (u(xVar, xVar2, (String) it.next())) {
                }
            }
            return false;
        }
        for (String str : strArrQ) {
            if (!u(xVar, xVar2, str)) {
            }
        }
        return false;
        return true;
    }

    public final boolean t(View view) {
        int id2 = view.getId();
        ArrayList arrayList = this.f21162k;
        int size = arrayList.size();
        ArrayList arrayList2 = this.f21163l;
        return (size == 0 && arrayList2.size() == 0) || arrayList.contains(Integer.valueOf(id2)) || arrayList2.contains(view);
    }

    public final String toString() {
        return H("");
    }

    public void v(View view) {
        if (this.f21173v) {
            return;
        }
        ArrayList arrayList = this.f21170s;
        for (int size = arrayList.size() - 1; size >= 0; size--) {
            ((Animator) arrayList.get(size)).pause();
        }
        ArrayList arrayList2 = this.w;
        if (arrayList2 != null && arrayList2.size() > 0) {
            ArrayList arrayList3 = (ArrayList) this.w.clone();
            int size2 = arrayList3.size();
            for (int i6 = 0; i6 < size2; i6++) {
                ((q) arrayList3.get(i6)).a();
            }
        }
        this.f21172u = true;
    }

    public void w(q qVar) {
        ArrayList arrayList = this.w;
        if (arrayList == null) {
            return;
        }
        arrayList.remove(qVar);
        if (this.w.size() == 0) {
            this.w = null;
        }
    }

    public void x(View view) {
        this.f21163l.remove(view);
    }

    public void y(ViewGroup viewGroup) {
        if (this.f21172u) {
            if (!this.f21173v) {
                ArrayList arrayList = this.f21170s;
                int size = arrayList.size();
                while (true) {
                    size--;
                    if (size < 0) {
                        break;
                    } else {
                        ((Animator) arrayList.get(size)).resume();
                    }
                }
                ArrayList arrayList2 = this.w;
                if (arrayList2 != null && arrayList2.size() > 0) {
                    ArrayList arrayList3 = (ArrayList) this.w.clone();
                    int size2 = arrayList3.size();
                    for (int i6 = 0; i6 < size2; i6++) {
                        ((q) arrayList3.get(i6)).d();
                    }
                }
            }
            this.f21172u = false;
        }
    }

    public void z() {
        G();
        androidx.collection.b bVarP = p();
        for (Animator animator : this.f21174x) {
            if (bVarP.containsKey(animator)) {
                G();
                if (animator != null) {
                    animator.addListener(new o(0, this, bVarP));
                    long j10 = this.f21160i;
                    if (j10 >= 0) {
                        animator.setDuration(j10);
                    }
                    long j11 = this.f21159h;
                    if (j11 >= 0) {
                        animator.setStartDelay(animator.getStartDelay() + j11);
                    }
                    TimeInterpolator timeInterpolator = this.f21161j;
                    if (timeInterpolator != null) {
                        animator.setInterpolator(timeInterpolator);
                    }
                    animator.addListener(new androidx.appcompat.widget.e(2, this));
                    animator.start();
                }
            }
        }
        this.f21174x.clear();
        n();
    }
}
