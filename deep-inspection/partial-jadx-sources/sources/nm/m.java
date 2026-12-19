package nm;

import androidx.appcompat.widget.b3;
import java.util.AbstractCollection;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.NoSuchElementException;
import java.util.Set;
import y0.b1;

/* JADX INFO: loaded from: classes2.dex */
public abstract class m extends l {
    public static final b1 C0(Iterable iterable) {
        gi.k.m(iterable, "<this>");
        return new b1(2, iterable);
    }

    public static final boolean D0(Iterable iterable, Object obj) {
        int iIndexOf;
        gi.k.m(iterable, "<this>");
        if (iterable instanceof Collection) {
            return ((Collection) iterable).contains(obj);
        }
        if (iterable instanceof List) {
            iIndexOf = ((List) iterable).indexOf(obj);
        } else {
            int i6 = 0;
            for (Object obj2 : iterable) {
                if (i6 < 0) {
                    uh.a.k0();
                    throw null;
                }
                if (gi.k.d(obj, obj2)) {
                    iIndexOf = i6;
                } else {
                    i6++;
                }
            }
            iIndexOf = -1;
        }
        return iIndexOf >= 0;
    }

    public static final List E0(List list) {
        gi.k.m(list, "<this>");
        return W0(Z0(list));
    }

    public static final ArrayList F0(List list, Class cls) {
        gi.k.m(list, "<this>");
        ArrayList arrayList = new ArrayList();
        for (Object obj : list) {
            if (cls.isInstance(obj)) {
                arrayList.add(obj);
            }
        }
        return arrayList;
    }

    public static final ArrayList G0(Iterable iterable) {
        gi.k.m(iterable, "<this>");
        ArrayList arrayList = new ArrayList();
        for (Object obj : iterable) {
            if (obj != null) {
                arrayList.add(obj);
            }
        }
        return arrayList;
    }

    public static final Object H0(List list) {
        gi.k.m(list, "<this>");
        if (list.isEmpty()) {
            throw new NoSuchElementException("List is empty.");
        }
        return list.get(0);
    }

    public static final Object I0(List list) {
        gi.k.m(list, "<this>");
        if (list.isEmpty()) {
            return null;
        }
        return list.get(0);
    }

    public static final Object J0(int i6, List list) {
        gi.k.m(list, "<this>");
        if (i6 < 0 || i6 > uh.a.F(list)) {
            return null;
        }
        return list.get(i6);
    }

    public static final int K0(ArrayList arrayList, Object obj) {
        gi.k.m(arrayList, "<this>");
        return arrayList.indexOf(obj);
    }

    public static final void L0(Iterable iterable, StringBuilder sb2, CharSequence charSequence, CharSequence charSequence2, CharSequence charSequence3, int i6, CharSequence charSequence4, um.c cVar) {
        gi.k.m(iterable, "<this>");
        gi.k.m(charSequence, "separator");
        gi.k.m(charSequence2, "prefix");
        gi.k.m(charSequence3, "postfix");
        gi.k.m(charSequence4, "truncated");
        sb2.append(charSequence2);
        int i10 = 0;
        for (Object obj : iterable) {
            i10++;
            if (i10 > 1) {
                sb2.append(charSequence);
            }
            if (i6 >= 0 && i10 > i6) {
                break;
            } else {
                gi.k.b(sb2, obj, cVar);
            }
        }
        if (i6 >= 0 && i10 > i6) {
            sb2.append(charSequence4);
        }
        sb2.append(charSequence3);
    }

    public static String M0(Iterable iterable, String str, String str2, String str3, um.c cVar, int i6) {
        if ((i6 & 1) != 0) {
            str = ", ";
        }
        String str4 = str;
        String str5 = (i6 & 2) != 0 ? "" : str2;
        String str6 = (i6 & 4) != 0 ? "" : str3;
        int i10 = (i6 & 8) != 0 ? -1 : 0;
        CharSequence charSequence = (i6 & 16) != 0 ? "..." : null;
        um.c cVar2 = (i6 & 32) != 0 ? null : cVar;
        gi.k.m(iterable, "<this>");
        gi.k.m(str4, "separator");
        gi.k.m(str5, "prefix");
        gi.k.m(str6, "postfix");
        gi.k.m(charSequence, "truncated");
        StringBuilder sb2 = new StringBuilder();
        L0(iterable, sb2, str4, str5, str6, i10, charSequence, cVar2);
        String string = sb2.toString();
        gi.k.l(string, "joinTo(StringBuilder(), …ed, transform).toString()");
        return string;
    }

    public static final Object N0(List list) {
        gi.k.m(list, "<this>");
        if (list.isEmpty()) {
            throw new NoSuchElementException("List is empty.");
        }
        return list.get(uh.a.F(list));
    }

    public static final Comparable O0(an.c cVar) {
        gi.k.m(cVar, "<this>");
        an.b it = cVar.iterator();
        if (!it.f538i) {
            throw new NoSuchElementException();
        }
        Comparable comparable = (Comparable) it.next();
        while (it.f538i) {
            Comparable comparable2 = (Comparable) it.next();
            if (comparable.compareTo(comparable2) < 0) {
                comparable = comparable2;
            }
        }
        return comparable;
    }

