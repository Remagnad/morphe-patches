package r7;

import com.honeyspace.transition.data.AppTransitionParams;
import xn.s;

/* JADX INFO: loaded from: classes.dex */
public final class b extends e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final char[] f21324e;

    public b(a aVar) {
        super(aVar, null);
        this.f21324e = new char[AppTransitionParams.TransitionParams.FLAG_ALPHA];
        char[] cArr = aVar.f21317b;
        s.f(cArr.length == 16);
        for (int i6 = 0; i6 < 256; i6++) {
            char[] cArr2 = this.f21324e;
            cArr2[i6] = cArr[i6 >>> 4];
            cArr2[i6 | 256] = cArr[i6 & 15];
        }
    }

    @Override // r7.e
    public final int b(byte[] bArr, CharSequence charSequence) throws d {
        if (charSequence.length() % 2 == 1) {
            throw new d("Invalid input length " + charSequence.length());
        }
        int i6 = 0;
        int i10 = 0;
        while (i6 < charSequence.length()) {
            char cCharAt = charSequence.charAt(i6);
            a aVar = this.f21327a;
            bArr[i10] = (byte) ((aVar.a(cCharAt) << 4) | aVar.a(charSequence.charAt(i6 + 1)));
            i6 += 2;
            i10++;
        }
        return i10;
    }

    @Override // r7.e
    public final void e(StringBuilder sb2, byte[] bArr, int i6) {
        s.j(0, 0 + i6, bArr.length);
        for (int i10 = 0; i10 < i6; i10++) {
            int i11 = bArr[0 + i10] & 255;
            char[] cArr = this.f21324e;
            sb2.append(cArr[i11]);
            sb2.append(cArr[i11 | 256]);
        }
    }
}
