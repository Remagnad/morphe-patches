package e0;

import java.util.Arrays;
import w8.h0;

/* JADX INFO: loaded from: classes.dex */
public final class a implements b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c f9129b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final h0 f9130c;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f9128a = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f9131d = 8;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int[] f9132e = new int[8];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int[] f9133f = new int[8];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float[] f9134g = new float[8];

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f9135h = -1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f9136i = -1;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f9137j = false;

    public a(c cVar, h0 h0Var) {
        this.f9129b = cVar;
        this.f9130c = h0Var;
    }

    @Override // e0.b
    public final float a(i iVar) {
        int i6 = this.f9135h;
        for (int i10 = 0; i6 != -1 && i10 < this.f9128a; i10++) {
            if (this.f9132e[i6] == iVar.f9170h) {
                return this.f9134g[i6];
            }
            i6 = this.f9133f[i6];
        }
        return 0.0f;
    }

    @Override // e0.b
    public final boolean b(i iVar) {
        int i6 = this.f9135h;
        if (i6 == -1) {
            return false;
        }
        for (int i10 = 0; i6 != -1 && i10 < this.f9128a; i10++) {
            if (this.f9132e[i6] == iVar.f9170h) {
                return true;
            }
            i6 = this.f9133f[i6];
        }
        return false;
    }

    @Override // e0.b
    public final void c(i iVar, float f10) {
        if (f10 == 0.0f) {
            f(iVar, true);
            return;
        }
        int i6 = this.f9135h;
        c cVar = this.f9129b;
        if (i6 == -1) {
            this.f9135h = 0;
            this.f9134g[0] = f10;
            this.f9132e[0] = iVar.f9170h;
            this.f9133f[0] = -1;
            iVar.f9179q++;
            iVar.a(cVar);
            this.f9128a++;
            if (this.f9137j) {
                return;
            }
            int i10 = this.f9136i + 1;
            this.f9136i = i10;
            int[] iArr = this.f9132e;
            if (i10 >= iArr.length) {
                this.f9137j = true;
                this.f9136i = iArr.length - 1;
                return;
            }
            return;
        }
        int i11 = -1;
        for (int i12 = 0; i6 != -1 && i12 < this.f9128a; i12++) {
            int i13 = this.f9132e[i6];
            int i14 = iVar.f9170h;
            if (i13 == i14) {
                this.f9134g[i6] = f10;
                return;
            }
            if (i13 < i14) {
                i11 = i6;
            }
            i6 = this.f9133f[i6];
        }
        int length = this.f9136i;
        int i15 = length + 1;
        if (this.f9137j) {
            int[] iArr2 = this.f9132e;
            if (iArr2[length] != -1) {
                length = iArr2.length;
            }
        } else {
            length = i15;
        }
        int[] iArr3 = this.f9132e;
        if (length >= iArr3.length && this.f9128a < iArr3.length) {
            int i16 = 0;
            while (true) {
                int[] iArr4 = this.f9132e;
                if (i16 >= iArr4.length) {
                    break;
                }
                if (iArr4[i16] == -1) {
                    length = i16;
                    break;
                }
                i16++;
            }
        }
        int[] iArr5 = this.f9132e;
        if (length >= iArr5.length) {
            length = iArr5.length;
            int i17 = this.f9131d * 2;
            this.f9131d = i17;
            this.f9137j = false;
            this.f9136i = length - 1;
            this.f9134g = Arrays.copyOf(this.f9134g, i17);
            this.f9132e = Arrays.copyOf(this.f9132e, this.f9131d);
            this.f9133f = Arrays.copyOf(this.f9133f, this.f9131d);
        }
        this.f9132e[length] = iVar.f9170h;
        this.f9134g[length] = f10;
        if (i11 != -1) {
            int[] iArr6 = this.f9133f;
            iArr6[length] = iArr6[i11];
            iArr6[i11] = length;
        } else {
            this.f9133f[length] = this.f9135h;
            this.f9135h = length;
        }
        iVar.f9179q++;
        iVar.a(cVar);
        int i18 = this.f9128a + 1;
        this.f9128a = i18;
        if (!this.f9137j) {
            this.f9136i++;
        }
        int[] iArr7 = this.f9132e;
        if (i18 >= iArr7.length) {
            this.f9137j = true;
        }
        if (this.f9136i >= iArr7.length) {
            this.f9137j = true;
            this.f9136i = iArr7.length - 1;
        }
    }

    @Override // e0.b
    public final void clear() {
        int i6 = this.f9135h;
        for (int i10 = 0; i6 != -1 && i10 < this.f9128a; i10++) {
            i iVar = ((i[]) this.f9130c.f24863d)[this.f9132e[i6]];
            if (iVar != null) {
                iVar.b(this.f9129b);
            }
            i6 = this.f9133f[i6];
        }
        this.f9135h = -1;
        this.f9136i = -1;
        this.f9137j = false;
        this.f9128a = 0;
    }

    @Override // e0.b
    public final int d() {
        return this.f9128a;
    }

    @Override // e0.b
    public final i e(int i6) {
        int i10 = this.f9135h;
        for (int i11 = 0; i10 != -1 && i11 < this.f9128a; i11++) {
            if (i11 == i6) {
                return ((i[]) this.f9130c.f24863d)[this.f9132e[i10]];
            }
            i10 = this.f9133f[i10];
        }
        return null;
    }

    @Override // e0.b
    public final float f(i iVar, boolean z2) {
        int i6 = this.f9135h;
        if (i6 == -1) {
            return 0.0f;
        }
        int i10 = 0;
        int i11 = -1;
        while (i6 != -1 && i10 < this.f9128a) {
            if (this.f9132e[i6] == iVar.f9170h) {
                if (i6 == this.f9135h) {
                    this.f9135h = this.f9133f[i6];
                } else {
                    int[] iArr = this.f9133f;
                    iArr[i11] = iArr[i6];
                }
                if (z2) {
                    iVar.b(this.f9129b);
                }
                iVar.f9179q--;
                this.f9128a--;
                this.f9132e[i6] = -1;
                if (this.f9137j) {
                    this.f9136i = i6;
                }
                return this.f9134g[i6];
            }
            i10++;
            i11 = i6;
            i6 = this.f9133f[i6];
        }
        return 0.0f;
    }

    @Override // e0.b
    public final void g(i iVar, float f10, boolean z2) {
        if (f10 <= -0.001f || f10 >= 0.001f) {
            int i6 = this.f9135h;
            c cVar = this.f9129b;
            if (i6 == -1) {
                this.f9135h = 0;
                this.f9134g[0] = f10;
                this.f9132e[0] = iVar.f9170h;
                this.f9133f[0] = -1;
                iVar.f9179q++;
                iVar.a(cVar);
                this.f9128a++;
                if (this.f9137j) {
                    return;
                }
                int i10 = this.f9136i + 1;
                this.f9136i = i10;
                int[] iArr = this.f9132e;
                if (i10 >= iArr.length) {
                    this.f9137j = true;
                    this.f9136i = iArr.length - 1;
                    return;
                }
                return;
            }
            int i11 = -1;
            for (int i12 = 0; i6 != -1 && i12 < this.f9128a; i12++) {
                int i13 = this.f9132e[i6];
                int i14 = iVar.f9170h;
                if (i13 == i14) {
                    float[] fArr = this.f9134g;
                    float f11 = fArr[i6] + f10;
                    if (f11 > -0.001f && f11 < 0.001f) {
                        f11 = 0.0f;
                    }
                    fArr[i6] = f11;
                    if (f11 == 0.0f) {
                        if (i6 == this.f9135h) {
                            this.f9135h = this.f9133f[i6];
                        } else {
                            int[] iArr2 = this.f9133f;
                            iArr2[i11] = iArr2[i6];
                        }
                        if (z2) {
                            iVar.b(cVar);
                        }
                        if (this.f9137j) {
                            this.f9136i = i6;
                        }
                        iVar.f9179q--;
                        this.f9128a--;
                        return;
                    }
                    return;
                }
                if (i13 < i14) {
                    i11 = i6;
                }
                i6 = this.f9133f[i6];
            }
            int length = this.f9136i;
            int i15 = length + 1;
            if (this.f9137j) {
                int[] iArr3 = this.f9132e;
                if (iArr3[length] != -1) {
                    length = iArr3.length;
                }
            } else {
                length = i15;
            }
            int[] iArr4 = this.f9132e;
            if (length >= iArr4.length && this.f9128a < iArr4.length) {
                int i16 = 0;
                while (true) {
                    int[] iArr5 = this.f9132e;
                    if (i16 >= iArr5.length) {
                        break;
                    }
                    if (iArr5[i16] == -1) {
                        length = i16;
                        break;
                    }
                    i16++;
                }
            }
            int[] iArr6 = this.f9132e;
            if (length >= iArr6.length) {
                length = iArr6.length;
                int i17 = this.f9131d * 2;
                this.f9131d = i17;
                this.f9137j = false;
                this.f9136i = length - 1;
                this.f9134g = Arrays.copyOf(this.f9134g, i17);
                this.f9132e = Arrays.copyOf(this.f9132e, this.f9131d);
                this.f9133f = Arrays.copyOf(this.f9133f, this.f9131d);
            }
            this.f9132e[length] = iVar.f9170h;
            this.f9134g[length] = f10;
            if (i11 != -1) {
                int[] iArr7 = this.f9133f;
                iArr7[length] = iArr7[i11];
                iArr7[i11] = length;
            } else {
                this.f9133f[length] = this.f9135h;
                this.f9135h = length;
            }
            iVar.f9179q++;
            iVar.a(cVar);
            this.f9128a++;
            if (!this.f9137j) {
                this.f9136i++;
            }
            int i18 = this.f9136i;
            int[] iArr8 = this.f9132e;
            if (i18 >= iArr8.length) {
                this.f9137j = true;
                this.f9136i = iArr8.length - 1;
            }
        }
    }

    @Override // e0.b
    public final void h() {
        int i6 = this.f9135h;
        for (int i10 = 0; i6 != -1 && i10 < this.f9128a; i10++) {
            float[] fArr = this.f9134g;
            fArr[i6] = fArr[i6] * (-1.0f);
            i6 = this.f9133f[i6];
        }
    }

    @Override // e0.b
    public final float i(int i6) {
        int i10 = this.f9135h;
        for (int i11 = 0; i10 != -1 && i11 < this.f9128a; i11++) {
            if (i11 == i6) {
                return this.f9134g[i10];
            }
            i10 = this.f9133f[i10];
        }
        return 0.0f;
    }

    @Override // e0.b
    public final float j(c cVar, boolean z2) {
        float fA = a(cVar.f9138a);
        f(cVar.f9138a, z2);
        b bVar = cVar.f9141d;
        int iD = bVar.d();
        for (int i6 = 0; i6 < iD; i6++) {
            i iVarE = bVar.e(i6);
            g(iVarE, bVar.a(iVarE) * fA, z2);
        }
        return fA;
    }

    @Override // e0.b
    public final void k(float f10) {
        int i6 = this.f9135h;
        for (int i10 = 0; i6 != -1 && i10 < this.f9128a; i10++) {
            float[] fArr = this.f9134g;
            fArr[i6] = fArr[i6] / f10;
            i6 = this.f9133f[i6];
        }
    }

    public final String toString() {
        int i6 = this.f9135h;
        String string = "";
        for (int i10 = 0; i6 != -1 && i10 < this.f9128a; i10++) {
            StringBuilder sbO = com.honeyspace.ui.common.parser.a.o(com.honeyspace.ui.common.parser.a.j(string, " -> "));
            sbO.append(this.f9134g[i6]);
            sbO.append(" : ");
            StringBuilder sbO2 = com.honeyspace.ui.common.parser.a.o(sbO.toString());
            sbO2.append(((i[]) this.f9130c.f24863d)[this.f9132e[i6]]);
            string = sbO2.toString();
            i6 = this.f9133f[i6];
        }
        return string;
    }
}
