package androidx.datastore.preferences.protobuf;

import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class i0 extends j0 {
    @Override // androidx.datastore.preferences.protobuf.j0
    public final void a(Object obj, long j10) {
        ((c) ((a0) u1.n(obj, j10))).f1736e = false;
    }

    @Override // androidx.datastore.preferences.protobuf.j0
    public final void b(long j10, Object obj, Object obj2) {
        a0 a0VarB = (a0) u1.n(obj, j10);
        a0 a0Var = (a0) u1.n(obj2, j10);
        int size = a0VarB.size();
        int size2 = a0Var.size();
        if (size > 0 && size2 > 0) {
            if (!((c) a0VarB).f1736e) {
                a0VarB = a0VarB.b(size2 + size);
            }
            a0VarB.addAll(a0Var);
        }
        if (size > 0) {
            a0Var = a0VarB;
        }
        u1.u(j10, obj, a0Var);
    }

    @Override // androidx.datastore.preferences.protobuf.j0
    public final List c(Object obj, long j10) {
        a0 a0Var = (a0) u1.n(obj, j10);
        if (((c) a0Var).f1736e) {
            return a0Var;
        }
        int size = a0Var.size();
        a0 a0VarB = a0Var.b(size == 0 ? 10 : size * 2);
        u1.u(j10, obj, a0VarB);
        return a0VarB;
    }
}
