package j5;

/* JADX INFO: loaded from: classes.dex */
public abstract class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f14837a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f14838b;

    public abstract String a();

    public final boolean b() {
        return this.f14837a == 1;
    }

    public final boolean c() {
        return this.f14837a == 2;
    }

    public final boolean d() {
        return this.f14837a == 0;
    }

    public final String e() {
        int i6 = this.f14837a;
        if (i6 == 0) {
            return "root";
        }
        if (i6 != 1) {
            return i6 != 2 ? "?" : "Object";
        }
        return "Array";
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder(64);
        int i6 = this.f14837a;
        if (i6 != 0) {
            if (i6 != 1) {
                sb2.append('{');
                String strA = a();
                if (strA != null) {
                    sb2.append('\"');
                    int[] iArr = m5.b.f17444h;
                    int length = iArr.length;
                    int length2 = strA.length();
                    for (int i10 = 0; i10 < length2; i10++) {
                        char cCharAt = strA.charAt(i10);
                        if (cCharAt >= length || iArr[cCharAt] == 0) {
                            sb2.append(cCharAt);
                        } else {
                            sb2.append('\\');
                            int i11 = iArr[cCharAt];
                            if (i11 < 0) {
                                sb2.append("u00");
                                char[] cArr = m5.b.f17437a;
                                sb2.append(cArr[cCharAt >> 4]);
                                sb2.append(cArr[cCharAt & 15]);
                            } else {
                                sb2.append((char) i11);
                            }
                        }
                    }
                    sb2.append('\"');
                } else {
                    sb2.append('?');
                }
                sb2.append('}');
            } else {
                sb2.append('[');
                int i12 = this.f14838b;
                sb2.append(i12 >= 0 ? i12 : 0);
                sb2.append(']');
            }
        } else {
            sb2.append("/");
        }
        return sb2.toString();
    }
}
