package o5;

import java.util.Arrays;
import java.util.BitSet;
import java.util.concurrent.atomic.AtomicReference;
import p5.f;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e f18582a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final AtomicReference f18583b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f18584c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f18585d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f18586e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public String[] f18587f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public c[] f18588g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f18589h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f18590i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f18591j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f18592k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f18593l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public BitSet f18594m;

    public e(int i6) {
        this.f18582a = null;
        this.f18584c = i6;
        this.f18586e = true;
        this.f18585d = -1;
        this.f18593l = false;
        this.f18592k = 0;
        this.f18583b = new AtomicReference(new d(new String[64], new c[32]));
    }

    public final int a(int i6) {
        int i10 = i6 + (i6 >>> 15);
        int i11 = i10 ^ (i10 << 7);
        return this.f18591j & (i11 + (i11 >>> 3));
    }

    public final String b(int i6, int i10, int i11, char[] cArr) {
        String str;
        int i12 = 1;
        if (i10 < 1) {
            return "";
        }
        if (!this.f18586e) {
            return new String(cArr, i6, i10);
        }
        int iA = a(i11);
        String str2 = this.f18587f[iA];
        int i13 = 0;
        if (str2 != null) {
            if (str2.length() == i10) {
                int i14 = 0;
                while (str2.charAt(i14) == cArr[i6 + i14]) {
                    i14++;
                    if (i14 == i10) {
                        return str2;
                    }
                }
            }
            c cVar = this.f18588g[iA >> 1];
            if (cVar != null) {
                String str3 = cVar.f18575a;
                if (str3.length() != i10) {
                    str3 = null;
                    break;
                }
                int i15 = 0;
                do {
                    if (str3.charAt(i15) != cArr[i6 + i15]) {
                        str3 = null;
                        break;
                    }
                    i15++;
                } while (i15 < i10);
                if (str3 != null) {
                    return str3;
                }
                c cVar2 = cVar.f18576b;
                while (true) {
                    if (cVar2 == null) {
                        str = null;
                        break;
                    }
                    str = cVar2.f18575a;
                    if (str.length() != i10) {
                        str = null;
                        break;
                    }
                    int i16 = 0;
                    do {
                        if (str.charAt(i16) != cArr[i6 + i16]) {
                            str = null;
                            break;
                        }
                        i16++;
                    } while (i16 < i10);
                    if (str != null) {
                        break;
                    }
                    cVar2 = cVar2.f18576b;
                }
                if (str != null) {
                    return str;
                }
            }
        }
        if (this.f18593l) {
            String[] strArr = this.f18587f;
            this.f18587f = (String[]) Arrays.copyOf(strArr, strArr.length);
            c[] cVarArr = this.f18588g;
            this.f18588g = (c[]) Arrays.copyOf(cVarArr, cVarArr.length);
            this.f18593l = false;
        } else if (this.f18589h >= this.f18590i) {
            String[] strArr2 = this.f18587f;
            int length = strArr2.length;
            int i17 = length + length;
            int i18 = this.f18584c;
            if (i17 > 65536) {
                this.f18589h = 0;
                this.f18586e = false;
                this.f18587f = new String[64];
                this.f18588g = new c[32];
                this.f18591j = 63;
                this.f18593l = false;
            } else {
                c[] cVarArr2 = this.f18588g;
                this.f18587f = new String[i17];
                this.f18588g = new c[i17 >> 1];
                this.f18591j = i17 - 1;
                this.f18590i = i17 - (i17 >> 2);
                int i19 = 0;
                int i20 = 0;
                int iMax = 0;
                while (i13 < length) {
                    String str4 = strArr2[i13];
                    if (str4 != null) {
                        i19++;
                        int length2 = str4.length();
                        int iCharAt = i18;
                        while (i20 < length2) {
                            iCharAt = str4.charAt(i20) + (iCharAt * 33);
                            i20++;
                        }
                        if (iCharAt != 0) {
                            i12 = iCharAt;
                        }
                        int iA2 = a(i12);
                        String[] strArr3 = this.f18587f;
                        if (strArr3[iA2] == null) {
                            strArr3[iA2] = str4;
                        } else {
                            int i21 = iA2 >> 1;
                            c[] cVarArr3 = this.f18588g;
                            c cVar3 = new c(str4, cVarArr3[i21]);
                            cVarArr3[i21] = cVar3;
                            iMax = Math.max(iMax, cVar3.f18577c);
                        }
                    }
                    i13++;
                    i12 = 1;
                    i20 = 0;
                }
                int i22 = length >> 1;
                for (int i23 = 0; i23 < i22; i23++) {
                    for (c cVar4 = cVarArr2[i23]; cVar4 != null; cVar4 = cVar4.f18576b) {
                        i19++;
                        String str5 = cVar4.f18575a;
                        int length3 = str5.length();
                        int iCharAt2 = i18;
                        for (int i24 = 0; i24 < length3; i24++) {
                            iCharAt2 = (iCharAt2 * 33) + str5.charAt(i24);
                        }
                        if (iCharAt2 == 0) {
                            iCharAt2 = 1;
                        }
                        int iA3 = a(iCharAt2);
                        String[] strArr4 = this.f18587f;
                        if (strArr4[iA3] == null) {
                            strArr4[iA3] = str5;
                        } else {
                            int i25 = iA3 >> 1;
                            c[] cVarArr4 = this.f18588g;
                            c cVar5 = new c(str5, cVarArr4[i25]);
                            cVarArr4[i25] = cVar5;
                            iMax = Math.max(iMax, cVar5.f18577c);
                        }
                    }
                }
                this.f18592k = iMax;
                this.f18594m = null;
                if (i19 != this.f18589h) {
                    throw new IllegalStateException(String.format("Internal error on SymbolTable.rehash(): had %d entries; now have %d", Integer.valueOf(this.f18589h), Integer.valueOf(i19)));
                }
            }
            int i26 = i10 + i6;
            for (int i27 = i6; i27 < i26; i27++) {
                i18 = (i18 * 33) + cArr[i27];
            }
            if (i18 == 0) {
                i18 = 1;
            }
            iA = a(i18);
            i12 = 1;
        }
        String str6 = new String(cArr, i6, i10);
        int i28 = this.f18585d;
        if (i4.e.a(i12, i28)) {
            str6 = f.f19713h.a(str6);
        }
        this.f18589h += i12;
        String[] strArr5 = this.f18587f;
        if (strArr5[iA] == null) {
            strArr5[iA] = str6;
        } else {
            int i29 = iA >> 1;
            c[] cVarArr5 = this.f18588g;
            c cVar6 = new c(str6, cVarArr5[i29]);
            int i30 = cVar6.f18577c;
            if (i30 > 100) {
                BitSet bitSet = this.f18594m;
                if (bitSet == null) {
                    BitSet bitSet2 = new BitSet();
                    this.f18594m = bitSet2;
                    bitSet2.set(i29);
                } else if (!bitSet.get(i29)) {
                    this.f18594m.set(i29);
                } else {
                    if (i4.e.a(3, i28)) {
                        throw new IllegalStateException(com.honeyspace.ui.common.parser.a.l(new StringBuilder("Longest collision chain in symbol table (of size "), this.f18589h, ") now exceeds maximum, 100 -- suspect a DoS attack based on hash collisions"));
                    }
                    this.f18586e = false;
                }
                this.f18587f[iA] = str6;
                this.f18588g[i29] = null;
                this.f18589h -= i30;
                this.f18592k = -1;
            } else {
                cVarArr5[i29] = cVar6;
                this.f18592k = Math.max(i30, this.f18592k);
            }
        }
        return str6;
    }

    public e(e eVar, int i6, int i10, d dVar) {
        this.f18582a = eVar;
        this.f18584c = i10;
        this.f18583b = null;
        this.f18585d = i6;
        this.f18586e = i4.e.a(2, i6);
        String[] strArr = dVar.f18580c;
        this.f18587f = strArr;
        this.f18588g = dVar.f18581d;
        this.f18589h = dVar.f18578a;
        this.f18592k = dVar.f18579b;
        int length = strArr.length;
        this.f18590i = length - (length >> 2);
        this.f18591j = length - 1;
        this.f18593l = true;
    }
}
