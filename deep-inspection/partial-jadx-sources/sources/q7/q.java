package q7;

import java.util.Arrays;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public abstract class q extends l implements Set {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ int f20766i = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public transient o f20767h;

    public static int w(int i6) {
        int iMax = Math.max(i6, 2);
        if (iMax >= 751619276) {
            if (iMax < 1073741824) {
                return 1073741824;
            }
            throw new IllegalArgumentException("collection too large");
        }
        int iHighestOneBit = Integer.highestOneBit(iMax - 1) << 1;
        while (((double) iHighestOneBit) * 0.7d < iMax) {
            iHighestOneBit <<= 1;
        }
        return iHighestOneBit;
    }

    public static q x(int i6, Object... objArr) {
        if (i6 == 0) {
            return j0.f20739o;
        }
        if (i6 == 1) {
            return new n0(objArr[0]);
        }
        int iW = w(i6);
        Object[] objArr2 = new Object[iW];
        int i10 = iW - 1;
        int i11 = 0;
        int i12 = 0;
        for (int i13 = 0; i13 < i6; i13++) {
            Object obj = objArr[i13];
            if (obj == null) {
                throw new NullPointerException(android.support.v4.media.e.l("at index ", i13));
            }
            int iHashCode = obj.hashCode();
            int iR0 = k9.c.R0(iHashCode);
            while (true) {
                int i14 = iR0 & i10;
                Object obj2 = objArr2[i14];
                if (obj2 == null) {
                    objArr[i12] = obj;
                    objArr2[i14] = obj;
                    i11 += iHashCode;
                    i12++;
                    break;
                }
                if (obj2.equals(obj)) {
                    break;
                }
                iR0++;
            }
        }
        Arrays.fill(objArr, i12, i6, (Object) null);
        if (i12 == 1) {
            return new n0(i11, objArr[0]);
        }
        if (w(i12) < iW / 2) {
            return x(i12, objArr);
        }
        int length = objArr.length;
        if (i12 < (length >> 1) + (length >> 2)) {
            objArr = Arrays.copyOf(objArr, i12);
        }
        return new j0(i11, i10, i12, objArr, objArr2);
    }

    @Override // java.util.Collection, java.util.Set
    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if ((obj instanceof q) && y() && ((q) obj).y() && hashCode() != obj.hashCode()) {
            return false;
        }
        if (this == obj) {
            return true;
        }
        if (obj instanceof Set) {
            Set set = (Set) obj;
            try {
                if (size() == set.size() && containsAll(set)) {
                    return true;
                }
            } catch (ClassCastException | NullPointerException unused) {
            }
        }
        return false;
    }

    @Override // java.util.Collection, java.util.Set
    public int hashCode() {
        return k9.c.i0(this);
    }

    public boolean y() {
        return this instanceof j0;
    }
}
