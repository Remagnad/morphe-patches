package r7;

import java.math.RoundingMode;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f21316a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final char[] f21317b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f21318c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f21319d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f21320e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f21321f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final byte[] f21322g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean[] f21323h;

    public a(String str, char[] cArr) {
        this.f21316a = str;
        cArr.getClass();
        this.f21317b = cArr;
        try {
            int iR0 = k9.c.r0(cArr.length, RoundingMode.UNNECESSARY);
            this.f21319d = iR0;
            int iMin = Math.min(8, Integer.lowestOneBit(iR0));
            try {
                this.f21320e = 8 / iMin;
                this.f21321f = iR0 / iMin;
                this.f21318c = cArr.length - 1;
                byte[] bArr = new byte[128];
                Arrays.fill(bArr, (byte) -1);
                for (int i6 = 0; i6 < cArr.length; i6++) {
                    char c3 = cArr[i6];
                    if (!(c3 < 128)) {
                        throw new IllegalArgumentException(k9.a.d0("Non-ASCII character: %s", Character.valueOf(c3)));
                    }
                    if (!(bArr[c3] == -1)) {
                        throw new IllegalArgumentException(k9.a.d0("Duplicate character: %s", Character.valueOf(c3)));
                    }
                    bArr[c3] = (byte) i6;
                }
                this.f21322g = bArr;
                boolean[] zArr = new boolean[this.f21320e];
                for (int i10 = 0; i10 < this.f21321f; i10++) {
                    zArr[k9.c.s(i10 * 8, this.f21319d, RoundingMode.CEILING)] = true;
                }
                this.f21323h = zArr;
            } catch (ArithmeticException e3) {
                throw new IllegalArgumentException("Illegal alphabet ".concat(new String(cArr)), e3);
            }
        } catch (ArithmeticException e10) {
            throw new IllegalArgumentException("Illegal alphabet length " + cArr.length, e10);
        }
    }

    public final int a(char c3) throws d {
        if (c3 > 127) {
            throw new d("Unrecognized character: 0x" + Integer.toHexString(c3));
        }
        byte b3 = this.f21322g[c3];
        if (b3 != -1) {
            return b3;
        }
        if (c3 <= ' ' || c3 == 127) {
            throw new d("Unrecognized character: 0x" + Integer.toHexString(c3));
        }
        throw new d("Unrecognized character: " + c3);
    }

    public final boolean equals(Object obj) {
        if (obj instanceof a) {
            return Arrays.equals(this.f21317b, ((a) obj).f21317b);
        }
        return false;
    }

    public final int hashCode() {
        return Arrays.hashCode(this.f21317b);
    }

    public final String toString() {
        return this.f21316a;
    }
}
