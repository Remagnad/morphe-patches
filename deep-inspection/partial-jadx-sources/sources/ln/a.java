package ln;

import java.util.ArrayList;
import jn.o0;
import kn.r;
import kn.v;
import kotlin.jvm.internal.a0;

/* JADX INFO: loaded from: classes2.dex */
public abstract class a extends o0 implements kn.h {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final c f17316c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final kn.b f17317d;

    public a(kn.b bVar) {
        this.f17317d = bVar;
        this.f17316c = bVar.f16571a;
    }

    public static final void N(a aVar, String str) {
        aVar.getClass();
        throw t5.f.f("Failed to parse '" + str + '\'', -1, aVar.P().toString());
    }

    @Override // in.c
    public final Object B(gn.a aVar) {
        gi.k.m(aVar, "deserializer");
        return t5.f.j(this, aVar);
    }

    @Override // jn.o0
    public final boolean E(Object obj) {
        String str = (String) obj;
        gi.k.m(str, "tag");
        v vVarR = R(str);
        if (!this.f17317d.f16571a.f17322c && ((kn.m) vVarR).f16592h) {
            throw t5.f.f(android.support.v4.media.e.r("Boolean literal for key '", str, "' should be unquoted.\nUse 'isLenient = true' in 'Json {}` builder to accept non-compliant JSON."), -1, P().toString());
        }
        try {
            Boolean boolB = o.b(vVarR.s());
            if (boolB != null) {
                return boolB.booleanValue();
            }
            throw new IllegalArgumentException();
        } catch (IllegalArgumentException unused) {
            N(this, "boolean");
            throw null;
        }
    }

    @Override // jn.o0
    public final byte F(Object obj) {
        String str = (String) obj;
        gi.k.m(str, "tag");
        try {
            int i6 = Integer.parseInt(R(str).s());
            Byte bValueOf = (-128 <= i6 && 127 >= i6) ? Byte.valueOf((byte) i6) : null;
            if (bValueOf != null) {
                return bValueOf.byteValue();
            }
            N(this, "byte");
            throw null;
        } catch (IllegalArgumentException unused) {
            N(this, "byte");
            throw null;
        }
    }

    @Override // jn.o0
    public final double G(Object obj) {
        String str = (String) obj;
        gi.k.m(str, "tag");
        try {
            double d3 = Double.parseDouble(R(str).s());
            if (!this.f17317d.f16571a.f17329j) {
                if (!((Double.isInfinite(d3) || Double.isNaN(d3)) ? false : true)) {
                    throw t5.f.b(Double.valueOf(d3), str, P().toString());
                }
            }
            return d3;
        } catch (IllegalArgumentException unused) {
            N(this, "double");
            throw null;
        }
    }

    @Override // jn.o0
    public final float H(Object obj) {
        String str = (String) obj;
        gi.k.m(str, "tag");
        try {
            float f10 = Float.parseFloat(R(str).s());
            if (!this.f17317d.f16571a.f17329j) {
                if (!((Float.isInfinite(f10) || Float.isNaN(f10)) ? false : true)) {
                    throw t5.f.b(Float.valueOf(f10), str, P().toString());
                }
            }
            return f10;
        } catch (IllegalArgumentException unused) {
            N(this, "float");
            throw null;
        }
    }

    @Override // jn.o0
    public final short I(Object obj) {
        String str = (String) obj;
        gi.k.m(str, "tag");
        try {
            int i6 = Integer.parseInt(R(str).s());
            Short shValueOf = (-32768 <= i6 && 32767 >= i6) ? Short.valueOf((short) i6) : null;
            if (shValueOf != null) {
                return shValueOf.shortValue();
            }
            N(this, "short");
            throw null;
        } catch (IllegalArgumentException unused) {
            N(this, "short");
            throw null;
        }
    }

    @Override // jn.o0
    public final String J(Object obj) {
        String str = (String) obj;
        gi.k.m(str, "tag");
        v vVarR = R(str);
        if (this.f17317d.f16571a.f17322c || ((kn.m) vVarR).f16592h) {
            return vVarR.s();
        }
        throw t5.f.f(android.support.v4.media.e.r("String literal for key '", str, "' should be quoted.\nUse 'isLenient = true' in 'Json {}` builder to accept non-compliant JSON."), -1, P().toString());
    }

    public abstract kn.j O(String str);

    public final kn.j P() {
        kn.j jVarO;
        ArrayList arrayList = this.f15816a;
        gi.k.m(arrayList, "<this>");
        String str = (String) (arrayList.isEmpty() ? null : arrayList.get(arrayList.size() - 1));
        return (str == null || (jVarO = O(str)) == null) ? Q() : jVarO;
    }

    public abstract kn.j Q();

    public final v R(String str) {
        gi.k.m(str, "tag");
        kn.j jVarO = O(str);
        v vVar = (v) (!(jVarO instanceof v) ? null : jVarO);
        if (vVar != null) {
            return vVar;
        }
        throw t5.f.f("Expected JsonPrimitive at " + str + ", found " + jVarO, -1, P().toString());
    }

    @Override // in.a
    public void f(hn.g gVar) {
        gi.k.m(gVar, "descriptor");
    }

    @Override // in.c
    public in.a i(hn.g gVar) {
        in.a hVar;
        gi.k.m(gVar, "descriptor");
        kn.j jVarP = P();
        hn.k kVarE = gVar.e();
        boolean zD = gi.k.d(kVarE, hn.l.f13981b);
        kn.b bVar = this.f17317d;
        if (zD || (kVarE instanceof hn.d)) {
            if (!(jVarP instanceof kn.d)) {
                throw t5.f.e(-1, "Expected " + a0.a(kn.d.class) + " as the serialized body of " + gVar.a() + ", but had " + a0.a(jVarP.getClass()));
            }
            hVar = new h(bVar, (kn.d) jVarP);
        } else if (gi.k.d(kVarE, hn.l.f13982c)) {
            hn.g gVarH = gVar.h(0);
            hn.k kVarE2 = gVarH.e();
            if ((kVarE2 instanceof hn.f) || gi.k.d(kVarE2, hn.j.f13979a)) {
                if (!(jVarP instanceof r)) {
                    throw t5.f.e(-1, "Expected " + a0.a(r.class) + " as the serialized body of " + gVar.a() + ", but had " + a0.a(jVarP.getClass()));
                }
                hVar = new i(bVar, (r) jVarP);
            } else {
                if (!bVar.f16571a.f17323d) {
                    throw t5.f.d(gVarH);
                }
                if (!(jVarP instanceof kn.d)) {
                    throw t5.f.e(-1, "Expected " + a0.a(kn.d.class) + " as the serialized body of " + gVar.a() + ", but had " + a0.a(jVarP.getClass()));
                }
                hVar = new h(bVar, (kn.d) jVarP);
            }
        } else {
            if (!(jVarP instanceof r)) {
                throw t5.f.e(-1, "Expected " + a0.a(r.class) + " as the serialized body of " + gVar.a() + ", but had " + a0.a(jVarP.getClass()));
            }
            hVar = new g(bVar, (r) jVarP, null, null);
        }
        return hVar;
    }

    @Override // kn.h
    public final kn.j j() {
        return P();
    }

    @Override // in.a
    public final mn.a l() {
        return this.f17317d.f16571a.f17330k;
    }

    @Override // in.c
    public final boolean s() {
        return !(P() instanceof kn.o);
    }

    @Override // kn.h
    public final kn.b w() {
        return this.f17317d;
    }
}
