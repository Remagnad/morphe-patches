package androidx.datastore.preferences.protobuf;

import androidx.appcompat.widget.b3;
import com.honeyspace.transition.data.AppTransitionParams;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.nio.charset.Charset;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class j extends k {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final InputStream f1793e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final byte[] f1794f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f1795g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f1796h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f1797i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f1798j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f1799k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f1800l = Integer.MAX_VALUE;

    public j(FileInputStream fileInputStream) {
        Charset charset = b0.f1730a;
        this.f1793e = fileInputStream;
        this.f1794f = new byte[AppTransitionParams.TransitionParams.FLAG_SCALE];
        this.f1795g = 0;
        this.f1797i = 0;
        this.f1799k = 0;
    }

    public final ArrayList A(int i6) throws IOException {
        ArrayList arrayList = new ArrayList();
        while (i6 > 0) {
            int iMin = Math.min(i6, AppTransitionParams.TransitionParams.FLAG_SCALE);
            byte[] bArr = new byte[iMin];
            int i10 = 0;
            while (i10 < iMin) {
                int i11 = this.f1793e.read(bArr, i10, iMin - i10);
                if (i11 == -1) {
                    throw d0.f();
                }
                this.f1799k += i11;
                i10 += i11;
            }
            i6 -= iMin;
            arrayList.add(bArr);
        }
        return arrayList;
    }

    public final int B() throws d0 {
        int i6 = this.f1797i;
        if (this.f1795g - i6 < 4) {
            H(4);
            i6 = this.f1797i;
        }
        this.f1797i = i6 + 4;
        byte[] bArr = this.f1794f;
        return ((bArr[i6 + 3] & 255) << 24) | (bArr[i6] & 255) | ((bArr[i6 + 1] & 255) << 8) | ((bArr[i6 + 2] & 255) << 16);
    }

    public final long C() throws d0 {
        int i6 = this.f1797i;
        if (this.f1795g - i6 < 8) {
            H(8);
            i6 = this.f1797i;
        }
        this.f1797i = i6 + 8;
        byte[] bArr = this.f1794f;
        return ((((long) bArr[i6 + 1]) & 255) << 8) | (((long) bArr[i6]) & 255) | ((((long) bArr[i6 + 2]) & 255) << 16) | ((((long) bArr[i6 + 3]) & 255) << 24) | ((((long) bArr[i6 + 4]) & 255) << 32) | ((((long) bArr[i6 + 5]) & 255) << 40) | ((((long) bArr[i6 + 6]) & 255) << 48) | ((((long) bArr[i6 + 7]) & 255) << 56);
    }

    /* JADX WARN: Code restructure failed: missing block: B:33:0x0068, code lost:
    
        if (r3[r2] < 0) goto L34;
     */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final int D() {
        int i6;
        int i10 = this.f1797i;
        int i11 = this.f1795g;
        if (i11 != i10) {
            int i12 = i10 + 1;
            byte[] bArr = this.f1794f;
            byte b3 = bArr[i10];
            if (b3 >= 0) {
                this.f1797i = i12;
                return b3;
            }
            if (i11 - i12 >= 9) {
                int i13 = i12 + 1;
                int i14 = b3 ^ (bArr[i12] << 7);
                if (i14 < 0) {
                    i6 = i14 ^ (-128);
                } else {
                    int i15 = i13 + 1;
                    int i16 = i14 ^ (bArr[i13] << 14);
                    if (i16 >= 0) {
                        i6 = i16 ^ 16256;
                    } else {
                        i13 = i15 + 1;
                        int i17 = i16 ^ (bArr[i15] << 21);
                        if (i17 < 0) {
                            i6 = i17 ^ (-2080896);
                        } else {
                            i15 = i13 + 1;
                            byte b10 = bArr[i13];
                            i6 = (i17 ^ (b10 << 28)) ^ 266354560;
                            if (b10 < 0) {
                                i13 = i15 + 1;
                                if (bArr[i15] < 0) {
                                    i15 = i13 + 1;
                                    if (bArr[i13] < 0) {
                                        i13 = i15 + 1;
                                        if (bArr[i15] < 0) {
                                            i15 = i13 + 1;
                                            if (bArr[i13] < 0) {
                                                i13 = i15 + 1;
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                    i13 = i15;
                }
                this.f1797i = i13;
                return i6;
            }
        }
        return (int) F();
    }

    public final long E() {
        long j10;
        long j11;
        long j12;
        int i6;
        int i10 = this.f1797i;
        int i11 = this.f1795g;
        if (i11 != i10) {
            int i12 = i10 + 1;
            byte[] bArr = this.f1794f;
            byte b3 = bArr[i10];
            if (b3 >= 0) {
                this.f1797i = i12;
                return b3;
            }
            if (i11 - i12 >= 9) {
                int i13 = i12 + 1;
                int i14 = b3 ^ (bArr[i12] << 7);
                if (i14 >= 0) {
                    int i15 = i13 + 1;
                    int i16 = i14 ^ (bArr[i13] << 14);
                    if (i16 < 0) {
                        i13 = i15 + 1;
                        int i17 = i16 ^ (bArr[i15] << 21);
                        if (i17 < 0) {
                            i6 = i17 ^ (-2080896);
                        } else {
                            long j13 = i17;
                            int i18 = i13 + 1;
                            long j14 = (((long) bArr[i13]) << 28) ^ j13;
                            if (j14 >= 0) {
                                j11 = j14 ^ 266354560;
                                i13 = i18;
                            } else {
                                int i19 = i18 + 1;
                                long j15 = j14 ^ (((long) bArr[i18]) << 35);
                                if (j15 < 0) {
                                    j12 = -34093383808L;
                                } else {
                                    i15 = i19 + 1;
                                    long j16 = j15 ^ (((long) bArr[i19]) << 42);
                                    if (j16 >= 0) {
                                        j10 = j16 ^ 4363953127296L;
                                    } else {
                                        i19 = i15 + 1;
                                        j15 = j16 ^ (((long) bArr[i15]) << 49);
                                        if (j15 < 0) {
                                            j12 = -558586000294016L;
                                        } else {
                                            i15 = i19 + 1;
                                            j10 = (j15 ^ (((long) bArr[i19]) << 56)) ^ 71499008037633920L;
                                            if (j10 < 0) {
                                                i19 = i15 + 1;
                                                if (bArr[i15] >= 0) {
                                                    j11 = j10;
                                                }
                                            }
                                        }
                                        i13 = i19;
                                    }
                                }
                                j11 = j12 ^ j15;
                                i13 = i19;
                            }
                        }
                        this.f1797i = i13;
                        return j11;
                    }
                    j10 = i16 ^ 16256;
                    i13 = i15;
                    j11 = j10;
                    this.f1797i = i13;
                    return j11;
                }
                i6 = i14 ^ (-128);
                j11 = i6;
                this.f1797i = i13;
                return j11;
            }
        }
        return F();
    }

    public final long F() throws d0 {
        long j10 = 0;
        for (int i6 = 0; i6 < 64; i6 += 7) {
            if (this.f1797i == this.f1795g) {
                H(1);
            }
            int i10 = this.f1797i;
            this.f1797i = i10 + 1;
            byte b3 = this.f1794f[i10];
            j10 |= ((long) (b3 & 127)) << i6;
            if ((b3 & 128) == 0) {
                return j10;
            }
        }
        throw d0.c();
    }

    public final void G() {
        int i6 = this.f1795g + this.f1796h;
        this.f1795g = i6;
        int i10 = this.f1799k + i6;
        int i11 = this.f1800l;
        if (i10 <= i11) {
            this.f1796h = 0;
            return;
        }
        int i12 = i10 - i11;
        this.f1796h = i12;
        this.f1795g = i6 - i12;
    }

    public final void H(int i6) throws d0 {
        if (J(i6)) {
            return;
        }
        if (i6 <= (this.f1809c - this.f1799k) - this.f1797i) {
            throw d0.f();
        }
        throw new d0("Protocol message was too large.  May be malicious.  Use CodedInputStream.setSizeLimit() to increase the size limit.");
    }

    public final void I(int i6) throws d0 {
        int i10 = this.f1795g;
        int i11 = this.f1797i;
        if (i6 <= i10 - i11 && i6 >= 0) {
            this.f1797i = i11 + i6;
            return;
        }
        InputStream inputStream = this.f1793e;
        if (i6 < 0) {
            throw d0.d();
        }
        int i12 = this.f1799k;
        int i13 = i12 + i11;
        int i14 = i13 + i6;
        int i15 = this.f1800l;
        if (i14 > i15) {
            I((i15 - i12) - i11);
            throw d0.f();
        }
        this.f1799k = i13;
        int i16 = i10 - i11;
        this.f1795g = 0;
        this.f1797i = 0;
        while (i16 < i6) {
            long j10 = i6 - i16;
            try {
                long jSkip = inputStream.skip(j10);
                if (jSkip < 0 || jSkip > j10) {
                    throw new IllegalStateException(inputStream.getClass() + "#skip returned invalid result: " + jSkip + "\nThe InputStream implementation is buggy.");
                }
                if (jSkip == 0) {
                    break;
                } else {
                    i16 += (int) jSkip;
                }
            } catch (Throwable th2) {
                this.f1799k += i16;
                G();
                throw th2;
            }
        }
        this.f1799k += i16;
        G();
        if (i16 >= i6) {
            return;
        }
        int i17 = this.f1795g;
        int i18 = i17 - this.f1797i;
        this.f1797i = i17;
        H(1);
        while (true) {
            int i19 = i6 - i18;
            int i20 = this.f1795g;
            if (i19 <= i20) {
                this.f1797i = i19;
                return;
            } else {
                i18 += i20;
                this.f1797i = i20;
                H(1);
            }
        }
    }

    public final boolean J(int i6) throws IOException {
        int i10 = this.f1797i;
        int i11 = i10 + i6;
        int i12 = this.f1795g;
        if (i11 <= i12) {
            throw new IllegalStateException(b3.d("refillBuffer() called when ", i6, " bytes were already available in buffer"));
        }
        int i13 = this.f1799k;
        int i14 = this.f1809c;
        if (i6 > (i14 - i13) - i10 || i13 + i10 + i6 > this.f1800l) {
            return false;
        }
        byte[] bArr = this.f1794f;
        if (i10 > 0) {
            if (i12 > i10) {
                System.arraycopy(bArr, i10, bArr, 0, i12 - i10);
            }
            this.f1799k += i10;
            this.f1795g -= i10;
            this.f1797i = 0;
        }
        int i15 = this.f1795g;
        int iMin = Math.min(bArr.length - i15, (i14 - this.f1799k) - i15);
        InputStream inputStream = this.f1793e;
        int i16 = inputStream.read(bArr, i15, iMin);
        if (i16 == 0 || i16 < -1 || i16 > bArr.length) {
            throw new IllegalStateException(inputStream.getClass() + "#read(byte[]) returned invalid result: " + i16 + "\nThe InputStream implementation is buggy.");
        }
        if (i16 <= 0) {
            return false;
        }
        this.f1795g += i16;
        G();
        if (this.f1795g >= i6) {
            return true;
        }
        return J(i6);
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final void a(int i6) throws d0 {
        if (this.f1798j != i6) {
            throw new d0("Protocol message end-group tag did not match expected tag.");
        }
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final int b() {
        return this.f1799k + this.f1797i;
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final boolean c() {
        return this.f1797i == this.f1795g && !J(1);
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final void d(int i6) {
        this.f1800l = i6;
        G();
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final int e(int i6) throws d0 {
        if (i6 < 0) {
            throw d0.d();
        }
        int i10 = this.f1799k + this.f1797i + i6;
        int i11 = this.f1800l;
        if (i10 > i11) {
            throw d0.f();
        }
        this.f1800l = i10;
        G();
        return i11;
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final boolean f() {
        return E() != 0;
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final i g() throws IOException {
        int iD = D();
        int i6 = this.f1795g;
        int i10 = this.f1797i;
        int i11 = i6 - i10;
        byte[] bArr = this.f1794f;
        if (iD <= i11 && iD > 0) {
            i iVarU = h.u(bArr, i10, iD);
            this.f1797i += iD;
            return iVarU;
        }
        if (iD == 0) {
            return h.f1785h;
        }
        byte[] bArrZ = z(iD);
        if (bArrZ != null) {
            return h.u(bArrZ, 0, bArrZ.length);
        }
        int i12 = this.f1797i;
        int i13 = this.f1795g;
        int length = i13 - i12;
        this.f1799k += i13;
        this.f1797i = 0;
        this.f1795g = 0;
        ArrayList<byte[]> arrayListA = A(iD - length);
        byte[] bArr2 = new byte[iD];
        System.arraycopy(bArr, i12, bArr2, 0, length);
        for (byte[] bArr3 : arrayListA) {
            System.arraycopy(bArr3, 0, bArr2, length, bArr3.length);
            length += bArr3.length;
        }
        i iVar = h.f1785h;
        return new i(bArr2);
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final double h() {
        return Double.longBitsToDouble(C());
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final int i() {
        return D();
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final int j() {
        return B();
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final long k() {
        return C();
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final float l() {
        return Float.intBitsToFloat(B());
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final int m() {
        return D();
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final long n() {
        return E();
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final int o() {
        return B();
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final long p() {
        return C();
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final int q() {
        int iD = D();
        return (-(iD & 1)) ^ (iD >>> 1);
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final long r() {
        long jE = E();
        return (-(jE & 1)) ^ (jE >>> 1);
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final String s() throws d0 {
        int iD = D();
        byte[] bArr = this.f1794f;
        if (iD > 0) {
            int i6 = this.f1795g;
            int i10 = this.f1797i;
            if (iD <= i6 - i10) {
                String str = new String(bArr, i10, iD, b0.f1730a);
                this.f1797i += iD;
                return str;
            }
        }
        if (iD == 0) {
            return "";
        }
        if (iD > this.f1795g) {
            return new String(y(iD), b0.f1730a);
        }
        H(iD);
        String str2 = new String(bArr, this.f1797i, iD, b0.f1730a);
        this.f1797i += iD;
        return str2;
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final String t() throws IOException {
        int iD = D();
        int i6 = this.f1797i;
        int i10 = this.f1795g;
        int i11 = i10 - i6;
        byte[] bArrY = this.f1794f;
        if (iD <= i11 && iD > 0) {
            this.f1797i = i6 + iD;
        } else {
            if (iD == 0) {
                return "";
            }
            i6 = 0;
            if (iD <= i10) {
                H(iD);
                this.f1797i = iD + 0;
            } else {
                bArrY = y(iD);
            }
        }
        return x1.f1893a.i(bArrY, i6, iD);
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final int u() throws d0 {
        if (c()) {
            this.f1798j = 0;
            return 0;
        }
        int iD = D();
        this.f1798j = iD;
        if ((iD >>> 3) != 0) {
            return iD;
        }
        throw new d0("Protocol message contained an invalid tag (zero).");
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final int v() {
        return D();
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final long w() {
        return E();
    }

    @Override // androidx.datastore.preferences.protobuf.k
    public final boolean x(int i6) throws d0 {
        int iU;
        int i10 = i6 & 7;
        int i11 = 0;
        if (i10 == 0) {
            int i12 = this.f1795g - this.f1797i;
            byte[] bArr = this.f1794f;
            if (i12 >= 10) {
                while (i11 < 10) {
                    int i13 = this.f1797i;
                    this.f1797i = i13 + 1;
                    if (bArr[i13] < 0) {
                        i11++;
                    }
                }
                throw d0.c();
            }
            while (i11 < 10) {
                if (this.f1797i == this.f1795g) {
                    H(1);
                }
                int i14 = this.f1797i;
                this.f1797i = i14 + 1;
                if (bArr[i14] < 0) {
                    i11++;
                }
            }
            throw d0.c();
            return true;
        }
        if (i10 == 1) {
            I(8);
            return true;
        }
        if (i10 == 2) {
            I(D());
            return true;
        }
        if (i10 == 3) {
            do {
                iU = u();
                if (iU == 0) {
                    break;
                }
            } while (x(iU));
            a(((i6 >>> 3) << 3) | 4);
            return true;
        }
        if (i10 == 4) {
            return false;
        }
        if (i10 == 5) {
            I(4);
            return true;
        }
        int i15 = d0.f1745e;
        throw new c0();
    }

    public final byte[] y(int i6) throws IOException {
        byte[] bArrZ = z(i6);
        if (bArrZ != null) {
            return bArrZ;
        }
        int i10 = this.f1797i;
        int i11 = this.f1795g;
        int length = i11 - i10;
        this.f1799k += i11;
        this.f1797i = 0;
        this.f1795g = 0;
        ArrayList<byte[]> arrayListA = A(i6 - length);
        byte[] bArr = new byte[i6];
        System.arraycopy(this.f1794f, i10, bArr, 0, length);
        for (byte[] bArr2 : arrayListA) {
            System.arraycopy(bArr2, 0, bArr, length, bArr2.length);
            length += bArr2.length;
        }
        return bArr;
    }

    public final byte[] z(int i6) throws IOException {
        if (i6 == 0) {
            return b0.f1731b;
        }
        if (i6 < 0) {
            throw d0.d();
        }
        int i10 = this.f1799k;
        int i11 = this.f1797i;
        int i12 = i10 + i11 + i6;
        if (i12 - this.f1809c > 0) {
            throw new d0("Protocol message was too large.  May be malicious.  Use CodedInputStream.setSizeLimit() to increase the size limit.");
        }
        int i13 = this.f1800l;
        if (i12 > i13) {
            I((i13 - i10) - i11);
            throw d0.f();
        }
        int i14 = this.f1795g - i11;
        int i15 = i6 - i14;
        InputStream inputStream = this.f1793e;
        if (i15 >= 4096 && i15 > inputStream.available()) {
            return null;
        }
        byte[] bArr = new byte[i6];
        System.arraycopy(this.f1794f, this.f1797i, bArr, 0, i14);
        this.f1799k += this.f1795g;
        this.f1797i = 0;
        this.f1795g = 0;
        while (i14 < i6) {
            int i16 = inputStream.read(bArr, i14, i6 - i14);
            if (i16 == -1) {
                throw d0.f();
            }
            this.f1799k += i16;
            i14 += i16;
        }
        return bArr;
    }
}
