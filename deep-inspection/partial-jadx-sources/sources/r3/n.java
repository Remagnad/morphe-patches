package r3;

import android.graphics.Rect;
import android.view.View;
import android.view.ViewGroup;
import androidx.fragment.app.q1;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class n extends q1 {
    @Override // androidx.fragment.app.q1
    public final void a(View view, Object obj) {
        ((r) obj).b(view);
    }

    @Override // androidx.fragment.app.q1
    public final void b(Object obj, ArrayList arrayList) {
        r rVar = (r) obj;
        if (rVar == null) {
            return;
        }
        int i6 = 0;
        if (rVar instanceof w) {
            w wVar = (w) rVar;
            int size = wVar.D.size();
            while (i6 < size) {
                b((i6 < 0 || i6 >= wVar.D.size()) ? null : (r) wVar.D.get(i6), arrayList);
                i6++;
            }
            return;
        }
        if (((q1.h(rVar.f21162k) && q1.h(null) && q1.h(null)) ? false : true) || !q1.h(rVar.f21163l)) {
            return;
        }
        int size2 = arrayList.size();
        while (i6 < size2) {
            rVar.b((View) arrayList.get(i6));
            i6++;
        }
    }

    @Override // androidx.fragment.app.q1
    public final void c(ViewGroup viewGroup, Object obj) {
        u.a(viewGroup, (r) obj);
    }

    @Override // androidx.fragment.app.q1
    public final boolean e(Object obj) {
        return obj instanceof r;
    }

    @Override // androidx.fragment.app.q1
    public final Object f(Object obj) {
        if (obj != null) {
            return ((r) obj).clone();
        }
        return null;
    }

    @Override // androidx.fragment.app.q1
    public final Object i(Object obj, Object obj2, Object obj3) {
        r rVar = (r) obj;
        r rVar2 = (r) obj2;
        r rVar3 = (r) obj3;
        if (rVar != null && rVar2 != null) {
            w wVar = new w();
            wVar.I(rVar);
            wVar.I(rVar2);
            wVar.E = false;
            rVar = wVar;
        } else if (rVar == null) {
            rVar = rVar2 != null ? rVar2 : null;
        }
        if (rVar3 == null) {
            return rVar;
        }
        w wVar2 = new w();
        if (rVar != null) {
            wVar2.I(rVar);
        }
        wVar2.I(rVar3);
        return wVar2;
    }

    @Override // androidx.fragment.app.q1
    public final Object j(Object obj, Object obj2) {
        w wVar = new w();
        if (obj != null) {
            wVar.I((r) obj);
        }
        wVar.I((r) obj2);
        return wVar;
    }

    @Override // androidx.fragment.app.q1
    public final void k(Object obj, View view, ArrayList arrayList) {
        ((r) obj).a(new k(view, arrayList));
    }

    @Override // androidx.fragment.app.q1
    public final void l(Object obj, Object obj2, ArrayList arrayList, Object obj3, ArrayList arrayList2) {
        ((r) obj).a(new l(this, obj2, arrayList, obj3, arrayList2));
    }

    @Override // androidx.fragment.app.q1
    public final void m(View view, Object obj) {
        if (view != null) {
            q1.g(new Rect(), view);
            ((r) obj).B(new j());
        }
    }

    @Override // androidx.fragment.app.q1
    public final void n(Object obj, Rect rect) {
        ((r) obj).B(new j());
    }

    @Override // androidx.fragment.app.q1
    public final void o(Object obj, u0.d dVar, android.support.v4.media.i iVar) {
        r rVar = (r) obj;
        dVar.b(new android.support.v4.media.n(this, rVar, 12));
        rVar.a(new m(iVar));
    }

    @Override // androidx.fragment.app.q1
    public final void p(Object obj, View view, ArrayList arrayList) {
        w wVar = (w) obj;
        ArrayList arrayList2 = wVar.f21163l;
        arrayList2.clear();
        int size = arrayList.size();
        for (int i6 = 0; i6 < size; i6++) {
            q1.d((View) arrayList.get(i6), arrayList2);
        }
        arrayList2.add(view);
        arrayList.add(view);
        b(wVar, arrayList);
    }

    @Override // androidx.fragment.app.q1
    public final void q(Object obj, ArrayList arrayList, ArrayList arrayList2) {
        w wVar = (w) obj;
        if (wVar != null) {
            ArrayList arrayList3 = wVar.f21163l;
            arrayList3.clear();
            arrayList3.addAll(arrayList2);
            s(wVar, arrayList, arrayList2);
        }
    }

    @Override // androidx.fragment.app.q1
    public final Object r(Object obj) {
        if (obj == null) {
            return null;
        }
        w wVar = new w();
        wVar.I((r) obj);
        return wVar;
    }

    public final void s(Object obj, ArrayList arrayList, ArrayList arrayList2) {
        r rVar = (r) obj;
        int i6 = 0;
        if (rVar instanceof w) {
            w wVar = (w) rVar;
            int size = wVar.D.size();
            while (i6 < size) {
                s((i6 < 0 || i6 >= wVar.D.size()) ? null : (r) wVar.D.get(i6), arrayList, arrayList2);
                i6++;
            }
            return;
        }
        if ((q1.h(rVar.f21162k) && q1.h(null) && q1.h(null)) ? false : true) {
            return;
        }
        ArrayList arrayList3 = rVar.f21163l;
        if (arrayList3.size() != arrayList.size() || !arrayList3.containsAll(arrayList)) {
            return;
        }
        int size2 = arrayList2 == null ? 0 : arrayList2.size();
        while (i6 < size2) {
            rVar.b((View) arrayList2.get(i6));
            i6++;
        }
        int size3 = arrayList.size();
        while (true) {
            size3--;
            if (size3 < 0) {
                return;
            } else {
                rVar.x((View) arrayList.get(size3));
            }
        }
    }
}
