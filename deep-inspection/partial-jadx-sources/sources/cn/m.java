package cn;

import androidx.appcompat.widget.b3;
import j8.j0;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import jc.q1;
import of.f1;
import y0.b1;

/* JADX INFO: loaded from: classes2.dex */
public abstract class m extends n {
    public static final c A0(b1 b1Var, um.e eVar) {
        return new c(new g(new b1(b1Var), true, new q1(19, eVar)), f1.I, 1);
    }

    public static final g B0(j jVar, um.c cVar) {
        gi.k.m(jVar, "<this>");
        return new g(jVar, false, cVar);
    }

    public static final Object C0(g gVar) {
        f fVar = new f(gVar);
        if (fVar.hasNext()) {
            return fVar.next();
        }
        throw new NoSuchElementException("Sequence is empty.");
    }

    public static final Object D0(g gVar) {
        f fVar = new f(gVar);
        if (fVar.hasNext()) {
            return fVar.next();
        }
        return null;
    }

    public static final c E0(j jVar, um.c cVar) {
        gi.k.m(cVar, "transform");
        return new c(jVar, cVar, 1);
    }

    public static final g F0(j jVar, um.c cVar) {
        return B0(new c(jVar, cVar, 1), f1.J);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static final j G0(c cVar, int i6) {
        if (!(i6 >= 0)) {
            throw new IllegalArgumentException(b3.d("Requested element count ", i6, " is less than zero.").toString());
        }
        if (i6 == 0) {
            return e.f4700a;
        }
        return cVar instanceof d ? ((d) cVar).a(i6) : new o(cVar, i6);
    }

    public static final List H0(j jVar) {
        gi.k.m(jVar, "<this>");
        return uh.a.U(I0(jVar));
    }

    public static final ArrayList I0(j jVar) {
        gi.k.m(jVar, "<this>");
        ArrayList arrayList = new ArrayList();
        Iterator it = jVar.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next());
        }
        return arrayList;
    }

    public static final int w0(j jVar) {
        gi.k.m(jVar, "<this>");
        Iterator it = jVar.iterator();
        int i6 = 0;
        while (it.hasNext()) {
            it.next();
            i6++;
            if (i6 < 0) {
                uh.a.j0();
                throw null;
            }
        }
        return i6;
    }

    public static final c x0(g gVar, j0 j0Var) {
        return new c(gVar, j0Var, 0);
    }

    public static final Object y0(j jVar, int i6) {
        if (i6 < 0) {
            return null;
        }
        int i10 = 0;
        for (Object obj : jVar) {
            int i11 = i10 + 1;
            if (i6 == i10) {
                return obj;
            }
            i10 = i11;
        }
        return null;
    }

    public static final g z0(j jVar, um.c cVar) {
        gi.k.m(jVar, "<this>");
        gi.k.m(cVar, "predicate");
        return new g(jVar, true, cVar);
    }
}
