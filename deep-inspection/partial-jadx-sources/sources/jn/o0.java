package jn;

import com.honeyspace.common.log.SALoggingUtils;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public abstract class o0 implements in.c, in.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f15816a = new ArrayList();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f15817b;

    @Override // in.c
    public final short A() {
        return I(M());
    }

    @Override // in.c
    public final float C() {
        return H(M());
    }

    @Override // in.c
    public final double D() {
        return G(M());
    }

    public abstract boolean E(Object obj);

    public abstract byte F(Object obj);

    public abstract double G(Object obj);

    public abstract float H(Object obj);

    public abstract short I(Object obj);

    public abstract String J(Object obj);

    public String K(hn.g gVar, int i6) {
        gi.k.m(gVar, "desc");
        return gVar.g(i6);
    }

    public final String L(hn.g gVar, int i6) {
        gi.k.m(gVar, "$this$getTag");
        String strK = K(gVar, i6);
        gi.k.m(strK, "nestedName");
        ArrayList arrayList = this.f15816a;
        gi.k.m(arrayList, "<this>");
        return strK;
    }

    public final Object M() {
        ArrayList arrayList = this.f15816a;
        Object objRemove = arrayList.remove(uh.a.F(arrayList));
        this.f15817b = true;
        return objRemove;
    }

    @Override // in.c
    public final boolean b() {
        return E(M());
    }

    @Override // in.c
    public final char c() {
        Object objM = M();
        ln.a aVar = (ln.a) this;
        String str = (String) objM;
        gi.k.m(str, "tag");
        try {
            return dn.o.P0(aVar.R(str).s());
        } catch (IllegalArgumentException unused) {
            ln.a.N(aVar, "char");
            throw null;
        }
    }

    @Override // in.a
    public final char d(hn.g gVar, int i6) {
        gi.k.m(gVar, "descriptor");
        String strL = L(gVar, i6);
        ln.a aVar = (ln.a) this;
        try {
            return dn.o.P0(aVar.R(strL).s());
        } catch (IllegalArgumentException unused) {
            ln.a.N(aVar, "char");
            throw null;
        }
    }

    @Override // in.a
    public final short e(hn.g gVar, int i6) {
        gi.k.m(gVar, "descriptor");
        return I(L(gVar, i6));
    }

    @Override // in.a
    public final String g(hn.b bVar, int i6) {
        gi.k.m(bVar, "descriptor");
        return J(L(bVar, i6));
    }

    @Override // in.a
    public final double h(hn.g gVar, int i6) {
        gi.k.m(gVar, "descriptor");
        return G(L(gVar, i6));
    }

    @Override // in.c
    public final int k() {
        Object objM = M();
        ln.a aVar = (ln.a) this;
        String str = (String) objM;
        gi.k.m(str, "tag");
        try {
            return Integer.parseInt(aVar.R(str).s());
        } catch (IllegalArgumentException unused) {
            ln.a.N(aVar, "int");
            throw null;
        }
    }

    @Override // in.c
    public final int m(hn.g gVar) {
        gi.k.m(gVar, "enumDescriptor");
        String str = (String) M();
        gi.k.m(str, "tag");
        return t5.f.m(((ln.a) this).R(str).s(), gVar);
    }

    @Override // in.a
    public final boolean n(hn.g gVar, int i6) {
        gi.k.m(gVar, "descriptor");
        return E(L(gVar, i6));
    }

    @Override // in.c
    public final /* bridge */ /* synthetic */ void o() {
    }

    @Override // in.a
    public final Object p(hn.g gVar, int i6, gn.a aVar, Object obj) {
        gi.k.m(gVar, "descriptor");
        gi.k.m(aVar, "deserializer");
        String strL = L(gVar, i6);
        p8.t tVar = new p8.t(this, aVar, 16, obj);
        this.f15816a.add(strL);
        Object objMo181invoke = tVar.mo181invoke();
        if (!this.f15817b) {
            M();
        }
        this.f15817b = false;
        return objMo181invoke;
    }

    @Override // in.c
    public final String q() {
        return J(M());
    }

    @Override // in.c
    public final long r() {
        Object objM = M();
        ln.a aVar = (ln.a) this;
        String str = (String) objM;
        gi.k.m(str, "tag");
        try {
            return Long.parseLong(aVar.R(str).s());
        } catch (IllegalArgumentException unused) {
            ln.a.N(aVar, SALoggingUtils.SA_VALUE_LONG);
            throw null;
        }
    }

    @Override // in.a
    public final /* bridge */ /* synthetic */ void t() {
    }

    @Override // in.a
    public final long u(hn.g gVar, int i6) {
        gi.k.m(gVar, "descriptor");
        String strL = L(gVar, i6);
        ln.a aVar = (ln.a) this;
        try {
            return Long.parseLong(aVar.R(strL).s());
        } catch (IllegalArgumentException unused) {
            ln.a.N(aVar, SALoggingUtils.SA_VALUE_LONG);
            throw null;
        }
    }

    @Override // in.a
    public final int v(hn.g gVar, int i6) {
        gi.k.m(gVar, "descriptor");
        String strL = L(gVar, i6);
        ln.a aVar = (ln.a) this;
        try {
            return Integer.parseInt(aVar.R(strL).s());
        } catch (IllegalArgumentException unused) {
            ln.a.N(aVar, "int");
            throw null;
        }
    }

    @Override // in.c
    public final byte x() {
        return F(M());
    }

    @Override // in.a
    public final float y(hn.g gVar, int i6) {
        gi.k.m(gVar, "descriptor");
        return H(L(gVar, i6));
    }

    @Override // in.a
    public final byte z(hn.g gVar, int i6) {
        gi.k.m(gVar, "descriptor");
        return F(L(gVar, i6));
    }
}
