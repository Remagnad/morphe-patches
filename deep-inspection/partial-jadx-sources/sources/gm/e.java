package gm;

import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class e implements g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f12568a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final g[] f12569b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f12570c;

    public e(int i6, g[] gVarArr, int i10) {
        this.f12568a = i6;
        this.f12569b = gVarArr;
        this.f12570c = i10;
    }

    public static e c(f fVar, int i6, g gVar, int i10, int i11) {
        int i12 = (i6 >>> i11) & 31;
        int i13 = 1 << i12;
        int i14 = (i10 >>> i11) & 31;
        int i15 = 1 << i14;
        g gVar2 = fVar;
        g gVar3 = gVar;
        if (i13 == i15) {
            e eVarC = c(fVar, i6, gVar, i10, i11 + 5);
            return new e(i13, new g[]{eVarC}, eVarC.f12570c);
        }
        if (i12 > i14) {
            gVar3 = fVar;
            gVar2 = gVar;
        }
        return new e(i13 | i15, new g[]{gVar2, gVar3}, gVar3.size() + gVar2.size());
    }

    @Override // gm.g
    public final Object a(int i6, int i10, zh.a aVar) {
        int i11 = 1 << ((i6 >>> i10) & 31);
        int i12 = this.f12568a;
        if ((i12 & i11) == 0) {
            return null;
        }
        return this.f12569b[Integer.bitCount((i11 - 1) & i12)].a(i6, i10 + 5, aVar);
    }

    @Override // gm.g
    public final g b(zh.a aVar, int i6, im.d dVar, int i10) {
        int i11 = 1 << ((i6 >>> i10) & 31);
        int i12 = this.f12568a;
        int iBitCount = Integer.bitCount((i11 - 1) & i12);
        int i13 = i12 & i11;
        int i14 = this.f12570c;
        g[] gVarArr = this.f12569b;
        if (i13 != 0) {
            g[] gVarArr2 = (g[]) Arrays.copyOf(gVarArr, gVarArr.length);
            g gVarB = gVarArr[iBitCount].b(aVar, i6, dVar, i10 + 5);
            gVarArr2[iBitCount] = gVarB;
            return new e(i12, gVarArr2, (gVarB.size() + i14) - gVarArr[iBitCount].size());
        }
        int i15 = i12 | i11;
        g[] gVarArr3 = new g[gVarArr.length + 1];
        System.arraycopy(gVarArr, 0, gVarArr3, 0, iBitCount);
        gVarArr3[iBitCount] = new f(aVar, dVar);
        System.arraycopy(gVarArr, iBitCount, gVarArr3, iBitCount + 1, gVarArr.length - iBitCount);
        return new e(i15, gVarArr3, i14 + 1);
    }

    @Override // gm.g
    public final int size() {
        return this.f12570c;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("CompressedIndex(");
        sb2.append(String.format("bitmap=%s ", Integer.toBinaryString(this.f12568a)));
        for (g gVar : this.f12569b) {
            sb2.append(gVar);
            sb2.append(" ");
        }
        sb2.append(")");
        return sb2.toString();
    }
}
