package androidx.datastore.preferences.protobuf;

import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class p0 {
    public static int a(int i6, Object obj, Object obj2) {
        o0 o0Var = (o0) obj;
        n0 n0Var = (n0) obj2;
        int iB = 0;
        if (!o0Var.isEmpty()) {
            for (Map.Entry entry : o0Var.entrySet()) {
                Object key = entry.getKey();
                Object value = entry.getValue();
                n0Var.getClass();
                int iZ = o.z(i6);
                int iA = n0.a(n0Var.f1828a, key, value);
                iB += o.B(iA) + iA + iZ;
            }
        }
        return iB;
    }

    public static o0 b(Object obj, Object obj2) {
        o0 o0VarB = (o0) obj;
        o0 o0Var = (o0) obj2;
        if (!o0Var.isEmpty()) {
            if (!o0VarB.f1836e) {
                o0VarB = o0VarB.b();
            }
            o0VarB.a();
            if (!o0Var.isEmpty()) {
                o0VarB.putAll(o0Var);
            }
        }
        return o0VarB;
    }
}
