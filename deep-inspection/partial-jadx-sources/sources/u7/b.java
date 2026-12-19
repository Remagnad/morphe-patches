package u7;

import java.util.HashMap;
import v7.f;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final b f23688d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final b f23689e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final b f23690f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final b f23691g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final b f23692h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final b f23693i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final b f23694j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final b f23695k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final HashMap f23696l;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f23697a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final w7.c f23698b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final f f23699c;

    static {
        b bVar = new b(w7.c.f24782m);
        f23688d = bVar;
        b bVar2 = new b(w7.c.f24783n);
        f23689e = bVar2;
        b bVar3 = new b(w7.c.f24784o);
        f23690f = bVar3;
        b bVar4 = new b(w7.c.f24785p);
        f23691g = bVar4;
        b bVar5 = new b(w7.c.f24786q);
        f23692h = bVar5;
        b bVar6 = new b(w7.c.f24787r);
        f23693i = bVar6;
        b bVar7 = new b(w7.c.f24788s);
        f23694j = bVar7;
        b bVar8 = new b(w7.c.f24789t);
        f23695k = bVar8;
        b bVar9 = new b(w7.c.f24790u);
        new b(w7.c.f24792x);
        new b(w7.c.f24793y);
        HashMap map = new HashMap();
        f23696l = map;
        map.put(Boolean.TYPE, bVar);
        map.put(Byte.TYPE, bVar2);
        map.put(Character.TYPE, bVar3);
        map.put(Double.TYPE, bVar4);
        map.put(Float.TYPE, bVar5);
        map.put(Integer.TYPE, bVar6);
        map.put(Long.TYPE, bVar7);
        map.put(Short.TYPE, bVar8);
        map.put(Void.TYPE, bVar9);
    }

    public b(String str, w7.c cVar) {
        if (str == null || cVar == null) {
            throw null;
        }
        this.f23697a = str;
        this.f23698b = cVar;
        this.f23699c = f.d(cVar);
    }

    public static b a(Class cls) {
        if (cls.isPrimitive()) {
            return (b) f23696l.get(cls);
        }
        String strReplace = cls.getName().replace('.', '/');
        if (!cls.isArray()) {
            strReplace = "L" + strReplace + ';';
        }
        try {
            return new b(strReplace, strReplace.equals("V") ? w7.c.f24790u : w7.c.c(strReplace));
        } catch (NullPointerException unused) {
            throw new NullPointerException("descriptor == null");
        }
    }

    public final a b(b bVar, String str, b... bVarArr) {
        return new a(this, bVar, str, new c(bVarArr));
    }

    public final boolean equals(Object obj) {
        return (obj instanceof b) && ((b) obj).f23697a.equals(this.f23697a);
    }

    public final int hashCode() {
        return this.f23697a.hashCode();
    }

    public final String toString() {
        return this.f23697a;
    }

    public b(w7.c cVar) {
        this(cVar.f24795e, cVar);
    }
}
