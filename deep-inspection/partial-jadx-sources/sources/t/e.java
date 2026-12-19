package t;

import cn.n;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import nm.m;
import y0.b1;

/* JADX INFO: loaded from: classes.dex */
public final class e implements Iterable, vm.a {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final e f22669k = new e(0, 0, 0, null);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f22670e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final long f22671h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f22672i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final int[] f22673j;

    public e(long j10, long j11, int i6, int[] iArr) {
        this.f22670e = j10;
        this.f22671h = j11;
        this.f22672i = i6;
        this.f22673j = iArr;
    }

    @Override // java.lang.Iterable
    public final Iterator iterator() {
        return new b1(4, new d(this, null)).iterator();
    }

    public final boolean s(int i6) {
        int[] iArr;
        int i10 = i6 - this.f22672i;
        if (i10 >= 0 && i10 < 64) {
            return (this.f22671h & (1 << i10)) != 0;
        }
        if (i10 >= 64 && i10 < 128) {
            return (this.f22670e & (1 << (i10 - 64))) != 0;
        }
        if (i10 <= 0 && (iArr = this.f22673j) != null) {
            return tm.a.a(iArr, i6) >= 0;
        }
        return false;
    }

    public final e t() {
        int i6;
        long j10;
        int i10 = this.f22672i;
        int i11 = 1 - i10;
        long j11 = this.f22671h;
        if (i11 < 0 || i11 >= 64) {
            long j12 = this.f22670e;
            if (i11 < 64 || i11 >= 128) {
                int[] iArr = this.f22673j;
                if (i11 < 128) {
                    if (iArr == null) {
                        return new e(j12, j11, i10, new int[]{1});
                    }
                    int iA = tm.a.a(iArr, 1);
                    if (iA < 0) {
                        int i12 = -(iA + 1);
                        int length = iArr.length + 1;
                        int[] iArr2 = new int[length];
                        System.arraycopy(iArr, 0, iArr2, 0, i12 + 0);
                        System.arraycopy(iArr, i12, iArr2, i12 + 1, (length - 1) - i12);
                        iArr2[i12] = 1;
                        return new e(this.f22670e, this.f22671h, this.f22672i, iArr2);
                    }
                } else if (!s(1)) {
                    int i13 = this.f22672i;
                    ArrayList arrayList = null;
                    long j13 = j12;
                    while (true) {
                        if (i13 >= 0) {
                            i6 = i13;
                            j10 = j11;
                            break;
                        }
                        if (j11 != 0) {
                            if (arrayList == null) {
                                arrayList = new ArrayList();
                                if (iArr != null) {
                                    for (int i14 : iArr) {
                                        arrayList.add(Integer.valueOf(i14));
                                    }
                                }
                            }
                            for (int i15 = 0; i15 < 64; i15++) {
                                if (((1 << i15) & j11) != 0) {
                                    arrayList.add(Integer.valueOf(i15 + i13));
                                }
                            }
                        }
                        if (j13 == 0) {
                            j10 = 0;
                            i6 = 0;
                            break;
                        }
                        i13 += 64;
                        j11 = j13;
                        j13 = 0;
                    }
                    int[] iArrV0 = arrayList != null ? m.V0(arrayList) : null;
                    return new e(j13, j10, i6, iArrV0 == null ? iArr : iArrV0).t();
                }
            } else {
                long j14 = 1 << (i11 - 64);
                if ((j12 & j14) == 0) {
                    return new e(j14 | j12, j11, i10, this.f22673j);
                }
            }
        } else {
            long j15 = 1 << i11;
            if ((j11 & j15) == 0) {
                return new e(this.f22670e, j11 | j15, i10, this.f22673j);
            }
        }
        return this;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append(super.toString());
        sb2.append(" [");
        ArrayList arrayList = new ArrayList(n.u0(this, 10));
        Iterator it = iterator();
        while (it.hasNext()) {
            arrayList.add(String.valueOf(((Number) it.next()).intValue()));
        }
        StringBuilder sb3 = new StringBuilder();
        sb3.append((CharSequence) "");
        int size = arrayList.size() - 1;
        if (size >= 0) {
            int i6 = 0;
            int i10 = 0;
            while (true) {
                int i11 = i6 + 1;
                Object obj = arrayList.get(i6);
                i10++;
                if (i10 > 1) {
                    sb3.append((CharSequence) ", ");
                }
                if (obj != null ? obj instanceof CharSequence : true) {
                    sb3.append((CharSequence) obj);
                } else if (obj instanceof Character) {
                    sb3.append(((Character) obj).charValue());
                } else {
                    sb3.append((CharSequence) String.valueOf(obj));
                }
                if (i11 > size) {
                    break;
                }
                i6 = i11;
            }
        }
        sb3.append((CharSequence) "");
        String string = sb3.toString();
        k.l(string, "fastJoinTo(StringBuilder(), separator, prefix, postfix, limit, truncated, transform)\n        .toString()");
        sb2.append(string);
        sb2.append(']');
        return sb2.toString();
    }
}
