package androidx.collection;

import java.lang.reflect.Array;
import java.util.Collection;
import java.util.Iterator;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public abstract class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public g f1432a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public g f1433b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public i f1434c;

    public static boolean g(Set set, Object obj) {
        if (set == obj) {
            return true;
        }
        if (obj instanceof Set) {
            Set set2 = (Set) obj;
            try {
                return set.size() == set2.size() && set.containsAll(set2);
            } catch (ClassCastException | NullPointerException unused) {
            }
        }
        return false;
    }

    public static boolean h(b bVar, Collection collection) {
        int size = bVar.size();
        Iterator it = bVar.keySet().iterator();
        while (it.hasNext()) {
            if (!collection.contains(it.next())) {
                it.remove();
            }
        }
        return size != bVar.size();
    }

    public abstract void a();

    public abstract Object b(int i6, int i10);

    public abstract b c();

    public abstract int d();

    public abstract int e(Object obj);

    public abstract void f(int i6);

    public final Object[] i(int i6, Object[] objArr) {
        int iD = d();
        if (objArr.length < iD) {
            objArr = (Object[]) Array.newInstance(objArr.getClass().getComponentType(), iD);
        }
        for (int i10 = 0; i10 < iD; i10++) {
            objArr[i10] = b(i10, i6);
        }
        if (objArr.length > iD) {
            objArr[iD] = null;
        }
        return objArr;
    }
}
