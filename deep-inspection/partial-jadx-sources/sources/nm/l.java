package nm;

import java.util.AbstractCollection;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.List;
import java.util.NoSuchElementException;
import y0.b1;

/* JADX INFO: loaded from: classes2.dex */
public abstract class l extends k {
    public static final Object A0(List list) {
        gi.k.m(list, "<this>");
        if (list.isEmpty()) {
            return null;
        }
        return list.remove(0);
    }

    public static final Object B0(List list) {
        if (list.isEmpty()) {
            throw new NoSuchElementException("List is empty.");
        }
        return list.remove(uh.a.F(list));
    }

    public static final void x0(Iterable iterable, AbstractCollection abstractCollection) {
        gi.k.m(iterable, "elements");
        if (iterable instanceof Collection) {
            abstractCollection.addAll((Collection) iterable);
            return;
        }
        Iterator it = iterable.iterator();
        while (it.hasNext()) {
            abstractCollection.add(it.next());
        }
    }

    public static final void y0(ArrayList arrayList, b1 b1Var) {
        Iterator it = b1Var.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next());
        }
    }

    public static final void z0(List list, Object[] objArr) {
        gi.k.m(list, "<this>");
        gi.k.m(objArr, "elements");
        list.addAll(j.a1(objArr));
    }
}
