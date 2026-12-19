package okhttp3.internal.publicsuffix;

import java.io.InputStream;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.logging.Logger;
import on.c;
import xn.b;
import xn.k;
import xn.m;
import xn.q;
import xn.x;

/* JADX INFO: loaded from: classes2.dex */
public final class PublicSuffixDatabase {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final byte[] f19490e = {42};

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final String[] f19491f = new String[0];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final String[] f19492g = {"*"};

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final PublicSuffixDatabase f19493h = new PublicSuffixDatabase();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final AtomicBoolean f19494a = new AtomicBoolean(false);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final CountDownLatch f19495b = new CountDownLatch(1);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public byte[] f19496c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public byte[] f19497d;

    public static String a(byte[] bArr, byte[][] bArr2, int i6) {
        int i10;
        boolean z2;
        int i11;
        int i12;
        int length = bArr.length;
        int i13 = 0;
        while (i13 < length) {
            int i14 = (i13 + length) / 2;
            while (i14 > -1 && bArr[i14] != 10) {
                i14--;
            }
            int i15 = i14 + 1;
            int i16 = 1;
            while (true) {
                i10 = i15 + i16;
                if (bArr[i10] == 10) {
                    break;
                }
                i16++;
            }
            int i17 = i10 - i15;
            int i18 = i6;
            boolean z3 = false;
            int i19 = 0;
            int i20 = 0;
            while (true) {
                if (z3) {
                    i11 = 46;
                    z2 = false;
                } else {
                    z2 = z3;
                    i11 = bArr2[i18][i19] & 255;
                }
                i12 = i11 - (bArr[i15 + i20] & 255);
                if (i12 == 0) {
                    i20++;
                    i19++;
                    if (i20 == i17) {
                        break;
                    }
                    if (bArr2[i18].length != i19) {
                        z3 = z2;
                    } else {
                        if (i18 == bArr2.length - 1) {
                            break;
                        }
                        i18++;
                        i19 = -1;
                        z3 = true;
                    }
                } else {
                    break;
                }
            }
            if (i12 >= 0) {
                if (i12 <= 0) {
                    int i21 = i17 - i20;
                    int length2 = bArr2[i18].length - i19;
                    while (true) {
                        i18++;
                        if (i18 >= bArr2.length) {
                            break;
                        }
                        length2 += bArr2[i18].length;
                    }
                    if (length2 >= i21) {
                        if (length2 <= i21) {
                            return new String(bArr, i15, i17, c.f19553i);
                        }
                    }
                }
                i13 = i10 + 1;
            }
            length = i15 - 1;
        }
        return null;
    }

    public final void b() {
        InputStream resourceAsStream = PublicSuffixDatabase.class.getResourceAsStream("publicsuffixes.gz");
        if (resourceAsStream == null) {
            return;
        }
        Logger logger = m.f25786a;
        q qVar = new q(new k(new b(resourceAsStream, new x())));
        try {
            byte[] bArr = new byte[qVar.n()];
            qVar.Y(bArr);
            byte[] bArr2 = new byte[qVar.n()];
            qVar.Y(bArr2);
            c.d(qVar);
            synchronized (this) {
                this.f19496c = bArr;
                this.f19497d = bArr2;
            }
            this.f19495b.countDown();
        } catch (Throwable th2) {
            c.d(qVar);
            throw th2;
        }
    }
}
