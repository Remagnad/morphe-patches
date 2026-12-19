package jn;

import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class r implements gn.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f15825a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final hn.h f15826b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Object f15827c;

    public r() {
        mm.n nVar = mm.n.f17980a;
        this.f15825a = 1;
        this.f15827c = nVar;
        this.f15826b = zn.a.f("kotlin.Unit", hn.l.f13983d, new hn.g[0], dn.i.f9117i);
    }

    @Override // gn.a
    public final Object deserialize(in.c cVar) {
        hn.h hVar = this.f15826b;
        int i6 = this.f15825a;
        Object obj = this.f15827c;
        switch (i6) {
            case 0:
                gi.k.m(cVar, "decoder");
                int iM = cVar.m(hVar);
                Enum[] enumArr = (Enum[]) obj;
                int length = enumArr.length;
                if (iM >= 0 && length > iM) {
                    return enumArr[iM];
                }
                throw new gn.g(iM + " is not among valid " + hVar.f13975h + " enum values, values size is " + enumArr.length);
            default:
                gi.k.m(cVar, "decoder");
                cVar.i(hVar).f(hVar);
                return obj;
        }
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return this.f15826b;
    }

    @Override // gn.b
    public final void serialize(in.d dVar, Object obj) {
        hn.h hVar = this.f15826b;
        switch (this.f15825a) {
            case 0:
                Enum r10 = (Enum) obj;
                gi.k.m(dVar, "encoder");
                gi.k.m(r10, "value");
                Enum[] enumArr = (Enum[]) this.f15827c;
                int iI1 = nm.j.i1(r10, enumArr);
                if (iI1 != -1) {
                    gi.k.m(hVar, "enumDescriptor");
                    ((ln.m) dVar).n(hVar.f13969b[iI1]);
                    return;
                }
                StringBuilder sb2 = new StringBuilder();
                sb2.append(r10);
                sb2.append(" is not a valid enum ");
                sb2.append(hVar.f13975h);
                sb2.append(", must be one of ");
                String string = Arrays.toString(enumArr);
                gi.k.l(string, "java.util.Arrays.toString(this)");
                sb2.append(string);
                throw new gn.g(sb2.toString());
            default:
                gi.k.m(dVar, "encoder");
                gi.k.m(obj, "value");
                ((ln.m) dVar).a(hVar).o(hVar);
                return;
        }
    }

    public final String toString() {
        switch (this.f15825a) {
            case 0:
                return i4.e.k(new StringBuilder("kotlinx.serialization.internal.EnumSerializer<"), this.f15826b.f13975h, '>');
            default:
                return super.toString();
        }
    }

    public r(String str, Enum[] enumArr) {
        this.f15825a = 0;
        this.f15827c = enumArr;
        this.f15826b = zn.a.f(str, hn.j.f13979a, new hn.g[0], new of.h1(3, this, str));
    }
}
