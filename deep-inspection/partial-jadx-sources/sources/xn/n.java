package xn;

import java.util.AbstractList;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.RandomAccess;

/* JADX INFO: loaded from: classes2.dex */
public final class n extends AbstractList implements RandomAccess {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final i[] f25787e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int[] f25788h;

    public n(i[] iVarArr, int[] iArr) {
        this.f25787e = iVarArr;
        this.f25788h = iArr;
    }

    public static void s(long j10, f fVar, int i6, ArrayList arrayList, int i10, int i11, ArrayList arrayList2) {
        int iIntValue;
        int i12;
        int i13;
        int i14;
        if (i10 >= i11) {
            throw new AssertionError();
        }
        for (int i15 = i10; i15 < i11; i15++) {
            if (((i) arrayList.get(i15)).j() < i6) {
                throw new AssertionError();
            }
        }
        i iVar = (i) arrayList.get(i10);
        i iVar2 = (i) arrayList.get(i11 - 1);
        if (i6 == iVar.j()) {
            int i16 = i10 + 1;
            i12 = i16;
            iIntValue = ((Integer) arrayList2.get(i10)).intValue();
            iVar = (i) arrayList.get(i16);
        } else {
            iIntValue = -1;
            i12 = i10;
        }
        long j11 = 4;
        if (iVar.e(i6) == iVar2.e(i6)) {
            int iMin = Math.min(iVar.j(), iVar2.j());
            int i17 = 0;
            for (int i18 = i6; i18 < iMin && iVar.e(i18) == iVar2.e(i18); i18++) {
                i17++;
            }
            long j12 = 1 + j10 + ((long) ((int) (fVar.f25770h / 4))) + 2 + ((long) i17);
            fVar.m0(-i17);
            fVar.m0(iIntValue);
            int i19 = i6;
            while (true) {
                i13 = i6 + i17;
                if (i19 >= i13) {
                    break;
                }
                fVar.m0(iVar.e(i19) & 255);
                i19++;
            }
            if (i12 + 1 == i11) {
                if (i13 != ((i) arrayList.get(i12)).j()) {
                    throw new AssertionError();
                }
                fVar.m0(((Integer) arrayList2.get(i12)).intValue());
                return;
            } else {
                f fVar2 = new f();
                fVar.m0((int) ((((long) ((int) (fVar2.f25770h / 4))) + j12) * (-1)));
                s(j12, fVar2, i13, arrayList, i12, i11, arrayList2);
                fVar.R(fVar2, fVar2.f25770h);
                return;
            }
        }
        int i20 = 1;
        for (int i21 = i12 + 1; i21 < i11; i21++) {
            if (((i) arrayList.get(i21 - 1)).e(i6) != ((i) arrayList.get(i21)).e(i6)) {
                i20++;
            }
        }
        long j13 = j10 + ((long) ((int) (fVar.f25770h / 4))) + 2 + ((long) (i20 * 2));
        fVar.m0(i20);
        fVar.m0(iIntValue);
        for (int i22 = i12; i22 < i11; i22++) {
            byte bE = ((i) arrayList.get(i22)).e(i6);
            if (i22 == i12 || bE != ((i) arrayList.get(i22 - 1)).e(i6)) {
                fVar.m0(bE & 255);
            }
        }
        f fVar3 = new f();
        int i23 = i12;
        while (i23 < i11) {
            byte bE2 = ((i) arrayList.get(i23)).e(i6);
            int i24 = i23 + 1;
            int i25 = i24;
            while (true) {
                if (i25 >= i11) {
                    i14 = i11;
                    break;
                } else {
                    if (bE2 != ((i) arrayList.get(i25)).e(i6)) {
                        i14 = i25;
                        break;
                    }
                    i25++;
                }
            }
            if (i24 == i14 && i6 + 1 == ((i) arrayList.get(i23)).j()) {
                fVar.m0(((Integer) arrayList2.get(i23)).intValue());
            } else {
                fVar.m0((int) ((((long) ((int) (fVar3.f25770h / j11))) + j13) * (-1)));
                s(j13, fVar3, i6 + 1, arrayList, i23, i14, arrayList2);
            }
            fVar3 = fVar3;
            i23 = i14;
            j11 = 4;
        }
        f fVar4 = fVar3;
        fVar.R(fVar4, fVar4.f25770h);
    }

    public static n t(i... iVarArr) {
        if (iVarArr.length == 0) {
            return new n(new i[0], new int[]{0, -1});
        }
        ArrayList arrayList = new ArrayList(Arrays.asList(iVarArr));
        Collections.sort(arrayList);
        ArrayList arrayList2 = new ArrayList();
        for (int i6 = 0; i6 < arrayList.size(); i6++) {
            arrayList2.add(-1);
        }
        for (int i10 = 0; i10 < arrayList.size(); i10++) {
            arrayList2.set(Collections.binarySearch(arrayList, iVarArr[i10]), Integer.valueOf(i10));
        }
        if (((i) arrayList.get(0)).j() == 0) {
            throw new IllegalArgumentException("the empty byte string is not a supported option");
        }
        int i11 = 0;
        while (i11 < arrayList.size()) {
            i iVar = (i) arrayList.get(i11);
            int i12 = i11 + 1;
            int i13 = i12;
            while (i13 < arrayList.size()) {
                i iVar2 = (i) arrayList.get(i13);
                iVar2.getClass();
                if (!iVar2.i(iVar, iVar.j())) {
                    break;
                }
                if (iVar2.j() == iVar.j()) {
                    throw new IllegalArgumentException("duplicate option: " + iVar2);
                }
                if (((Integer) arrayList2.get(i13)).intValue() > ((Integer) arrayList2.get(i11)).intValue()) {
                    arrayList.remove(i13);
                    arrayList2.remove(i13);
                } else {
                    i13++;
                }
            }
            i11 = i12;
        }
        f fVar = new f();
        s(0L, fVar, 0, arrayList, 0, arrayList.size(), arrayList2);
        int i14 = (int) (fVar.f25770h / 4);
        int[] iArr = new int[i14];
        for (int i15 = 0; i15 < i14; i15++) {
            iArr[i15] = fVar.n();
        }
        if (fVar.q()) {
            return new n((i[]) iVarArr.clone(), iArr);
        }
        throw new AssertionError();
    }

    @Override // java.util.AbstractList, java.util.List
    public final Object get(int i6) {
        return this.f25787e[i6];
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public final int size() {
        return this.f25787e.length;
    }
}
