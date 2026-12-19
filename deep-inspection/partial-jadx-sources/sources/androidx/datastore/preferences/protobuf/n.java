package androidx.datastore.preferences.protobuf;

import com.samsung.android.sdk.cover.ScoverState;
import java.io.IOException;
import java.io.OutputStream;

/* JADX INFO: loaded from: classes.dex */
public final class n extends o {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final byte[] f1824f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f1825g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f1826h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final OutputStream f1827i;

    public n(g1.q qVar, int i6) {
        if (i6 < 0) {
            throw new IllegalArgumentException("bufferSize must be >= 0");
        }
        int iMax = Math.max(i6, 20);
        this.f1824f = new byte[iMax];
        this.f1825g = iMax;
        this.f1827i = qVar;
    }

    @Override // androidx.datastore.preferences.protobuf.o
    public final void F(byte b3) {
        if (this.f1826h == this.f1825g) {
            e0();
        }
        int i6 = this.f1826h;
        this.f1826h = i6 + 1;
        this.f1824f[i6] = b3;
    }

    @Override // androidx.datastore.preferences.protobuf.o
    public final void G(int i6, boolean z2) {
        f0(11);
        b0(i6, 0);
        byte b3 = z2 ? (byte) 1 : (byte) 0;
        int i10 = this.f1826h;
        this.f1826h = i10 + 1;
        this.f1824f[i10] = b3;
    }

    @Override // androidx.datastore.preferences.protobuf.o
    public final void H(byte[] bArr, int i6) throws IOException {
        W(i6);
        g0(bArr, 0, i6);
    }

    @Override // androidx.datastore.preferences.protobuf.o
    public final void I(int i6, h hVar) throws IOException {
        U(i6, 2);
        J(hVar);
    }

    @Override // androidx.datastore.preferences.protobuf.o
    public final void J(h hVar) throws IOException {
        W(hVar.size());
        i iVar = (i) hVar;
        h(iVar.f1789j, iVar.z(), iVar.size());
    }

    @Override // androidx.datastore.preferences.protobuf.o
    public final void K(int i6, int i10) {
        f0(14);
        b0(i6, 5);
        Z(i10);
    }

    @Override // androidx.datastore.preferences.protobuf.o
    public final void L(int i6) {
        f0(4);
        Z(i6);
    }

    @Override // androidx.datastore.preferences.protobuf.o
    public final void M(int i6, long j10) {
        f0(18);
        b0(i6, 1);
        a0(j10);
    }

    @Override // androidx.datastore.preferences.protobuf.o
    public final void N(long j10) {
        f0(8);
        a0(j10);
    }

    @Override // androidx.datastore.preferences.protobuf.o
    public final void O(int i6, int i10) {
        f0(20);
        b0(i6, 0);
        if (i10 >= 0) {
            c0(i10);
        } else {
            d0(i10);
        }
    }

    @Override // androidx.datastore.preferences.protobuf.o
    public final void P(int i6) {
        if (i6 >= 0) {
            W(i6);
        } else {
            Y(i6);
        }
    }

    @Override // androidx.datastore.preferences.protobuf.o
    public final void Q(int i6, b bVar, d1 d1Var) {
        U(i6, 2);
        W(bVar.b(d1Var));
        d1Var.b(bVar, this.f1834c);
    }

    @Override // androidx.datastore.preferences.protobuf.o
    public final void R(b bVar) {
        W(bVar.a());
        bVar.c(this);
    }

    @Override // androidx.datastore.preferences.protobuf.o
    public final void S(int i6, String str) throws IOException {
        U(i6, 2);
        T(str);
    }

    @Override // androidx.datastore.preferences.protobuf.o
    public final void T(String str) throws IOException {
        try {
            int length = str.length() * 3;
            int iB = o.B(length);
            int i6 = iB + length;
            int i10 = this.f1825g;
            if (i6 > i10) {
                byte[] bArr = new byte[length];
                int iJ = x1.f1893a.j(str, bArr, 0, length);
                W(iJ);
                g0(bArr, 0, iJ);
                return;
            }
            if (i6 > i10 - this.f1826h) {
                e0();
            }
            int iB2 = o.B(str.length());
            int i11 = this.f1826h;
            byte[] bArr2 = this.f1824f;
            try {
                try {
                    if (iB2 == iB) {
                        int i12 = i11 + iB2;
                        this.f1826h = i12;
                        int iJ2 = x1.f1893a.j(str, bArr2, i12, i10 - i12);
                        this.f1826h = i11;
                        c0((iJ2 - i11) - iB2);
                        this.f1826h = iJ2;
                    } else {
                        int iB3 = x1.b(str);
                        c0(iB3);
                        this.f1826h = x1.f1893a.j(str, bArr2, this.f1826h, iB3);
                    }
                } catch (w1 e3) {
                    this.f1826h = i11;
                    throw e3;
                }
            } catch (ArrayIndexOutOfBoundsException e10) {
                throw new m(e10);
            }
        } catch (w1 e11) {
            E(str, e11);
        }
    }

    @Override // androidx.datastore.preferences.protobuf.o
    public final void U(int i6, int i10) {
        W((i6 << 3) | i10);
    }

    @Override // androidx.datastore.preferences.protobuf.o
    public final void V(int i6, int i10) {
        f0(20);
        b0(i6, 0);
        c0(i10);
    }

