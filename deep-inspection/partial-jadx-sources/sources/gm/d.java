package gm;

import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class d implements g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object[] f12566a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object[] f12567b;

    public d(Object[] objArr, Object[] objArr2) {
        this.f12566a = objArr;
        this.f12567b = objArr2;
    }

    @Override // gm.g
    public final Object a(int i6, int i10, zh.a aVar) {
        int i11 = 0;
        while (true) {
            Object[] objArr = this.f12566a;
            if (i11 >= objArr.length) {
                return null;
            }
            if (objArr[i11] == aVar) {
                return this.f12567b[i11];
            }
            i11++;
        }
    }

    @Override // gm.g
    public final g b(zh.a aVar, int i6, im.d dVar, int i10) {
        Object[] objArr = this.f12566a;
        int i11 = 0;
        int iHashCode = objArr[0].hashCode();
        if (iHashCode != i6) {
            return e.c(new f(aVar, dVar), i6, this, iHashCode, i10);
        }
        while (true) {
            if (i11 >= objArr.length) {
                i11 = -1;
                break;
            }
            if (objArr[i11] == aVar) {
                break;
            }
            i11++;
        }
        Object[] objArr2 = this.f12567b;
        if (i11 != -1) {
            Object[] objArrCopyOf = Arrays.copyOf(objArr, objArr.length);
            Object[] objArrCopyOf2 = Arrays.copyOf(objArr2, objArr.length);
            objArrCopyOf[i11] = aVar;
            objArrCopyOf2[i11] = dVar;
            return new d(objArrCopyOf, objArrCopyOf2);
        }
        Object[] objArrCopyOf3 = Arrays.copyOf(objArr, objArr.length + 1);
        Object[] objArrCopyOf4 = Arrays.copyOf(objArr2, objArr.length + 1);
        objArrCopyOf3[objArr.length] = aVar;
        objArrCopyOf4[objArr.length] = dVar;
        return new d(objArrCopyOf3, objArrCopyOf4);
    }

    @Override // gm.g
    public final int size() {
        return this.f12567b.length;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("CollisionLeaf(");
        int i6 = 0;
        while (true) {
            Object[] objArr = this.f12567b;
            if (i6 >= objArr.length) {
                sb2.append(")");
                return sb2.toString();
            }
            sb2.append("(key=");
            sb2.append(this.f12566a[i6]);
            sb2.append(" value=");
            sb2.append(objArr[i6]);
            sb2.append(") ");
            i6++;
        }
    }
}
