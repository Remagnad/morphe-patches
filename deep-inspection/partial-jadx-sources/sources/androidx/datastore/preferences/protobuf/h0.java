package androidx.datastore.preferences.protobuf;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class h0 extends j0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Class f1788c = Collections.unmodifiableList(Collections.emptyList()).getClass();

    public static List d(int i6, long j10, Object obj) {
        List list;
        List list2 = (List) u1.n(obj, j10);
        if (list2.isEmpty()) {
            List f0Var = list2 instanceof g0 ? new f0(i6) : new ArrayList(i6);
            u1.u(j10, obj, f0Var);
            return f0Var;
        }
        if (f1788c.isAssignableFrom(list2.getClass())) {
            ArrayList arrayList = new ArrayList(list2.size() + i6);
            arrayList.addAll(list2);
            u1.u(j10, obj, arrayList);
            list = arrayList;
        } else {
            if (!(list2 instanceof p1)) {
                return list2;
            }
            f0 f0Var2 = new f0(list2.size() + i6);
            f0Var2.addAll((p1) list2);
            u1.u(j10, obj, f0Var2);
            list = f0Var2;
        }
        return list;
    }

    @Override // androidx.datastore.preferences.protobuf.j0
    public final void a(Object obj, long j10) {
        Object objUnmodifiableList;
        List list = (List) u1.n(obj, j10);
        if (list instanceof g0) {
            objUnmodifiableList = ((g0) list).p();
        } else {
            if (f1788c.isAssignableFrom(list.getClass())) {
                return;
            } else {
                objUnmodifiableList = Collections.unmodifiableList(list);
            }
        }
        u1.u(j10, obj, objUnmodifiableList);
    }

    @Override // androidx.datastore.preferences.protobuf.j0
    public final void b(long j10, Object obj, Object obj2) {
        List list = (List) u1.n(obj2, j10);
        List listD = d(list.size(), j10, obj);
        int size = listD.size();
        int size2 = list.size();
        if (size > 0 && size2 > 0) {
            listD.addAll(list);
        }
        if (size > 0) {
            list = listD;
        }
        u1.u(j10, obj, list);
    }

    @Override // androidx.datastore.preferences.protobuf.j0
    public final List c(Object obj, long j10) {
        return d(10, j10, obj);
    }
}
