package tn;

import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.sdk.cover.ScoverState;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes2.dex */
public final class d {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final xn.q f23364b;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f23363a = new ArrayList();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public c[] f23367e = new c[8];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f23368f = 7;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f23369g = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f23370h = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f23365c = AppTransitionParams.TransitionParams.FLAG_SCALE;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f23366d = AppTransitionParams.TransitionParams.FLAG_SCALE;

    public d(v vVar) {
        Logger logger = xn.m.f25786a;
        this.f23364b = new xn.q(vVar);
    }

    public final int a(int i6) {
        int i10;
        int i11 = 0;
        if (i6 > 0) {
            int length = this.f23367e.length;
            while (true) {
                length--;
                i10 = this.f23368f;
                if (length < i10 || i6 <= 0) {
                    break;
                }
                int i12 = this.f23367e[length].f23361c;
                i6 -= i12;
                this.f23370h -= i12;
                this.f23369g--;
                i11++;
            }
            c[] cVarArr = this.f23367e;
            System.arraycopy(cVarArr, i10 + 1, cVarArr, i10 + 1 + i11, this.f23369g);
            this.f23368f += i11;
        }
        return i11;
    }

    public final xn.i b(int i6) throws IOException {
        if (i6 >= 0 && i6 <= f.f23380a.length - 1) {
            return f.f23380a[i6].f23359a;
        }
        int length = this.f23368f + 1 + (i6 - f.f23380a.length);
        if (length >= 0) {
            c[] cVarArr = this.f23367e;
            if (length < cVarArr.length) {
                return cVarArr[length].f23359a;
            }
        }
        throw new IOException("Header index too large " + (i6 + 1));
    }

    public final void c(c cVar) {
        this.f23363a.add(cVar);
        int i6 = this.f23366d;
        int i10 = cVar.f23361c;
        if (i10 > i6) {
            Arrays.fill(this.f23367e, (Object) null);
            this.f23368f = this.f23367e.length - 1;
            this.f23369g = 0;
            this.f23370h = 0;
            return;
        }
        a((this.f23370h + i10) - i6);
        int i11 = this.f23369g + 1;
        c[] cVarArr = this.f23367e;
        if (i11 > cVarArr.length) {
            c[] cVarArr2 = new c[cVarArr.length * 2];
            System.arraycopy(cVarArr, 0, cVarArr2, cVarArr.length, cVarArr.length);
            this.f23368f = this.f23367e.length - 1;
            this.f23367e = cVarArr2;
        }
        int i12 = this.f23368f;
        this.f23368f = i12 - 1;
        this.f23367e[i12] = cVar;
        this.f23369g++;
        this.f23370h += i10;
    }

    public final xn.i d() {
        xn.q qVar = this.f23364b;
        int iG = qVar.G() & 255;
        boolean z2 = (iG & 128) == 128;
        int iE = e(iG, 127);
        if (!z2) {
            return qVar.g(iE);
        }
        b0 b0Var = b0.f23351d;
        long j10 = iE;
        qVar.T(j10);
        byte[] bArrC0 = qVar.f25798e.c0(j10);
        b0Var.getClass();
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        l1.b bVar = b0Var.f23352a;
        l1.b bVar2 = bVar;
        int i6 = 0;
        int i10 = 0;
        for (byte b3 : bArrC0) {
            i6 = (i6 << 8) | (b3 & 255);
            i10 += 8;
            while (i10 >= 8) {
                int i11 = i10 - 8;
                bVar2 = ((l1.b[]) bVar2.f16646c)[(i6 >>> i11) & ScoverState.TYPE_NFC_SMART_COVER];
                if (((l1.b[]) bVar2.f16646c) == null) {
                    byteArrayOutputStream.write(bVar2.f16644a);
                    i10 -= bVar2.f16645b;
                    bVar2 = bVar;
                } else {
                    i10 = i11;
                }
            }
        }
        while (i10 > 0) {
            l1.b bVar3 = ((l1.b[]) bVar2.f16646c)[(i6 << (8 - i10)) & ScoverState.TYPE_NFC_SMART_COVER];
            if (((l1.b[]) bVar3.f16646c) != null || bVar3.f16645b > i10) {
                break;
            }
            byteArrayOutputStream.write(bVar3.f16644a);
            i10 -= bVar3.f16645b;
            bVar2 = bVar;
        }
        return xn.i.g(byteArrayOutputStream.toByteArray());
    }

    public final int e(int i6, int i10) {
        int i11 = i6 & i10;
        if (i11 < i10) {
            return i11;
        }
        int i12 = 0;
        while (true) {
            int iG = this.f23364b.G() & 255;
            if ((iG & 128) == 0) {
                return i10 + (iG << i12);
            }
            i10 += (iG & 127) << i12;
            i12 += 7;
        }
    }
}
