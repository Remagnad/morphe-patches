package d8;

import u4.b1;

/* JADX INFO: loaded from: classes.dex */
public final class a extends zn.a {
    public static a A;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final b1 f8368y = new b1(25, 0);

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final int[] f8369z = {19968, 20770, 21654, 21991, 22823, 23578, 24109, 24859, 25584, 26052, 26824, 27575, 28031, 28721, 29504, 29980, 30751, 31544, 32051, 32903, 33660, 34119, 34784, 35518, 36085, 36927, 37608, 38326, 39192, 40179, 40868};

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final e8.b f8370x;

    public a(e8.b bVar) {
        this.f8370x = bVar;
    }

    @Override // zn.a
    public final f C(char c3) {
        int i6;
        String strValueOf = String.valueOf(c3);
        if (c3 < 256) {
            return new f(strValueOf, 1, strValueOf);
        }
        if (c3 < 19968 || c3 > 40868) {
            return new f(strValueOf, 4, strValueOf);
        }
        for (int i10 = 0; i10 < 31; i10++) {
            int[] iArr = f8369z;
            if (c3 >= iArr[i10]) {
                i6 = i10 + 1;
                if (c3 < iArr[i6]) {
                    android.support.v4.media.e.w(this.f8370x.e(i6));
                    return new f(strValueOf, 4, strValueOf);
                }
            }
        }
        i6 = -1;
        android.support.v4.media.e.w(this.f8370x.e(i6));
        return new f(strValueOf, 4, strValueOf);
    }
}
