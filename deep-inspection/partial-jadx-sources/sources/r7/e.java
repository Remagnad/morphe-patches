package r7;

import java.io.IOException;
import java.math.RoundingMode;
import java.util.Arrays;
import xn.s;

/* JADX INFO: loaded from: classes.dex */
public class e {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final c f21325c = new c("base64()", "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", '=');

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final c f21326d = new c("base64Url()", "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789-_", '=');

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f21327a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Character f21328b;

    static {
        new e("base32()", "ABCDEFGHIJKLMNOPQRSTUVWXYZ234567", '=');
        new e("base32Hex()", "0123456789ABCDEFGHIJKLMNOPQRSTUV", '=');
        new b(new a("base16()", "0123456789ABCDEF".toCharArray()));
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0022  */
    public e(a aVar, Character ch2) {
        boolean z2;
        aVar.getClass();
        this.f21327a = aVar;
        if (ch2 != null) {
            char cCharValue = ch2.charValue();
            byte[] bArr = aVar.f21322g;
            if (cCharValue < bArr.length && bArr[cCharValue] != -1) {
                z2 = false;
            } else {
                z2 = true;
            }
        } else {
            z2 = true;
        }
        if (!z2) {
            throw new IllegalArgumentException(k9.a.d0("Padding character %s was already in alphabet", ch2));
        }
        this.f21328b = ch2;
    }

    public final byte[] a(CharSequence charSequence) {
        try {
            CharSequence charSequenceF = f(charSequence);
            int length = (int) (((((long) this.f21327a.f21319d) * ((long) charSequenceF.length())) + 7) / 8);
            byte[] bArr = new byte[length];
            int iB = b(bArr, charSequenceF);
            if (iB == length) {
                return bArr;
            }
            byte[] bArr2 = new byte[iB];
            System.arraycopy(bArr, 0, bArr2, 0, iB);
            return bArr2;
        } catch (d e3) {
            throw new IllegalArgumentException(e3);
        }
    }

    public int b(byte[] bArr, CharSequence charSequence) throws d {
        int i6;
        int i10;
        CharSequence charSequenceF = f(charSequence);
        int length = charSequenceF.length();
        a aVar = this.f21327a;
        if (!aVar.f21323h[length % aVar.f21320e]) {
            throw new d("Invalid input length " + charSequenceF.length());
        }
        int i11 = 0;
        int i12 = 0;
        while (i11 < charSequenceF.length()) {
            long jA = 0;
            int i13 = 0;
            int i14 = 0;
            while (true) {
                i6 = aVar.f21319d;
                i10 = aVar.f21320e;
                if (i13 >= i10) {
                    break;
                }
                jA <<= i6;
                if (i11 + i13 < charSequenceF.length()) {
                    jA |= (long) aVar.a(charSequenceF.charAt(i14 + i11));
                    i14++;
                }
                i13++;
            }
            int i15 = aVar.f21321f;
            int i16 = (i15 * 8) - (i14 * i6);
            int i17 = (i15 - 1) * 8;
            while (i17 >= i16) {
                bArr[i12] = (byte) ((jA >>> i17) & 255);
                i17 -= 8;
                i12++;
            }
            i11 += i10;
        }
        return i12;
    }

    public final String c(byte[] bArr) {
        int length = bArr.length;
        s.j(0, length + 0, bArr.length);
        a aVar = this.f21327a;
        StringBuilder sb2 = new StringBuilder(k9.c.s(length, aVar.f21321f, RoundingMode.CEILING) * aVar.f21320e);
        try {
            e(sb2, bArr, length);
            return sb2.toString();
        } catch (IOException e3) {
            throw new AssertionError(e3);
        }
    }

    public final void d(StringBuilder sb2, byte[] bArr, int i6, int i10) {
        s.j(i6, i6 + i10, bArr.length);
        a aVar = this.f21327a;
        int i11 = 0;
        s.f(i10 <= aVar.f21321f);
        long j10 = 0;
        for (int i12 = 0; i12 < i10; i12++) {
            j10 = (j10 | ((long) (bArr[i6 + i12] & 255))) << 8;
        }
        int i13 = aVar.f21319d;
        int i14 = ((i10 + 1) * 8) - i13;
        while (i11 < i10 * 8) {
            sb2.append(aVar.f21317b[((int) (j10 >>> (i14 - i11))) & aVar.f21318c]);
            i11 += i13;
        }
        Character ch2 = this.f21328b;
        if (ch2 != null) {
            while (i11 < aVar.f21321f * 8) {
                sb2.append(ch2.charValue());
                i11 += i13;
            }
        }
    }

    public void e(StringBuilder sb2, byte[] bArr, int i6) {
        s.j(0, 0 + i6, bArr.length);
        int i10 = 0;
        while (i10 < i6) {
            a aVar = this.f21327a;
            d(sb2, bArr, 0 + i10, Math.min(aVar.f21321f, i6 - i10));
            i10 += aVar.f21321f;
        }
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof e)) {
            return false;
        }
        e eVar = (e) obj;
        return this.f21327a.equals(eVar.f21327a) && k9.a.x(this.f21328b, eVar.f21328b);
    }

    public final CharSequence f(CharSequence charSequence) {
        charSequence.getClass();
        Character ch2 = this.f21328b;
        if (ch2 == null) {
            return charSequence;
        }
        char cCharValue = ch2.charValue();
        int length = charSequence.length() - 1;
        while (length >= 0 && charSequence.charAt(length) == cCharValue) {
            length--;
        }
        return charSequence.subSequence(0, length + 1);
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f21328b}) ^ this.f21327a.hashCode();
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("BaseEncoding.");
        a aVar = this.f21327a;
        sb2.append(aVar.f21316a);
        if (8 % aVar.f21319d != 0) {
            Character ch2 = this.f21328b;
            if (ch2 == null) {
                sb2.append(".omitPadding()");
            } else {
                sb2.append(".withPadChar('");
                sb2.append(ch2);
                sb2.append("')");
            }
        }
        return sb2.toString();
    }

    public e(String str, String str2, Character ch2) {
        this(new a(str, str2.toCharArray()), ch2);
    }
}
