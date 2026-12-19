package r7;

import com.samsung.android.sdk.cover.ScoverState;
import xn.s;

/* JADX INFO: loaded from: classes.dex */
public final class c extends e {
    public c(String str, String str2, Character ch2) {
        this(new a(str, str2.toCharArray()), ch2);
    }

    @Override // r7.e
    public final int b(byte[] bArr, CharSequence charSequence) throws d {
        CharSequence charSequenceF = f(charSequence);
        int length = charSequenceF.length();
        a aVar = this.f21327a;
        if (!aVar.f21323h[length % aVar.f21320e]) {
            throw new d("Invalid input length " + charSequenceF.length());
        }
        int i6 = 0;
        int i10 = 0;
        while (i6 < charSequenceF.length()) {
            int i11 = i6 + 1;
            int i12 = i11 + 1;
            int iA = (aVar.a(charSequenceF.charAt(i6)) << 18) | (aVar.a(charSequenceF.charAt(i11)) << 12);
            int i13 = i10 + 1;
            bArr[i10] = (byte) (iA >>> 16);
            if (i12 < charSequenceF.length()) {
                int i14 = i12 + 1;
                int iA2 = iA | (aVar.a(charSequenceF.charAt(i12)) << 6);
                int i15 = i13 + 1;
                bArr[i13] = (byte) ((iA2 >>> 8) & ScoverState.TYPE_NFC_SMART_COVER);
                if (i14 < charSequenceF.length()) {
                    int i16 = i14 + 1;
                    int iA3 = iA2 | aVar.a(charSequenceF.charAt(i14));
                    i10 = i15 + 1;
                    bArr[i15] = (byte) (iA3 & ScoverState.TYPE_NFC_SMART_COVER);
                    i6 = i16;
                } else {
                    i6 = i14;
                    i10 = i15;
                }
            } else {
                i10 = i13;
                i6 = i12;
            }
        }
        return i10;
    }

    @Override // r7.e
    public final void e(StringBuilder sb2, byte[] bArr, int i6) {
        int i10 = 0;
        int i11 = 0 + i6;
        s.j(0, i11, bArr.length);
        while (i6 >= 3) {
            int i12 = i10 + 1;
            int i13 = i12 + 1;
            int i14 = ((bArr[i10] & 255) << 16) | ((bArr[i12] & 255) << 8) | (bArr[i13] & 255);
            a aVar = this.f21327a;
            sb2.append(aVar.f21317b[i14 >>> 18]);
            char[] cArr = aVar.f21317b;
            sb2.append(cArr[(i14 >>> 12) & 63]);
            sb2.append(cArr[(i14 >>> 6) & 63]);
            sb2.append(cArr[i14 & 63]);
            i6 -= 3;
            i10 = i13 + 1;
        }
        if (i10 < i11) {
            d(sb2, bArr, i10, i11 - i10);
        }
    }

    public final e g(a aVar) {
        return new c(aVar, null);
    }

    public c(a aVar, Character ch2) {
        super(aVar, ch2);
        s.f(aVar.f21317b.length == 64);
    }
}
