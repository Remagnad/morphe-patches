package ln;

import f.w0;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class j extends zl.b implements kn.h {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final mn.a f17349i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f17350j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final c f17351k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final kn.b f17352l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final p f17353m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final f f17354n;

    public j(kn.b bVar, p pVar, f fVar) {
        gi.k.m(bVar, "json");
        gi.k.m(pVar, "mode");
        gi.k.m(fVar, "reader");
        this.f17352l = bVar;
        this.f17353m = pVar;
        this.f17354n = fVar;
        c cVar = bVar.f16571a;
        this.f17349i = cVar.f17330k;
        this.f17350j = -1;
        this.f17351k = cVar;
    }

    @Override // zl.b, in.c
    public final short A() {
        f fVar = this.f17354n;
        String strH = fVar.h();
        try {
            return Short.parseShort(strH);
        } catch (IllegalArgumentException unused) {
            fVar.c(fVar.f17331a, "Failed to parse type 'short' for input '" + strH + '\'');
            throw null;
        }
    }

    @Override // zl.b, in.c
    public final Object B(gn.a aVar) {
        gi.k.m(aVar, "deserializer");
        return t5.f.j(this, aVar);
    }

    @Override // zl.b, in.c
    public final float C() {
        f fVar = this.f17354n;
        String strH = fVar.h();
        try {
            float f10 = Float.parseFloat(strH);
            if (!this.f17352l.f16571a.f17329j) {
                if (!((Float.isInfinite(f10) || Float.isNaN(f10)) ? false : true)) {
                    t5.f.F(fVar, Float.valueOf(f10));
                    throw null;
                }
            }
            return f10;
        } catch (IllegalArgumentException unused) {
            fVar.c(fVar.f17331a, "Failed to parse type 'float' for input '" + strH + '\'');
            throw null;
        }
    }

    @Override // zl.b, in.c
    public final double D() {
        f fVar = this.f17354n;
        String strH = fVar.h();
        try {
            double d3 = Double.parseDouble(strH);
            if (!this.f17352l.f16571a.f17329j) {
                if (!((Double.isInfinite(d3) || Double.isNaN(d3)) ? false : true)) {
                    t5.f.F(fVar, Double.valueOf(d3));
                    throw null;
                }
            }
            return d3;
        } catch (IllegalArgumentException unused) {
            fVar.c(fVar.f17331a, "Failed to parse type 'double' for input '" + strH + '\'');
            throw null;
        }
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:50:0x009d  */
    @Override // in.a
    public final int a(hn.g gVar) {
        boolean z2;
        boolean z3;
        boolean z9;
        gi.k.m(gVar, "descriptor");
        f fVar = this.f17354n;
        byte b3 = fVar.f17332b;
        if (b3 == 4) {
            boolean z10 = this.f17350j != -1;
            int i6 = fVar.f17331a;
            if (!z10) {
                fVar.c(i6, "Unexpected leading comma");
                throw null;
            }
            fVar.g();
        }
        int iOrdinal = this.f17353m.ordinal();
        if (iOrdinal != 1) {
            byte b10 = 5;
            if (iOrdinal != 2) {
                if (iOrdinal == 3) {
                    int i10 = this.f17350j + 1;
                    this.f17350j = i10;
                    if (i10 == 0) {
                        return 0;
                    }
                    if (i10 == 1) {
                        return 1;
                    }
                } else {
                    if (b3 == 4 && !fVar.f()) {
                        fVar.c(fVar.f17331a, "Unexpected trailing comma");
                        throw null;
                    }
                    while (fVar.f()) {
                        this.f17350j++;
                        String strQ = q();
                        if (fVar.f17332b != b10) {
                            fVar.c(fVar.f17333c, "Expected ':'");
                            throw null;
                        }
                        fVar.g();
                        int iD = gVar.d(strQ);
                        c cVar = this.f17351k;
                        if (iD != -3) {
                            if (cVar.f17326g) {
                                hn.g gVarH = gVar.h(iD);
                                if (fVar.f17332b != 10 || gVarH.c()) {
                                    if (gi.k.d(gVarH.e(), hn.j.f13979a)) {
                                        byte b11 = fVar.f17332b;
                                        String strI = (b11 == 1 || (cVar.f17322c && b11 == 0)) ? fVar.i(false) : null;
                                        if (strI != null && gVarH.d(strI) == -3) {
                                            z9 = true;
                                        }
                                    }
                                    z9 = false;
                                } else {
                                    z9 = true;
                                }
                                if (z9) {
                                    z3 = false;
                                }
                            }
                            return iD;
                        }
                        z3 = true;
                        if (z3 && !cVar.f17321b) {
                            fVar.c(fVar.f17331a, android.support.v4.media.e.r("Encountered an unknown key '", strQ, "'.\nUse 'ignoreUnknownKeys = true' in 'Json {}' builder to ignore unknown keys."));
                            throw null;
                        }
                        byte b12 = fVar.f17332b;
                        if (b12 == 6 || b12 == 8) {
                            ArrayList arrayList = new ArrayList();
                            do {
                                byte b13 = fVar.f17332b;
                                String str = fVar.f17337g;
                                switch (b13) {
                                    case 6:
                                    case 8:
                                        arrayList.add(Byte.valueOf(b13));
                                        fVar.g();
                                        break;
                                    case 7:
                                        if (((Number) nm.m.N0(arrayList)).byteValue() != 6) {
                                            throw t5.f.f("found } instead of ]", fVar.f17331a, str);
                                        }
                                        arrayList.remove(arrayList.size() - 1);
                                        fVar.g();
                                        break;
                                        break;
                                    case 9:
                                        if (((Number) nm.m.N0(arrayList)).byteValue() != 8) {
                                            throw t5.f.f("found ] instead of }", fVar.f17331a, str);
                                        }
                                        arrayList.remove(arrayList.size() - 1);
                                        fVar.g();
                                        break;
                                        break;
                                    default:
                                        fVar.g();
                                        break;
                                }
                            } while (!arrayList.isEmpty());
                        } else {
                            fVar.g();
                        }
                        if (fVar.f17332b == 4) {
                            fVar.g();
                            boolean zF = fVar.f();
                            int i11 = fVar.f17331a;
                            if (!zF) {
                                fVar.c(i11, "Unexpected trailing comma");
                                throw null;
                            }
                        }
                        b10 = 5;
                    }
                }
            } else {
                if (b3 != 4 && this.f17350j % 2 == 1 && fVar.f17332b != 7) {
                    fVar.c(fVar.f17333c, "Expected end of the object or comma");
                    throw null;
                }
                if (this.f17350j % 2 == 0) {
                    if (fVar.f17332b != 5) {
                        fVar.c(fVar.f17333c, "Expected ':' after the key");
                        throw null;
                    }
                    fVar.g();
                }
                if (fVar.f()) {
                    int i12 = this.f17350j + 1;
                    this.f17350j = i12;
                    return i12;
                }
                z2 = b3 != 4;
                int i13 = fVar.f17331a;
                if (!z2) {
                    fVar.c(i13, "Unexpected trailing comma");
                    throw null;
                }
            }
        } else {
            if (b3 != 4 && this.f17350j != -1 && fVar.f17332b != 9) {
                fVar.c(fVar.f17333c, "Expected end of the array or comma");
                throw null;
            }
            if (fVar.f()) {
                int i14 = this.f17350j + 1;
                this.f17350j = i14;
                return i14;
            }
            z2 = b3 != 4;
            int i15 = fVar.f17331a;
            if (!z2) {
                fVar.c(i15, "Unexpected trailing comma");
                throw null;
            }
        }
        return -1;
    }

    @Override // zl.b, in.c
    public final boolean b() {
        String strI;
        boolean z2 = this.f17351k.f17322c;
        f fVar = this.f17354n;
        if (z2) {
            strI = fVar.h();
        } else {
            if (fVar.f17332b != 0) {
                fVar.c(fVar.f17333c, "Expected start of the unquoted boolean literal.\nUse 'isLenient = true' in 'Json {}` builder to accept non-compliant JSON.");
                throw null;
            }
            strI = fVar.i(true);
        }
        Boolean boolB = o.b(strI);
        if (boolB != null) {
            return boolB.booleanValue();
        }
        f.d(fVar, "Failed to parse type 'boolean' for input '" + strI + '\'');
        throw null;
    }

    @Override // zl.b, in.c
    public final char c() {
        f fVar = this.f17354n;
        String strH = fVar.h();
        try {
            return dn.o.P0(strH);
        } catch (IllegalArgumentException unused) {
            fVar.c(fVar.f17331a, "Failed to parse type 'char' for input '" + strH + '\'');
            throw null;
        }
    }

    @Override // in.a
    public final void f(hn.g gVar) {
        gi.k.m(gVar, "descriptor");
        p pVar = this.f17353m;
        if (pVar.f17377j != 0) {
            f fVar = this.f17354n;
            if (fVar.f17332b == pVar.f17375h) {
                fVar.g();
                return;
            }
            fVar.c(fVar.f17333c, "Expected '" + pVar.f17377j + '\'');
            throw null;
        }
    }

    @Override // in.c
    public final in.a i(hn.g gVar) {
        gi.k.m(gVar, "descriptor");
        kn.b bVar = this.f17352l;
        p pVarE = t5.f.E(bVar, gVar);
        char c3 = pVarE.f17376i;
        f fVar = this.f17354n;
        if (c3 != 0) {
            if (fVar.f17332b != pVarE.f17374e) {
                fVar.c(fVar.f17333c, "Expected '" + pVarE.f17376i + ", kind: " + gVar.e() + '\'');
                throw null;
            }
            fVar.g();
        }
        int iOrdinal = pVarE.ordinal();
        if (iOrdinal == 1 || iOrdinal == 2 || iOrdinal == 3) {
            return new j(bVar, pVarE, fVar);
        }
        return this.f17353m == pVarE ? this : new j(bVar, pVarE, fVar);
    }

    @Override // kn.h
    public final kn.j j() {
        return new w0(this.f17352l.f16571a, this.f17354n).a();
    }

    @Override // zl.b, in.c
    public final int k() {
        f fVar = this.f17354n;
        String strH = fVar.h();
        try {
            return Integer.parseInt(strH);
        } catch (IllegalArgumentException unused) {
            fVar.c(fVar.f17331a, "Failed to parse type 'int' for input '" + strH + '\'');
            throw null;
        }
    }

    @Override // in.a
    public final mn.a l() {
        return this.f17349i;
    }

    @Override // in.c
    public final int m(hn.g gVar) {
        gi.k.m(gVar, "enumDescriptor");
        return t5.f.m(q(), gVar);
    }

    @Override // in.c
    public final void o() {
        f fVar = this.f17354n;
        if (fVar.f17332b == 10) {
            fVar.g();
        } else {
            fVar.c(fVar.f17333c, "Expected 'null' literal");
            throw null;
        }
    }

    @Override // zl.b, in.c
    public final String q() {
        boolean z2 = this.f17351k.f17322c;
        f fVar = this.f17354n;
        return z2 ? fVar.h() : fVar.j();
    }

    @Override // zl.b, in.c
    public final long r() {
        f fVar = this.f17354n;
        String strH = fVar.h();
        try {
            return Long.parseLong(strH);
        } catch (IllegalArgumentException unused) {
            fVar.c(fVar.f17331a, "Failed to parse type 'long' for input '" + strH + '\'');
            throw null;
        }
    }

    @Override // in.c
    public final boolean s() {
        return this.f17354n.f17332b != 10;
    }

    @Override // in.a
    public final void t() {
    }

    @Override // kn.h
    public final kn.b w() {
        return this.f17352l;
    }

    @Override // zl.b, in.c
    public final byte x() {
        f fVar = this.f17354n;
        String strH = fVar.h();
        try {
            return Byte.parseByte(strH);
        } catch (IllegalArgumentException unused) {
            fVar.c(fVar.f17331a, "Failed to parse type 'byte' for input '" + strH + '\'');
            throw null;
        }
    }
}
