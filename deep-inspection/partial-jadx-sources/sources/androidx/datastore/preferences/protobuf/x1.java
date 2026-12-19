package androidx.datastore.preferences.protobuf;

import com.android.systemui.shared.system.QuickStepContract;

/* JADX INFO: loaded from: classes.dex */
public abstract class x1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final v1 f1893a;

    static {
        f1893a = (!(u1.f1880f && u1.f1879e) || d.a()) ? new v1(0) : new v1(1);
    }

    public static int a(byte[] bArr, int i6, int i10) {
        byte b3 = bArr[i6 - 1];
        int i11 = i10 - i6;
        if (i11 == 0) {
            if (b3 > -12) {
                b3 = -1;
            }
            return b3;
        }
        if (i11 == 1) {
            return c(b3, bArr[i6]);
        }
        if (i11 == 2) {
            return d(b3, bArr[i6], bArr[i6 + 1]);
        }
        throw new AssertionError();
    }

    public static int b(CharSequence charSequence) {
        int length = charSequence.length();
        int i6 = 0;
        int i10 = 0;
        while (i10 < length && charSequence.charAt(i10) < 128) {
            i10++;
        }
        int i11 = length;
        while (i10 < length) {
            char cCharAt = charSequence.charAt(i10);
            if (cCharAt >= 2048) {
                int length2 = charSequence.length();
                while (i10 < length2) {
                    char cCharAt2 = charSequence.charAt(i10);
                    if (cCharAt2 < 2048) {
                        i6 += (127 - cCharAt2) >>> 31;
                    } else {
                        i6 += 2;
                        if (55296 <= cCharAt2 && cCharAt2 <= 57343) {
                            if (Character.codePointAt(charSequence, i10) < 65536) {
                                throw new w1(i10, length2);
                            }
                            i10++;
                        }
                    }
                    i10++;
                }
                i11 += i6;
                break;
            }
            i11 += (127 - cCharAt) >>> 31;
            i10++;
        }
        if (i11 >= length) {
            return i11;
        }
        throw new IllegalArgumentException("UTF-8 length does not fit in int: " + (((long) i11) + QuickStepContract.SYSUI_STATE_GAME_TOOLS_SHOWING));
    }

    public static int c(int i6, int i10) {
        if (i6 > -12 || i10 > -65) {
            return -1;
        }
        return i6 ^ (i10 << 8);
    }

    public static int d(int i6, int i10, int i11) {
        if (i6 > -12 || i10 > -65 || i11 > -65) {
            return -1;
        }
        return (i6 ^ (i10 << 8)) ^ (i11 << 16);
    }
}