    public static final ArrayList P0(Iterable iterable, Collection collection) {
        gi.k.m(collection, "<this>");
        gi.k.m(iterable, "elements");
        if (!(iterable instanceof Collection)) {
            ArrayList arrayList = new ArrayList(collection);
            l.x0(iterable, arrayList);
            return arrayList;
        }
        Collection collection2 = (Collection) iterable;
        ArrayList arrayList2 = new ArrayList(collection2.size() + collection.size());
        arrayList2.addAll(collection);
        arrayList2.addAll(collection2);
        return arrayList2;
    }

    public static final List Q0(Iterable iterable) {
        gi.k.m(iterable, "<this>");
        if ((iterable instanceof Collection) && ((Collection) iterable).size() <= 1) {
            return W0(iterable);
        }
        List listY0 = Y0(iterable);
        Collections.reverse(listY0);
        return listY0;
    }

    public static final List R0(Iterable iterable, Comparator comparator) {
        gi.k.m(iterable, "<this>");
        gi.k.m(comparator, "comparator");
        if (!(iterable instanceof Collection)) {
            List listY0 = Y0(iterable);
            k.w0(listY0, comparator);
            return listY0;
        }
        Collection collection = (Collection) iterable;
        if (collection.size() <= 1) {
            return W0(iterable);
        }
        Object[] array = collection.toArray(new Object[0]);
        j.k1(array, comparator);
        return j.a1(array);
    }

    public static final List S0(Iterable iterable, int i6) {
        Object next;
        gi.k.m(iterable, "<this>");
        int i10 = 0;
        if (!(i6 >= 0)) {
            throw new IllegalArgumentException(b3.d("Requested element count ", i6, " is less than zero.").toString());
        }
        if (i6 == 0) {
            return o.f18313e;
        }
        if (iterable instanceof Collection) {
            if (i6 >= ((Collection) iterable).size()) {
                return W0(iterable);
            }
            if (i6 == 1) {
                if (iterable instanceof List) {
                    next = H0((List) iterable);
                } else {
                    Iterator it = iterable.iterator();
                    if (!it.hasNext()) {
                        throw new NoSuchElementException("Collection is empty.");
                    }
                    next = it.next();
                }
                return uh.a.O(next);
            }
        }
        ArrayList arrayList = new ArrayList(i6);
        Iterator it2 = iterable.iterator();
        while (it2.hasNext()) {
            arrayList.add(it2.next());
            i10++;
            if (i10 == i6) {
                break;
            }
        }
        return uh.a.U(arrayList);
    }

    public static final void T0(Iterable iterable, AbstractCollection abstractCollection) {
        gi.k.m(iterable, "<this>");
        Iterator it = iterable.iterator();
        while (it.hasNext()) {
            abstractCollection.add(it.next());
        }
    }

    public static final float[] U0(ArrayList arrayList) {
        float[] fArr = new float[arrayList.size()];
        Iterator it = arrayList.iterator();
        int i6 = 0;
        while (it.hasNext()) {
            fArr[i6] = ((Number) it.next()).floatValue();
            i6++;
        }
        return fArr;
    }

    public static final int[] V0(List list) {
        gi.k.m(list, "<this>");
        int[] iArr = new int[list.size()];
        Iterator it = list.iterator();
        int i6 = 0;
        while (it.hasNext()) {
            iArr[i6] = ((Number) it.next()).intValue();
            i6++;
        }
        return iArr;
    }

    public static final List W0(Iterable iterable) {
        gi.k.m(iterable, "<this>");
        if (!(iterable instanceof Collection)) {
            return uh.a.U(Y0(iterable));
        }
        Collection collection = (Collection) iterable;
        int size = collection.size();
        if (size == 0) {
            return o.f18313e;
        }
        if (size != 1) {
            return X0(collection);
        }
        return uh.a.O(iterable instanceof List ? ((List) iterable).get(0) : iterable.iterator().next());
    }

    public static final ArrayList X0(Collection collection) {
        gi.k.m(collection, "<this>");
        return new ArrayList(collection);
    }

    public static final List Y0(Iterable iterable) {
        gi.k.m(iterable, "<this>");
        if (iterable instanceof Collection) {
            return X0((Collection) iterable);
        }
        ArrayList arrayList = new ArrayList();
        T0(iterable, arrayList);
        return arrayList;
    }

    public static final Set Z0(Collection collection) {
        gi.k.m(collection, "<this>");
        return new LinkedHashSet(collection);
    }

    public static final Set a1(Iterable iterable) {
        gi.k.m(iterable, "<this>");
        boolean z2 = iterable instanceof Collection;
        q qVar = q.f18315e;
        if (!z2) {
            LinkedHashSet linkedHashSet = new LinkedHashSet();
            T0(iterable, linkedHashSet);
            int size = linkedHashSet.size();
            if (size == 0) {
                return qVar;
            }
            if (size != 1) {
                return linkedHashSet;
            }
            Set setSingleton = Collections.singleton(linkedHashSet.iterator().next());
            gi.k.l(setSingleton, "singleton(element)");
            return setSingleton;
        }
        Collection collection = (Collection) iterable;
        int size2 = collection.size();
        if (size2 == 0) {
            return qVar;
        }
        if (size2 != 1) {
            LinkedHashSet linkedHashSet2 = new LinkedHashSet(zn.a.Q(collection.size()));
            T0(iterable, linkedHashSet2);
            return linkedHashSet2;
        }
        Set setSingleton2 = Collections.singleton(iterable instanceof List ? ((List) iterable).get(0) : iterable.iterator().next());
        gi.k.l(setSingleton2, "singleton(element)");
        return setSingleton2;
    }
}
