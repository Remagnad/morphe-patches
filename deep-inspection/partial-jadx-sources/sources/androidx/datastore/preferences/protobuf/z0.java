package androidx.datastore.preferences.protobuf;

import java.nio.charset.Charset;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class z0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final z0 f1901c = new z0();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ConcurrentHashMap f1903b = new ConcurrentHashMap();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final m0 f1902a = new m0();

    public final d1 a(Class cls) {
        u0 u0VarV;
        d1 d1Var;
        v0 v0Var;
        Class cls2;
        Charset charset = b0.f1730a;
        if (cls == null) {
            throw new NullPointerException("messageType");
        }
        ConcurrentHashMap concurrentHashMap = this.f1903b;
        d1 d1Var2 = (d1) concurrentHashMap.get(cls);
        if (d1Var2 != null) {
            return d1Var2;
        }
        m0 m0Var = this.f1902a;
        m0Var.getClass();
        Class cls3 = e1.f1772a;
        if (!z.class.isAssignableFrom(cls) && (cls2 = e1.f1772a) != null && !cls2.isAssignableFrom(cls)) {
            throw new IllegalArgumentException("Message classes must extend GeneratedMessage or GeneratedMessageLite");
        }
        r0 r0VarA = m0Var.f1823a.a(cls);
        b1 b1Var = (b1) r0VarA;
        if ((b1Var.f1735d & 2) == 2) {
            boolean zIsAssignableFrom = z.class.isAssignableFrom(cls);
            b bVar = b1Var.f1732a;
            if (zIsAssignableFrom) {
                v0Var = new v0(e1.f1775d, s.f1846a, bVar);
            } else {
                m1 m1Var = e1.f1773b;
                r rVar = s.f1847b;
                if (rVar == null) {
                    throw new IllegalStateException("Protobuf runtime is not correctly loaded.");
                }
                v0Var = new v0(m1Var, rVar, bVar);
            }
            d1Var = v0Var;
        } else {
            if (z.class.isAssignableFrom(cls)) {
                u0VarV = b1Var.d() == 1 ? u0.v(r0VarA, x0.f1892b, j0.f1802b, e1.f1775d, s.f1846a, q0.f1844b) : u0.v(r0VarA, x0.f1892b, j0.f1802b, e1.f1775d, null, q0.f1844b);
            } else {
                if (b1Var.d() == 1) {
                    w0 w0Var = x0.f1891a;
                    h0 h0Var = j0.f1801a;
                    m1 m1Var2 = e1.f1773b;
                    r rVar2 = s.f1847b;
                    if (rVar2 == null) {
                        throw new IllegalStateException("Protobuf runtime is not correctly loaded.");
                    }
                    u0VarV = u0.v(r0VarA, w0Var, h0Var, m1Var2, rVar2, q0.f1843a);
                } else {
                    u0VarV = u0.v(r0VarA, x0.f1891a, j0.f1801a, e1.f1774c, null, q0.f1843a);
                }
            }
            d1Var = u0VarV;
        }
        d1 d1Var3 = (d1) concurrentHashMap.putIfAbsent(cls, d1Var);
        return d1Var3 != null ? d1Var3 : d1Var;
    }
}
