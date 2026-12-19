package x7;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public abstract class a implements c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f25227e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object[] f25228h;

    public a(int i6) {
        this.f25227e = i6 != 0;
        try {
            this.f25228h = new Object[i6];
        } catch (NegativeArraySizeException unused) {
            throw new IllegalArgumentException("size < 0");
        }
    }

    @Override // x7.c
    public final String a() {
        String name = getClass().getName();
        return b(name.substring(name.lastIndexOf(46) + 1) + '{', true);
    }

    public final String b(String str, boolean z2) {
        Object[] objArr = this.f25228h;
        int length = objArr.length;
        StringBuffer stringBuffer = new StringBuffer((length * 10) + 10);
        if (str != null) {
            stringBuffer.append(str);
        }
        for (int i6 = 0; i6 < length; i6++) {
            if (i6 != 0) {
                stringBuffer.append(", ");
            }
            if (z2) {
                stringBuffer.append(((c) objArr[i6]).a());
            } else {
                stringBuffer.append(objArr[i6]);
            }
        }
        stringBuffer.append("}");
        return stringBuffer.toString();
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        return Arrays.equals(this.f25228h, ((a) obj).f25228h);
    }

    public final int hashCode() {
        return Arrays.hashCode(this.f25228h);
    }

    public final String toString() {
        String name = getClass().getName();
        return b(name.substring(name.lastIndexOf(46) + 1) + '{', false);
    }
}
