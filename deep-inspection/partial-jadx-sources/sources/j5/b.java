package j5;

import androidx.appcompat.widget.b3;
import com.samsung.android.sdk.cover.ScoverState;
import java.io.ByteArrayInputStream;
import java.io.CharConversionException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.OutputStreamWriter;
import java.io.Reader;
import java.io.StringReader;
import java.io.Writer;
import java.lang.ref.ReferenceQueue;
import java.lang.ref.SoftReference;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class b extends o {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final int f14790n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final int f14791o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final int f14792p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final m5.i f14793q;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final transient o5.e f14794e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final transient o5.b f14795h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f14796i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int f14797j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f14798k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final m5.i f14799l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final char f14800m;

    static {
        int i6 = 0;
        for (int i10 : b3.i(4)) {
            if (i10 == 0) {
                throw null;
            }
            if (i10 == 0) {
                throw null;
            }
            i6 |= 1 << (i10 - 1);
        }
        f14790n = i6;
        int i11 = 0;
        for (h hVar : h.values()) {
            if (hVar.f14833e) {
                i11 |= hVar.f14834h;
            }
        }
        f14791o = i11;
        int i12 = 0;
        for (d dVar : d.values()) {
            if (dVar.f14811e) {
                i12 |= dVar.f14812h;
            }
        }
        f14792p = i12;
        f14793q = p5.e.f19706m;
    }

    public b() {
        long jCurrentTimeMillis = System.currentTimeMillis();
        this.f14794e = new o5.e((((int) jCurrentTimeMillis) + ((int) (jCurrentTimeMillis >>> 32))) | 1);
        long jCurrentTimeMillis2 = System.currentTimeMillis();
        this.f14795h = new o5.b((((int) jCurrentTimeMillis2) + ((int) (jCurrentTimeMillis2 >>> 32))) | 1);
        this.f14796i = f14790n;
        this.f14797j = f14791o;
        this.f14798k = f14792p;
        this.f14799l = f14793q;
        this.f14800m = '\"';
    }

    public m5.c a(Object obj, boolean z2) {
        return new m5.c(l(), obj, z2);
    }

    public e b(Writer writer, m5.c cVar) {
        n5.g gVar = new n5.g(cVar, this.f14798k, writer, this.f14800m);
        m5.i iVar = f14793q;
        m5.i iVar2 = this.f14799l;
        if (iVar2 != iVar) {
            gVar.f18060n = iVar2;
        }
        return gVar;
    }

    /* JADX WARN: Code duplicated, block: B:101:0x0133  */
    /* JADX WARN: Code duplicated, block: B:103:0x013e  */
    /* JADX WARN: Code duplicated, block: B:49:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:51:0x00b4  */
    /* JADX WARN: Code duplicated, block: B:52:0x00b6  */
    /* JADX WARN: Code duplicated, block: B:54:0x00bc  */
    /* JADX WARN: Code duplicated, block: B:56:0x00c1  */
    /* JADX WARN: Code duplicated, block: B:58:0x00c7  */
    /* JADX WARN: Code duplicated, block: B:60:0x00cd  */
    /* JADX WARN: Code duplicated, block: B:63:0x00d2  */
    /* JADX WARN: Code duplicated, block: B:65:0x00d7  */
    /* JADX WARN: Code duplicated, block: B:66:0x00d9  */
    /* JADX WARN: Code duplicated, block: B:68:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:70:0x00e2  */
    /* JADX WARN: Code duplicated, block: B:73:0x00e6  */
    /* JADX WARN: Code duplicated, block: B:74:0x00e9  */
    /* JADX WARN: Code duplicated, block: B:76:0x00ed  */
    public i c(InputStream inputStream, m5.c cVar) throws CharConversionException {
        boolean z2;
        boolean z3;
        int i6;
        char c3;
        boolean z9;
        int i10;
        boolean z10;
        char c7;
        boolean z11;
        char c10;
        int i11;
        int i12;
        int i13;
        boolean z12;
        a aVar;
        InputStream fVar;
        Reader inputStreamReader;
        boolean z13;
        boolean z14;
        boolean z15;
        int i14;
        boolean z16;
        boolean z17;
        m5.c.a(cVar.f17450e);
        p5.a aVar2 = cVar.f17449d;
        aVar2.getClass();
        int i15 = p5.a.f19691c[0];
        if (i15 <= 0) {
            i15 = 0;
        }
        byte[] bArr = (byte[]) aVar2.f19693a.getAndSet(0, null);
        if (bArr == null || bArr.length < i15) {
            bArr = new byte[i15];
        }
        byte[] bArr2 = bArr;
        cVar.f17450e = bArr2;
        int i16 = this.f14797j;
        int i17 = 0 - 0;
        int i18 = 0;
        while (true) {
            if (i17 >= 4) {
                z2 = true;
                break;
            }
            int i19 = inputStream == null ? -1 : inputStream.read(bArr2, i18, bArr2.length - i18);
            if (i19 < 1) {
                z2 = false;
                break;
            }
            i18 += i19;
            i17 += i19;
        }
        if (z2) {
            i10 = 0 + 2;
            int i20 = 0 + 3;
            int i21 = (bArr2[0] << 24) | ((bArr2[0 + 1] & 255) << 16) | ((bArr2[i10] & 255) << 8) | (bArr2[i20] & 255);
            if (i21 == -16842752) {
                uh.a.V("3412");
                throw null;
            }
            if (i21 != -131072) {
                if (i21 == 65279) {
                    i10 = 0 + 4;
                    c3 = 4;
                } else {
                    if (i21 == 65534) {
                        uh.a.V("2143");
                        throw null;
                    }
                    int i22 = i21 >>> 16;
                    if (i22 == 65279) {
                        c3 = 2;
                    } else {
                        if (i22 == 65534) {
                            c3 = 2;
                        } else if ((i21 >>> 8) == 15711167) {
                            i10 = i20;
                            c3 = 1;
                        } else {
                            i10 = 0;
                            c3 = 0;
                            z9 = true;
                            z13 = false;
                        }
                        if (!z13) {
                            if ((i21 >> 8) == 0) {
                                z15 = true;
                            } else {
                                if ((16777215 & i21) == 0) {
                                    z15 = false;
                                } else {
                                    if (((-16711681) & i21) == 0) {
                                        uh.a.V("3412");
                                        throw null;
                                    }
                                    if (((-65281) & i21) == 0) {
                                        uh.a.V("2143");
                                        throw null;
                                    }
                                    z14 = false;
                                }
                                if (!z14) {
                                    i14 = i21 >>> 16;
                                    if ((i14 & 65280) == 0) {
                                        z17 = true;
                                    } else {
                                        if ((i14 & ScoverState.TYPE_NFC_SMART_COVER) == 0) {
                                            z17 = false;
                                        } else {
                                            z16 = false;
                                        }
                                        if (z16) {
                                            i6 = 0;
                                            int i23 = i10;
                                            i12 = i6;
                                            c10 = c3;
                                            i11 = i23;
                                            boolean z18 = z9;
                                            i13 = i18;
                                            z12 = z18;
                                        }
                                    }
                                    z9 = z17;
                                    z16 = true;
                                    c3 = 2;
                                    if (z16) {
                                        i6 = 0;
                                        int i24 = i10;
                                        i12 = i6;
                                        c10 = c3;
                                        i11 = i24;
                                        boolean z19 = z9;
                                        i13 = i18;
                                        z12 = z19;
                                    }
                                }
                            }
                            z9 = z15;
                            c3 = 4;
                            z14 = true;
                            if (!z14) {
                                i14 = i21 >>> 16;
                                if ((i14 & 65280) == 0) {
                                    z17 = true;
                                } else {
                                    if ((i14 & ScoverState.TYPE_NFC_SMART_COVER) == 0) {
                                        z17 = false;
                                    } else {
                                        z16 = false;
                                    }
                                    if (z16) {
                                        i6 = 0;
                                        int i25 = i10;
                                        i12 = i6;
                                        c10 = c3;
                                        i11 = i25;
                                        boolean z110 = z9;
                                        i13 = i18;
                                        z12 = z110;
                                    }
                                }
                                z9 = z17;
                                z16 = true;
                                c3 = 2;
                                if (z16) {
                                    i6 = 0;
                                    int i26 = i10;
                                    i12 = i6;
                                    c10 = c3;
                                    i11 = i26;
                                    boolean z111 = z9;
                                    i13 = i18;
                                    z12 = z111;
                                }
                            }
                        }
                        c10 = c3;
                        i11 = i10;
                        i12 = 1;
                        boolean z20 = z9;
                        i13 = i18;
                        z12 = z20;
                    }
                }
                z9 = true;
                z13 = true;
                if (!z13) {
                    if ((i21 >> 8) == 0) {
                        z15 = true;
                    } else {
                        if ((16777215 & i21) == 0) {
                            z15 = false;
                        } else {
                            if (((-16711681) & i21) == 0) {
                                uh.a.V("3412");
                                throw null;
                            }
                            if (((-65281) & i21) == 0) {
                                uh.a.V("2143");
                                throw null;
                            }
                            z14 = false;
                        }
                        if (!z14) {
                            i14 = i21 >>> 16;
                            if ((i14 & 65280) == 0) {
                                z17 = true;
                            } else {
                                if ((i14 & ScoverState.TYPE_NFC_SMART_COVER) == 0) {
                                    z17 = false;
                                } else {
                                    z16 = false;
                                }
                                if (z16) {
                                    i6 = 0;
                                    int i27 = i10;
                                    i12 = i6;
                                    c10 = c3;
                                    i11 = i27;
                                    boolean z112 = z9;
                                    i13 = i18;
                                    z12 = z112;
                                }
                            }
                            z9 = z17;
                            z16 = true;
                            c3 = 2;
                            if (z16) {
                                i6 = 0;
                                int i28 = i10;
                                i12 = i6;
                                c10 = c3;
                                i11 = i28;
                                boolean z113 = z9;
                                i13 = i18;
                                z12 = z113;
                            }
                        }
                    }
                    z9 = z15;
                    c3 = 4;
                    z14 = true;
                    if (!z14) {
                        i14 = i21 >>> 16;
                        if ((i14 & 65280) == 0) {
                            z17 = true;
                        } else {
                            if ((i14 & ScoverState.TYPE_NFC_SMART_COVER) == 0) {
                                z17 = false;
                            } else {
                                z16 = false;
                            }
                            if (z16) {
                                i6 = 0;
                                int i29 = i10;
                                i12 = i6;
                                c10 = c3;
                                i11 = i29;
                                boolean z114 = z9;
                                i13 = i18;
                                z12 = z114;
                            }
                        }
                        z9 = z17;
                        z16 = true;
                        c3 = 2;
                        if (z16) {
                            i6 = 0;
                            int i210 = i10;
                            i12 = i6;
                            c10 = c3;
                            i11 = i210;
                            boolean z115 = z9;
                            i13 = i18;
                            z12 = z115;
                        }
                    }
                }
                c10 = c3;
                i11 = i10;
                i12 = 1;
                boolean z21 = z9;
                i13 = i18;
                z12 = z21;
            } else {
                i10 = 0 + 4;
                c3 = 4;
            }
            z9 = false;
            z13 = true;
            if (!z13) {
                if ((i21 >> 8) == 0) {
                    z15 = true;
                } else {
                    if ((16777215 & i21) == 0) {
                        z15 = false;
                    } else {
                        if (((-16711681) & i21) == 0) {
                            uh.a.V("3412");
                            throw null;
                        }
                        if (((-65281) & i21) == 0) {
                            uh.a.V("2143");
                            throw null;
                        }
                        z14 = false;
                    }
                    if (!z14) {
                        i14 = i21 >>> 16;
                        if ((i14 & 65280) == 0) {
                            z17 = true;
                        } else {
                            if ((i14 & ScoverState.TYPE_NFC_SMART_COVER) == 0) {
                                z17 = false;
                            } else {
                                z16 = false;
                            }
                            if (z16) {
                                i6 = 0;
                                int i211 = i10;
                                i12 = i6;
                                c10 = c3;
                                i11 = i211;
                                boolean z116 = z9;
                                i13 = i18;
                                z12 = z116;
                            }
                        }
                        z9 = z17;
                        z16 = true;
                        c3 = 2;
                        if (z16) {
                            i6 = 0;
                            int i212 = i10;
                            i12 = i6;
                            c10 = c3;
                            i11 = i212;
                            boolean z117 = z9;
                            i13 = i18;
                            z12 = z117;
                        }
                    }
                }
                z9 = z15;
                c3 = 4;
                z14 = true;
                if (!z14) {
                    i14 = i21 >>> 16;
                    if ((i14 & 65280) == 0) {
                        z17 = true;
                    } else {
                        if ((i14 & ScoverState.TYPE_NFC_SMART_COVER) == 0) {
                            z17 = false;
                        } else {
                            z16 = false;
                        }
                        if (z16) {
                            i6 = 0;
                            int i213 = i10;
                            i12 = i6;
                            c10 = c3;
                            i11 = i213;
                            boolean z118 = z9;
                            i13 = i18;
                            z12 = z118;
                        }
                    }
                    z9 = z17;
                    z16 = true;
                    c3 = 2;
                    if (z16) {
                        i6 = 0;
                        int i214 = i10;
                        i12 = i6;
                        c10 = c3;
                        i11 = i214;
                        boolean z119 = z9;
                        i13 = i18;
                        z12 = z119;
                    }
                }
            }
            c10 = c3;
            i11 = i10;
            i12 = 1;
            boolean z22 = z9;
            i13 = i18;
            z12 = z22;
        } else {
            int i30 = i18 + 0;
            while (true) {
                if (i30 >= 2) {
                    z3 = true;
                    break;
                }
                int i31 = inputStream == null ? -1 : inputStream.read(bArr2, i18, bArr2.length - i18);
                if (i31 < 1) {
                    z3 = false;
                    break;
                }
                i18 += i31;
                i30 += i31;
            }
            if (z3) {
                i6 = 0;
                int i32 = ((bArr2[0] & 255) << 8) | (bArr2[0 + 1] & 255);
                if ((i32 & 65280) == 0) {
                    z11 = true;
                } else {
                    if ((i32 & ScoverState.TYPE_NFC_SMART_COVER) == 0) {
                        z11 = false;
                    } else {
                        z10 = false;
                        c7 = 0;
                        z9 = true;
                    }
                    if (z10) {
                        i10 = 0;
                        c3 = c7;
                        c10 = c3;
                        i11 = i10;
                        i12 = 1;
                        boolean z23 = z9;
                        i13 = i18;
                        z12 = z23;
                    } else {
                        c3 = c7;
                    }
                }
                z9 = z11;
                z10 = true;
                c7 = 2;
                if (z10) {
                    i10 = 0;
                    c3 = c7;
                    c10 = c3;
                    i11 = i10;
                    i12 = 1;
                    boolean z24 = z9;
                    i13 = i18;
                    z12 = z24;
                } else {
                    c3 = c7;
                }
            } else {
                i6 = 0;
                c3 = 0;
                z9 = true;
            }
            i10 = i6;
            int i215 = i10;
            i12 = i6;
            c10 = c3;
            i11 = i215;
            boolean z1110 = z9;
            i13 = i18;
            z12 = z1110;
        }
        a aVar3 = a.f14781j;
        if (i12 == 0 || c10 == 1) {
            aVar = aVar3;
        } else if (c10 == 2) {
            aVar = z12 ? a.f14782k : a.f14783l;
        } else {
            if (c10 != 4) {
                throw new RuntimeException("Internal error");
            }
            aVar = z12 ? a.f14784m : a.f14785n;
        }
        cVar.f17447b = aVar;
        int i33 = i11 + 0;
        int i34 = this.f14796i;
        if (aVar == aVar3 && i4.e.a(2, i34)) {
            o5.b bVar = this.f14795h;
            bVar.getClass();
            return new n5.f(cVar, i16, inputStream, new o5.b(bVar, i4.e.a(1, i34), bVar.f18562c, i4.e.a(3, i34), (o5.a) bVar.f18561b.get()), bArr2, i11, i13, i33, true);
        }
        a aVar4 = cVar.f17447b;
        int i35 = aVar4.f14789i;
        if (i35 == 8 || i35 == 16) {
            if (inputStream == null) {
                fVar = new ByteArrayInputStream(bArr2, i11, i13);
            } else {
                fVar = i11 < i13 ? new m5.f(cVar, inputStream, bArr2, i11, i13) : inputStream;
            }
            inputStreamReader = new InputStreamReader(fVar, aVar4.f14787e);
        } else {
            if (i35 != 32) {
                throw new RuntimeException("Internal error");
            }
            inputStreamReader = new m5.j(cVar, inputStream, bArr2, i11, i13, cVar.f17447b.f14788h);
        }
        o5.e eVar = this.f14794e;
        return new n5.d(cVar, i16, inputStreamReader, new o5.e(eVar, i34, eVar.f18584c, (o5.d) eVar.f18583b.get()));
    }

    public i d(Reader reader, m5.c cVar) {
        o5.e eVar = this.f14794e;
        o5.d dVar = (o5.d) eVar.f18583b.get();
        return new n5.d(cVar, this.f14797j, reader, new o5.e(eVar, this.f14796i, eVar.f18584c, dVar));
    }

    public i e(char[] cArr, int i6, int i10, m5.c cVar, boolean z2) {
        int i11 = this.f14797j;
        o5.e eVar = this.f14794e;
        o5.d dVar = (o5.d) eVar.f18583b.get();
        return new n5.d(cVar, i11, new o5.e(eVar, this.f14796i, eVar.f18584c, dVar), cArr, i6, i6 + i10, z2);
    }

    public e f(OutputStream outputStream, m5.c cVar) {
        n5.e eVar = new n5.e(cVar, this.f14798k, outputStream, this.f14800m);
        m5.i iVar = f14793q;
        m5.i iVar2 = this.f14799l;
        if (iVar2 != iVar) {
            eVar.f18060n = iVar2;
        }
        return eVar;
    }

    public Writer g(OutputStream outputStream, a aVar, m5.c cVar) {
        return aVar == a.f14781j ? new m5.k(outputStream, cVar) : new OutputStreamWriter(outputStream, aVar.f14787e);
    }

    public final InputStream h(InputStream inputStream, m5.c cVar) {
        return inputStream;
    }

    public final OutputStream i(OutputStream outputStream, m5.c cVar) {
        return outputStream;
    }

    public final Reader j(Reader reader, m5.c cVar) {
        return reader;
    }

    public final Writer k(Writer writer, m5.c cVar) {
        return writer;
    }

    public p5.a l() {
        SoftReference softReference;
        if (!i4.e.a(4, this.f14796i)) {
            return new p5.a();
        }
        ThreadLocal threadLocal = p5.b.f19696b;
        SoftReference softReference2 = (SoftReference) threadLocal.get();
        p5.a aVar = softReference2 == null ? null : (p5.a) softReference2.get();
        if (aVar == null) {
            aVar = new p5.a();
            fe.g gVar = p5.b.f19695a;
            if (gVar != null) {
                softReference = new SoftReference(aVar, (ReferenceQueue) gVar.f11187j);
                ((Map) gVar.f11186i).put(softReference, Boolean.TRUE);
                while (true) {
                    SoftReference softReference3 = (SoftReference) ((ReferenceQueue) gVar.f11187j).poll();
                    if (softReference3 == null) {
                        break;
                    }
                    ((Map) gVar.f11186i).remove(softReference3);
                }
            } else {
                softReference = new SoftReference(aVar);
            }
            threadLocal.set(softReference);
        }
        return aVar;
    }

    public boolean m() {
        return true;
    }

    public final b n(d dVar, boolean z2) {
        return z2 ? z(dVar) : y(dVar);
    }

    public e o(OutputStream outputStream, a aVar) {
        m5.c cVarA = a(outputStream, false);
        cVarA.f17447b = aVar;
        return aVar == a.f14781j ? f(i(outputStream, cVarA), cVarA) : b(k(g(outputStream, aVar, cVarA), cVarA), cVarA);
    }

    public e p(Writer writer) {
        m5.c cVarA = a(writer, false);
        return b(k(writer, cVarA), cVarA);
    }

    public e q(OutputStream outputStream, a aVar) {
        return o(outputStream, aVar);
    }

    public e r(Writer writer) {
        return p(writer);
    }

    public i s(InputStream inputStream) {
        return v(inputStream);
    }

    public i t(Reader reader) {
        return w(reader);
    }

    public i u(String str) {
        return x(str);
    }

    public i v(InputStream inputStream) {
        m5.c cVarA = a(inputStream, false);
        return c(h(inputStream, cVarA), cVarA);
    }

    public i w(Reader reader) {
        m5.c cVarA = a(reader, false);
        return d(j(reader, cVarA), cVarA);
    }

    public i x(String str) {
        int length = str.length();
        if (length > 32768 || !m()) {
            return w(new StringReader(str));
        }
        m5.c cVarA = a(str, true);
        m5.c.a(cVarA.f17452g);
        char[] cArrA = cVarA.f17449d.a(0, length);
        cVarA.f17452g = cArrA;
        str.getChars(0, length, cArrA, 0);
        return e(cArrA, 0, length, cVarA, true);
    }

    public b y(d dVar) {
        this.f14798k = (~dVar.f14812h) & this.f14798k;
        return this;
    }

    public b z(d dVar) {
        this.f14798k = dVar.f14812h | this.f14798k;
        return this;
    }
}
