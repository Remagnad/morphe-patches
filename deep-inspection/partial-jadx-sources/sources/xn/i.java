package xn;

import com.honeyspace.common.constants.ParserConstants;
import java.io.Serializable;
import java.io.UnsupportedEncodingException;
import java.nio.charset.Charset;
import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public class i implements Serializable, Comparable {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final char[] f25771j = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9', 'a', 'b', 'c', 'd', 'e', 'f'};

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final i f25772k = g(new byte[0]);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final byte[] f25773e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public transient int f25774h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public transient String f25775i;

    public i(byte[] bArr) {
        this.f25773e = bArr;
    }

    public static i b(String str) {
        if (str.length() % 2 != 0) {
            throw new IllegalArgumentException("Unexpected hex string: ".concat(str));
        }
        int length = str.length() / 2;
        byte[] bArr = new byte[length];
        for (int i6 = 0; i6 < length; i6++) {
            int i10 = i6 * 2;
            bArr[i6] = (byte) (c(str.charAt(i10 + 1)) + (c(str.charAt(i10)) << 4));
        }
        return g(bArr);
    }

    public static int c(char c3) {
        if (c3 >= '0' && c3 <= '9') {
            return c3 - '0';
        }
        char c7 = 'a';
        if (c3 < 'a' || c3 > 'f') {
            c7 = 'A';
            if (c3 < 'A' || c3 > 'F') {
                throw new IllegalArgumentException("Unexpected hex digit: " + c3);
            }
        }
        return (c3 - c7) + 10;
    }

    public static i d(String str) {
        if (str == null) {
            throw new IllegalArgumentException("s == null");
        }
        i iVar = new i(str.getBytes(y.f25819a));
        iVar.f25775i = str;
        return iVar;
    }

    public static i g(byte... bArr) {
        if (bArr != null) {
            return new i((byte[]) bArr.clone());
        }
        throw new IllegalArgumentException("data == null");
    }

    public String a() {
        byte[] bArr = k9.c.f16218s;
        byte[] bArr2 = this.f25773e;
        byte[] bArr3 = new byte[((bArr2.length + 2) / 3) * 4];
        int length = bArr2.length - (bArr2.length % 3);
        int i6 = 0;
        for (int i10 = 0; i10 < length; i10 += 3) {
            int i11 = i6 + 1;
            bArr3[i6] = bArr[(bArr2[i10] & 255) >> 2];
            int i12 = i11 + 1;
            int i13 = i10 + 1;
            bArr3[i11] = bArr[((bArr2[i10] & 3) << 4) | ((bArr2[i13] & 255) >> 4)];
            int i14 = i12 + 1;
            int i15 = (bArr2[i13] & 15) << 2;
            int i16 = i10 + 2;
            bArr3[i12] = bArr[i15 | ((bArr2[i16] & 255) >> 6)];
            i6 = i14 + 1;
            bArr3[i14] = bArr[bArr2[i16] & 63];
        }
        int length2 = bArr2.length % 3;
        if (length2 == 1) {
            int i17 = i6 + 1;
            bArr3[i6] = bArr[(bArr2[length] & 255) >> 2];
            int i18 = i17 + 1;
            bArr3[i17] = bArr[(bArr2[length] & 3) << 4];
            bArr3[i18] = 61;
            bArr3[i18 + 1] = 61;
        } else if (length2 == 2) {
            int i19 = i6 + 1;
            bArr3[i6] = bArr[(bArr2[length] & 255) >> 2];
            int i20 = i19 + 1;
            int i21 = (bArr2[length] & 3) << 4;
            int i22 = length + 1;
            bArr3[i19] = bArr[((bArr2[i22] & 255) >> 4) | i21];
            bArr3[i20] = bArr[(bArr2[i22] & 15) << 2];
            bArr3[i20 + 1] = 61;
        }
        try {
            return new String(bArr3, "US-ASCII");
        } catch (UnsupportedEncodingException e3) {
            throw new AssertionError(e3);
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:13:0x002e, code lost:
    
        if (r0 < r1) goto L9;
     */
    /* JADX WARN: Code restructure failed: missing block: B:15:0x0031, code lost:
    
        return -1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:18:?, code lost:
    
        return 1;
     */
    /* JADX WARN: Code restructure failed: missing block: B:8:0x0025, code lost:
    
        if (r7 < r8) goto L9;
     */
    @Override // java.lang.Comparable
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final int compareTo(Object obj) {
        i iVar = (i) obj;
        int iJ = j();
        int iJ2 = iVar.j();
        int iMin = Math.min(iJ, iJ2);
        for (int i6 = 0; i6 < iMin; i6++) {
            int iE = e(i6) & 255;
            int iE2 = iVar.e(i6) & 255;
            if (iE == iE2) {
            }
        }
        if (iJ == iJ2) {
            return 0;
        }
    }

    public byte e(int i6) {
        return this.f25773e[i6];
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj instanceof i) {
            i iVar = (i) obj;
            int iJ = iVar.j();
            byte[] bArr = this.f25773e;
            if (iJ == bArr.length && iVar.h(0, 0, bArr.length, bArr)) {
                return true;
            }
        }
        return false;
    }

    public String f() {
        byte[] bArr = this.f25773e;
        char[] cArr = new char[bArr.length * 2];
        int i6 = 0;
        for (byte b3 : bArr) {
            int i10 = i6 + 1;
            char[] cArr2 = f25771j;
            cArr[i6] = cArr2[(b3 >> 4) & 15];
            i6 = i10 + 1;
            cArr[i10] = cArr2[b3 & 15];
        }
        return new String(cArr);
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0027  */
    /* JADX WARN: Code duplicated, block: B:26:? A[RETURN, SYNTHETIC] */
    public boolean h(int i6, int i10, int i11, byte[] bArr) {
        boolean z2;
        if (i6 < 0) {
            return false;
        }
        byte[] bArr2 = this.f25773e;
        if (i6 > bArr2.length - i11 || i10 < 0 || i10 > bArr.length - i11) {
            return false;
        }
        Charset charset = y.f25819a;
        for (int i12 = 0; i12 < i11; i12++) {
            if (bArr2[i12 + i6] != bArr[i12 + i10]) {
                z2 = false;
                if (z2) {
                    return true;
                }
                return false;
            }
        }
        z2 = true;
        if (z2) {
            return true;
        }
        return false;
    }

    public int hashCode() {
        int i6 = this.f25774h;
        if (i6 != 0) {
            return i6;
        }
        int iHashCode = Arrays.hashCode(this.f25773e);
        this.f25774h = iHashCode;
        return iHashCode;
    }

    public boolean i(i iVar, int i6) {
        return iVar.h(0, 0, i6, this.f25773e);
    }

    public int j() {
        return this.f25773e.length;
    }

    public i k() {
        byte[] bArr = this.f25773e;
        if (64 > bArr.length) {
            throw new IllegalArgumentException(com.honeyspace.ui.common.parser.a.l(new StringBuilder("endIndex > length("), bArr.length, ")"));
        }
        if (64 == bArr.length) {
            return this;
        }
        byte[] bArr2 = new byte[64];
        System.arraycopy(bArr, 0, bArr2, 0, 64);
        return new i(bArr2);
    }

    public i l() {
        int i6 = 0;
        while (true) {
            byte[] bArr = this.f25773e;
            if (i6 >= bArr.length) {
                return this;
            }
            byte b3 = bArr[i6];
            if (b3 >= 65 && b3 <= 90) {
                byte[] bArr2 = (byte[]) bArr.clone();
                bArr2[i6] = (byte) (b3 + 32);
                for (int i10 = i6 + 1; i10 < bArr2.length; i10++) {
                    byte b10 = bArr2[i10];
                    if (b10 >= 65 && b10 <= 90) {
                        bArr2[i10] = (byte) (b10 + 32);
                    }
                }
                return new i(bArr2);
            }
            i6++;
        }
    }

    public String m() {
        String str = this.f25775i;
        if (str != null) {
            return str;
        }
        String str2 = new String(this.f25773e, y.f25819a);
        this.f25775i = str2;
        return str2;
    }

    public void n(f fVar) {
        byte[] bArr = this.f25773e;
        fVar.j0(bArr, 0, bArr.length);
    }

    public String toString() {
        byte[] bArr = this.f25773e;
        if (bArr.length == 0) {
            return "[size=0]";
        }
        String strM = m();
        int length = strM.length();
        int length2 = 0;
        int i6 = 0;
        while (true) {
            if (length2 >= length) {
                length2 = strM.length();
                break;
            }
            if (i6 != 64) {
                int iCodePointAt = strM.codePointAt(length2);
                if ((Character.isISOControl(iCodePointAt) && iCodePointAt != 10 && iCodePointAt != 13) || iCodePointAt == 65533) {
                    length2 = -1;
                    break;
                }
                i6++;
                length2 += Character.charCount(iCodePointAt);
            } else {
                break;
            }
        }
        if (length2 != -1) {
            String strReplace = strM.substring(0, length2).replace("\\", "\\\\").replace(ParserConstants.NEW_LINE, "\\n").replace("\r", "\\r");
            if (length2 >= strM.length()) {
                return android.support.v4.media.e.r("[text=", strReplace, "]");
            }
            return "[size=" + bArr.length + " text=" + strReplace + "…]";
        }
        if (bArr.length <= 64) {
            return "[hex=" + f() + "]";
        }
        return "[size=" + bArr.length + " hex=" + k().f() + "…]";
    }
}