    @Override // androidx.datastore.preferences.protobuf.o
    public final void W(int i6) {
        f0(5);
        c0(i6);
    }

    @Override // androidx.datastore.preferences.protobuf.o
    public final void X(int i6, long j10) {
        f0(20);
        b0(i6, 0);
        d0(j10);
    }

    @Override // androidx.datastore.preferences.protobuf.o
    public final void Y(long j10) {
        f0(10);
        d0(j10);
    }

    public final void Z(int i6) {
        int i10 = this.f1826h;
        int i11 = i10 + 1;
        byte b3 = (byte) (i6 & ScoverState.TYPE_NFC_SMART_COVER);
        byte[] bArr = this.f1824f;
        bArr[i10] = b3;
        int i12 = i11 + 1;
        bArr[i11] = (byte) ((i6 >> 8) & ScoverState.TYPE_NFC_SMART_COVER);
        int i13 = i12 + 1;
        bArr[i12] = (byte) ((i6 >> 16) & ScoverState.TYPE_NFC_SMART_COVER);
        this.f1826h = i13 + 1;
        bArr[i13] = (byte) ((i6 >> 24) & ScoverState.TYPE_NFC_SMART_COVER);
    }

    public final void a0(long j10) {
        int i6 = this.f1826h;
        int i10 = i6 + 1;
        byte[] bArr = this.f1824f;
        bArr[i6] = (byte) (j10 & 255);
        int i11 = i10 + 1;
        bArr[i10] = (byte) ((j10 >> 8) & 255);
        int i12 = i11 + 1;
        bArr[i11] = (byte) ((j10 >> 16) & 255);
        int i13 = i12 + 1;
        bArr[i12] = (byte) (255 & (j10 >> 24));
        int i14 = i13 + 1;
        bArr[i13] = (byte) (((int) (j10 >> 32)) & ScoverState.TYPE_NFC_SMART_COVER);
        int i15 = i14 + 1;
        bArr[i14] = (byte) (((int) (j10 >> 40)) & ScoverState.TYPE_NFC_SMART_COVER);
        int i16 = i15 + 1;
        bArr[i15] = (byte) (((int) (j10 >> 48)) & ScoverState.TYPE_NFC_SMART_COVER);
        this.f1826h = i16 + 1;
        bArr[i16] = (byte) (((int) (j10 >> 56)) & ScoverState.TYPE_NFC_SMART_COVER);
    }

    public final void b0(int i6, int i10) {
        c0((i6 << 3) | i10);
    }

    public final void c0(int i6) {
        boolean z2 = o.f1833e;
        byte[] bArr = this.f1824f;
        if (z2) {
            while ((i6 & (-128)) != 0) {
                int i10 = this.f1826h;
                this.f1826h = i10 + 1;
                u1.p(bArr, i10, (byte) ((i6 & 127) | 128));
                i6 >>>= 7;
            }
            int i11 = this.f1826h;
            this.f1826h = i11 + 1;
            u1.p(bArr, i11, (byte) i6);
            return;
        }
        while ((i6 & (-128)) != 0) {
            int i12 = this.f1826h;
            this.f1826h = i12 + 1;
            bArr[i12] = (byte) ((i6 & 127) | 128);
            i6 >>>= 7;
        }
        int i13 = this.f1826h;
        this.f1826h = i13 + 1;
        bArr[i13] = (byte) i6;
    }

    public final void d0(long j10) {
        boolean z2 = o.f1833e;
        byte[] bArr = this.f1824f;
        if (z2) {
            while ((j10 & (-128)) != 0) {
                int i6 = this.f1826h;
                this.f1826h = i6 + 1;
                u1.p(bArr, i6, (byte) ((((int) j10) & 127) | 128));
                j10 >>>= 7;
            }
            int i10 = this.f1826h;
            this.f1826h = i10 + 1;
            u1.p(bArr, i10, (byte) j10);
            return;
        }
        while ((j10 & (-128)) != 0) {
            int i11 = this.f1826h;
            this.f1826h = i11 + 1;
            bArr[i11] = (byte) ((((int) j10) & 127) | 128);
            j10 >>>= 7;
        }
        int i12 = this.f1826h;
        this.f1826h = i12 + 1;
        bArr[i12] = (byte) j10;
    }

    public final void e0() {
        this.f1827i.write(this.f1824f, 0, this.f1826h);
        this.f1826h = 0;
    }

    public final void f0(int i6) {
        if (this.f1825g - this.f1826h < i6) {
            e0();
        }
    }

    public final void g0(byte[] bArr, int i6, int i10) throws IOException {
        int i11 = this.f1826h;
        int i12 = this.f1825g;
        int i13 = i12 - i11;
        byte[] bArr2 = this.f1824f;
        if (i13 >= i10) {
            System.arraycopy(bArr, i6, bArr2, i11, i10);
            this.f1826h += i10;
            return;
        }
        System.arraycopy(bArr, i6, bArr2, i11, i13);
        int i14 = i6 + i13;
        int i15 = i10 - i13;
        this.f1826h = i12;
        e0();
        if (i15 > i12) {
            this.f1827i.write(bArr, i14, i15);
        } else {
            System.arraycopy(bArr, i14, bArr2, 0, i15);
            this.f1826h = i15;
        }
    }

    @Override // androidx.datastore.preferences.protobuf.t0
    public final void h(byte[] bArr, int i6, int i10) throws IOException {
        g0(bArr, i6, i10);
    }
}
