package ln;

import java.util.Set;
import jn.y;

/* JADX INFO: loaded from: classes2.dex */
public final class m implements in.d, in.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final mn.a f17359a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c f17360b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f17361c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f17362d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final k f17363e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final kn.b f17364f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final p f17365g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final m[] f17366h;

    public m(k kVar, kn.b bVar, p pVar, m[] mVarArr) {
        gi.k.m(kVar, "composer");
        gi.k.m(bVar, "json");
        gi.k.m(pVar, "mode");
        this.f17363e = kVar;
        this.f17364f = bVar;
        this.f17365g = pVar;
        this.f17366h = mVarArr;
        c cVar = bVar.f16571a;
        this.f17359a = cVar.f17330k;
        this.f17360b = cVar;
        int iOrdinal = pVar.ordinal();
        if (mVarArr != null) {
            m mVar = mVarArr[iOrdinal];
            if (mVar == null && mVar == this) {
                return;
            }
            mVarArr[iOrdinal] = this;
        }
    }

    public final m a(hn.g gVar) {
        m mVar;
        gi.k.m(gVar, "descriptor");
        kn.b bVar = this.f17364f;
        p pVarE = t5.f.E(bVar, gVar);
        char c3 = pVarE.f17376i;
        k kVar = this.f17363e;
        if (c3 != 0) {
            kVar.d(c3);
            kVar.f17356b = true;
            kVar.f17355a++;
        }
        if (this.f17362d) {
            this.f17362d = false;
            kVar.a();
            n(this.f17360b.f17328i);
            kVar.d(':');
            kVar.h();
            n(gVar.a());
        }
        if (this.f17365g == pVarE) {
            return this;
        }
        m[] mVarArr = this.f17366h;
        return (mVarArr == null || (mVar = mVarArr[pVarE.ordinal()]) == null) ? new m(kVar, bVar, pVarE, mVarArr) : mVar;
    }

    public final void b(boolean z2) {
        if (this.f17361c) {
            n(String.valueOf(z2));
        } else {
            this.f17363e.f17357c.append(z2);
        }
    }

    public final void c(byte b3) {
        if (this.f17361c) {
            n(String.valueOf((int) b3));
        } else {
            this.f17363e.c(b3);
        }
    }

    public final void d(double d3) {
        boolean z2 = this.f17361c;
        k kVar = this.f17363e;
        if (z2) {
            n(String.valueOf(d3));
        } else {
            kVar.f17357c.append(d3);
        }
        if (this.f17360b.f17329j) {
            return;
        }
        if ((Double.isInfinite(d3) || Double.isNaN(d3)) ? false : true) {
            return;
        }
        Double dValueOf = Double.valueOf(d3);
        String string = kVar.f17357c.toString();
        gi.k.l(string, "composer.sb.toString()");
        throw t5.f.c(dValueOf, string);
    }

    public final void e(hn.g gVar, int i6) {
        gi.k.m(gVar, "descriptor");
        int iOrdinal = this.f17365g.ordinal();
        boolean z2 = true;
        k kVar = this.f17363e;
        if (iOrdinal == 1) {
            if (!kVar.f17356b) {
                kVar.d(',');
            }
            kVar.a();
            return;
        }
        if (iOrdinal == 2) {
            if (kVar.f17356b) {
                this.f17361c = true;
                kVar.a();
                return;
            }
            if (i6 % 2 == 0) {
                kVar.d(',');
                kVar.a();
            } else {
                kVar.d(':');
                kVar.h();
                z2 = false;
            }
            this.f17361c = z2;
            return;
        }
        if (iOrdinal != 3) {
            if (!kVar.f17356b) {
                kVar.d(',');
            }
            kVar.a();
            n(gVar.g(i6));
            kVar.d(':');
            kVar.h();
            return;
        }
        if (i6 == 0) {
            this.f17361c = true;
        }
        if (i6 == 1) {
            kVar.d(',');
            kVar.h();
            this.f17361c = false;
        }
    }

    public final void f(float f10) {
        boolean z2 = this.f17361c;
        k kVar = this.f17363e;
        if (z2) {
            n(String.valueOf(f10));
        } else {
            kVar.f17357c.append(f10);
        }
        if (this.f17360b.f17329j) {
            return;
        }
        if ((Float.isInfinite(f10) || Float.isNaN(f10)) ? false : true) {
            return;
        }
        Float fValueOf = Float.valueOf(f10);
        String string = kVar.f17357c.toString();
        gi.k.l(string, "composer.sb.toString()");
        throw t5.f.c(fValueOf, string);
    }

    public final void g(hn.g gVar, int i6, float f10) {
        gi.k.m(gVar, "descriptor");
        e(gVar, i6);
        f(f10);
    }

    public final m h(y yVar) {
        gi.k.m(yVar, "inlineDescriptor");
        Set set = n.f17367a;
        if (!(yVar.f15854l && n.f17367a.contains(yVar))) {
            return this;
        }
        k kVar = this.f17363e;
        return new m(new l(kVar.f17357c, kVar.f17358d), this.f17364f, this.f17365g, null);
    }

    public final void i(int i6) {
        if (this.f17361c) {
            n(String.valueOf(i6));
        } else {
            this.f17363e.e(i6);
        }
    }

    public final void j(long j10) {
        if (this.f17361c) {
            n(String.valueOf(j10));
        } else {
            this.f17363e.f(j10);
        }
    }

    public final void k(hn.g gVar, int i6, gn.b bVar, Object obj) {
        gi.k.m(gVar, "descriptor");
        gi.k.m(bVar, "serializer");
        e(gVar, i6);
        l(bVar, obj);
    }

    public final void l(gn.b bVar, Object obj) {
        gi.k.m(bVar, "serializer");
        if (bVar instanceof jn.b) {
            kn.b bVar2 = this.f17364f;
            if (!bVar2.f16571a.f17327h) {
                if (obj == null) {
                    throw new NullPointerException("null cannot be cast to non-null type kotlin.Any");
                }
                gn.b bVarY = gi.k.y((jn.b) bVar, this, obj);
                String str = bVar2.f16571a.f17328i;
                hn.k kVarE = bVarY.getDescriptor().e();
                gi.k.m(kVarE, "kind");
                if (kVarE instanceof hn.j) {
                    throw new IllegalStateException("Enums cannot be serialized polymorphically with 'type' parameter. You can use 'JsonBuilder.useArrayPolymorphism' instead".toString());
                }
                if (kVarE instanceof hn.f) {
                    throw new IllegalStateException("Primitives cannot be serialized polymorphically with 'type' parameter. You can use 'JsonBuilder.useArrayPolymorphism' instead".toString());
                }
                if (kVarE instanceof hn.d) {
                    throw new IllegalStateException("Actual serializer for polymorphic cannot be polymorphic itself".toString());
                }
                this.f17362d = true;
                bVarY.serialize(this, obj);
                return;
            }
        }
        bVar.serialize(this, obj);
    }

    public final void m(short s10) {
        if (this.f17361c) {
            n(String.valueOf((int) s10));
        } else {
            this.f17363e.g(s10);
        }
    }

    public final void n(String str) {
        gi.k.m(str, "value");
        k kVar = this.f17363e;
        kVar.getClass();
        o.a(kVar.f17357c, str);
    }

    public final void o(hn.g gVar) {
        gi.k.m(gVar, "descriptor");
        p pVar = this.f17365g;
        if (pVar.f17377j != 0) {
            k kVar = this.f17363e;
            kVar.f17355a--;
            kVar.a();
            kVar.d(pVar.f17377j);
        }
    }
}
