package tn;

import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.sdk.cover.ScoverState;
import java.io.EOFException;
import java.util.ArrayList;
import java.util.Arrays;

/* JADX INFO: loaded from: classes2.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final xn.f f23372a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f23374c;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f23373b = Integer.MAX_VALUE;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public c[] f23376e = new c[8];

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f23377f = 7;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f23378g = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f23379h = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f23375d = AppTransitionParams.TransitionParams.FLAG_SCALE;

    public e(xn.f fVar) {
        this.f23372a = fVar;
    }

    public final void a(int i6) {
        int i10;
        if (i6 > 0) {
            int length = this.f23376e.length - 1;
            int i11 = 0;
            while (true) {
                i10 = this.f23377f;
                if (length < i10 || i6 <= 0) {
                    break;
                }
                int i12 = this.f23376e[length].f23361c;
                i6 -= i12;
                this.f23379h -= i12;
                this.f23378g--;
                i11++;
                length--;
            }
            c[] cVarArr = this.f23376e;
            int i13 = i10 + 1;
            System.arraycopy(cVarArr, i13, cVarArr, i13 + i11, this.f23378g);
            c[] cVarArr2 = this.f23376e;
            int i14 = this.f23377f + 1;
            Arrays.fill(cVarArr2, i14, i14 + i11, (Object) null);
            this.f23377f += i11;
        }
    }

    public final void b(c cVar) {
        int i6 = this.f23375d;
        int i10 = cVar.f23361c;
        if (i10 > i6) {
            Arrays.fill(this.f23376e, (Object) null);
            this.f23377f = this.f23376e.length - 1;
            this.f23378g = 0;
            this.f23379h = 0;
            return;
        }
        a((this.f23379h + i10) - i6);
        int i11 = this.f23378g + 1;
        c[] cVarArr = this.f23376e;
        if (i11 > cVarArr.length) {
            c[] cVarArr2 = new c[cVarArr.length * 2];
            System.arraycopy(cVarArr, 0, cVarArr2, cVarArr.length, cVarArr.length);
            this.f23377f = this.f23376e.length - 1;
            this.f23376e = cVarArr2;
        }
        int i12 = this.f23377f;
        this.f23377f = i12 - 1;
        this.f23376e[i12] = cVar;
        this.f23378g++;
        this.f23379h += i10;
    }

    public final void c(xn.i iVar) {
        b0.f23351d.getClass();
        long j10 = 0;
        long j11 = 0;
        for (int i6 = 0; i6 < iVar.j(); i6++) {
            j11 += (long) b0.f23350c[iVar.e(i6) & 255];
        }
        int i10 = (int) ((j11 + 7) >> 3);
        int iJ = iVar.j();
        xn.f fVar = this.f23372a;
        if (i10 >= iJ) {
            e(iVar.j(), 127, 0);
            fVar.getClass();
            iVar.n(fVar);
            return;
        }
        xn.f fVar2 = new xn.f();
        b0.f23351d.getClass();
        int i11 = 0;
        for (int i12 = 0; i12 < iVar.j(); i12++) {
            int iE = iVar.e(i12) & 255;
            int i13 = b0.f23349b[iE];
            byte b3 = b0.f23350c[iE];
            j10 = (j10 << b3) | ((long) i13);
            i11 += b3;
            while (i11 >= 8) {
                i11 -= 8;
                fVar2.k0((int) (j10 >> i11));
            }
        }
        if (i11 > 0) {
            fVar2.k0((int) ((j10 << (8 - i11)) | ((long) (ScoverState.TYPE_NFC_SMART_COVER >>> i11))));
        }
        try {
            byte[] bArrC0 = fVar2.c0(fVar2.f25770h);
            xn.i iVar2 = new xn.i(bArrC0);
            e(bArrC0.length, 127, 128);
            fVar.getClass();
            iVar2.n(fVar);
        } catch (EOFException e3) {
            throw new AssertionError(e3);
        }
    }

    /* JADX WARN: Code duplicated, block: B:22:0x0066  */
    /* JADX WARN: Code duplicated, block: B:26:0x006c  */
    /* JADX WARN: Code duplicated, block: B:28:0x0074  */
    /* JADX WARN: Code duplicated, block: B:30:0x0080  */
    /* JADX WARN: Code duplicated, block: B:33:0x0095 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:34:0x0097  */
    /* JADX WARN: Code duplicated, block: B:37:0x00a4  */
    /* JADX WARN: Code duplicated, block: B:38:0x00ac  */
    /* JADX WARN: Code duplicated, block: B:40:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:41:0x00bf  */
    /* JADX WARN: Code duplicated, block: B:46:0x00df  */
    /* JADX WARN: Code duplicated, block: B:55:0x008c A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:57:0x009f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:58:0x009f A[SYNTHETIC] */
    public final void d(ArrayList arrayList) {
        int length;
        int length2;
        xn.i iVar;
        int i6;
        int length3;
        if (this.f23374c) {
            int i10 = this.f23373b;
            if (i10 < this.f23375d) {
                e(i10, 31, 32);
            }
            this.f23374c = false;
            this.f23373b = Integer.MAX_VALUE;
            e(this.f23375d, 31, 32);
        }
        int size = arrayList.size();
        for (int i11 = 0; i11 < size; i11++) {
            c cVar = (c) arrayList.get(i11);
            xn.i iVarL = cVar.f23359a.l();
            Integer num = (Integer) f.f23381b.get(iVarL);
            xn.i iVar2 = cVar.f23360b;
            if (num != null) {
                length = num.intValue() + 1;
                if (length <= 1 || length >= 8) {
                    length2 = -1;
                } else {
                    c[] cVarArr = f.f23380a;
                    if (!on.c.j(cVarArr[length - 1].f23360b, iVar2)) {
                        if (on.c.j(cVarArr[length].f23360b, iVar2)) {
                            length2 = length + 1;
                        } else {
                            length2 = -1;
                        }
                    }
                }
                if (length2 == -1) {
                    length3 = this.f23376e.length;
                    for (i6 = this.f23377f + 1; i6 < length3; i6++) {
                        if (!on.c.j(this.f23376e[i6].f23359a, iVarL)) {
                            if (on.c.j(this.f23376e[i6].f23360b, iVar2)) {
                                length2 = f.f23380a.length + (i6 - this.f23377f);
                                break;
                            } else if (length == -1) {
                                length = (i6 - this.f23377f) + f.f23380a.length;
                            }
                        }
                    }
                }
                if (length2 != -1) {
                    e(length2, 127, 128);
                } else if (length == -1) {
                    this.f23372a.k0(64);
                    c(iVarL);
                    c(iVar2);
                    b(cVar);
                } else {
                    iVar = c.f23353d;
                    iVarL.getClass();
                    if (iVarL.i(iVar, iVar.j()) || c.f23358i.equals(iVarL)) {
                        e(length, 63, 64);
                        c(iVar2);
                        b(cVar);
                    } else {
                        e(length, 15, 0);
                        c(iVar2);
                    }
                }
            } else {
                length = -1;
            }
            length2 = length;
            if (length2 == -1) {
                length3 = this.f23376e.length;
                while (i6 < length3) {
                    if (!on.c.j(this.f23376e[i6].f23359a, iVarL)) {
                        if (on.c.j(this.f23376e[i6].f23360b, iVar2)) {
                            length2 = f.f23380a.length + (i6 - this.f23377f);
                            break;
                        } else if (length == -1) {
                            length = (i6 - this.f23377f) + f.f23380a.length;
                        }
                    }
                }
            }
            if (length2 != -1) {
                e(length2, 127, 128);
            } else if (length == -1) {
                this.f23372a.k0(64);
                c(iVarL);
                c(iVar2);
                b(cVar);
            } else {
                iVar = c.f23353d;
                iVarL.getClass();
                if (iVarL.i(iVar, iVar.j())) {
                    e(length, 63, 64);
                    c(iVar2);
                    b(cVar);
                } else {
                    e(length, 63, 64);
                    c(iVar2);
                    b(cVar);
                }
            }
        }
    }

    public final void e(int i6, int i10, int i11) {
        xn.f fVar = this.f23372a;
        if (i6 < i10) {
            fVar.k0(i6 | i11);
            return;
        }
        fVar.k0(i11 | i10);
        int i12 = i6 - i10;
        while (i12 >= 128) {
            fVar.k0(128 | (i12 & 127));
            i12 >>>= 7;
        }
        fVar.k0(i12);
    }
}
