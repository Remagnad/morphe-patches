package tn;

import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.sdk.cover.ScoverState;
import java.io.Closeable;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.logging.Level;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes2.dex */
public final class a0 implements Closeable {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final Logger f23334m = Logger.getLogger(g.class.getName());

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final xn.g f23335e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f23336h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final xn.f f23337i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f23338j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f23339k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final e f23340l;

    public a0(xn.g gVar, boolean z2) {
        this.f23335e = gVar;
        this.f23336h = z2;
        xn.f fVar = new xn.f();
        this.f23337i = fVar;
        this.f23340l = new e(fVar);
        this.f23338j = AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON;
    }

    public final synchronized void N(f.o oVar) {
        if (this.f23339k) {
            throw new IOException("closed");
        }
        int i6 = this.f23338j;
        int i10 = oVar.f10081e;
        if ((i10 & 32) != 0) {
            i6 = ((int[]) oVar.f10082h)[5];
        }
        this.f23338j = i6;
        if (((i10 & 2) != 0 ? ((int[]) oVar.f10082h)[1] : -1) != -1) {
            e eVar = this.f23340l;
            int i11 = (i10 & 2) != 0 ? ((int[]) oVar.f10082h)[1] : -1;
            eVar.getClass();
            int iMin = Math.min(i11, AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON);
            int i12 = eVar.f23375d;
            if (i12 != iMin) {
                if (iMin < i12) {
                    eVar.f23373b = Math.min(eVar.f23373b, iMin);
                }
                eVar.f23374c = true;
                eVar.f23375d = iMin;
                int i13 = eVar.f23379h;
                if (iMin < i13) {
                    if (iMin == 0) {
                        Arrays.fill(eVar.f23376e, (Object) null);
                        eVar.f23377f = eVar.f23376e.length - 1;
                        eVar.f23378g = 0;
                        eVar.f23379h = 0;
                    } else {
                        eVar.a(i13 - iMin);
                    }
                }
            }
        }
        Y(0, 0, (byte) 4, (byte) 1);
        this.f23335e.flush();
    }

    public final synchronized void U(boolean z2, int i6, xn.f fVar, int i10) {
        if (this.f23339k) {
            throw new IOException("closed");
        }
        Y(i6, i10, (byte) 0, z2 ? (byte) 1 : (byte) 0);
        if (i10 > 0) {
            this.f23335e.R(fVar, i10);
        }
    }

    public final void Y(int i6, int i10, byte b3, byte b10) {
        Level level = Level.FINE;
        Logger logger = f23334m;
        if (logger.isLoggable(level)) {
            logger.fine(g.a(false, i6, i10, b3, b10));
        }
        int i11 = this.f23338j;
        if (i10 > i11) {
            Object[] objArr = {Integer.valueOf(i11), Integer.valueOf(i10)};
            xn.i iVar = g.f23382a;
            throw new IllegalArgumentException(on.c.k("FRAME_SIZE_ERROR length > %d: %d", objArr));
        }
        if ((Integer.MIN_VALUE & i6) != 0) {
            Object[] objArr2 = {Integer.valueOf(i6)};
            xn.i iVar2 = g.f23382a;
            throw new IllegalArgumentException(on.c.k("reserved bit set: %s", objArr2));
        }
        int i12 = (i10 >>> 16) & ScoverState.TYPE_NFC_SMART_COVER;
        xn.g gVar = this.f23335e;
        gVar.r(i12);
        gVar.r((i10 >>> 8) & ScoverState.TYPE_NFC_SMART_COVER);
        gVar.r(i10 & ScoverState.TYPE_NFC_SMART_COVER);
        gVar.r(b3 & 255);
        gVar.r(b10 & 255);
        gVar.o(i6 & Integer.MAX_VALUE);
    }

    public final synchronized void Z(int i6, b bVar, byte[] bArr) {
        if (this.f23339k) {
            throw new IOException("closed");
        }
        if (bVar.f23348e == -1) {
            xn.i iVar = g.f23382a;
            throw new IllegalArgumentException(on.c.k("errorCode.httpCode == -1", new Object[0]));
        }
        Y(0, bArr.length + 8, (byte) 7, (byte) 0);
        this.f23335e.o(i6);
        this.f23335e.o(bVar.f23348e);
        if (bArr.length > 0) {
            this.f23335e.P(bArr);
        }
        this.f23335e.flush();
    }

    public final void a0(int i6, ArrayList arrayList, boolean z2) throws IOException {
        if (this.f23339k) {
            throw new IOException("closed");
        }
        this.f23340l.d(arrayList);
        xn.f fVar = this.f23337i;
        long j10 = fVar.f25770h;
        int iMin = (int) Math.min(this.f23338j, j10);
        long j11 = iMin;
        byte b3 = j10 == j11 ? (byte) 4 : (byte) 0;
        if (z2) {
            b3 = (byte) (b3 | 1);
        }
        Y(i6, iMin, (byte) 1, b3);
        this.f23335e.R(fVar, j11);
        if (j10 > j11) {
            e0(i6, j10 - j11);
        }
    }

    public final synchronized void b0(int i6, int i10, boolean z2) {
        if (this.f23339k) {
            throw new IOException("closed");
        }
        Y(0, 8, (byte) 6, z2 ? (byte) 1 : (byte) 0);
        this.f23335e.o(i6);
        this.f23335e.o(i10);
        this.f23335e.flush();
    }

    public final synchronized void c0(int i6, b bVar) {
        if (this.f23339k) {
            throw new IOException("closed");
        }
        if (bVar.f23348e == -1) {
            throw new IllegalArgumentException();
        }
        Y(i6, 4, (byte) 3, (byte) 0);
        this.f23335e.o(bVar.f23348e);
        this.f23335e.flush();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final synchronized void close() {
        this.f23339k = true;
        this.f23335e.close();
    }

    public final synchronized void d0(int i6, long j10) {
        if (this.f23339k) {
            throw new IOException("closed");
        }
        if (j10 == 0 || j10 > 2147483647L) {
            Object[] objArr = {Long.valueOf(j10)};
            xn.i iVar = g.f23382a;
            throw new IllegalArgumentException(on.c.k("windowSizeIncrement == 0 || windowSizeIncrement > 0x7fffffffL: %s", objArr));
        }
        Y(i6, 4, (byte) 8, (byte) 0);
        this.f23335e.o((int) j10);
        this.f23335e.flush();
    }

    public final void e0(int i6, long j10) {
        while (j10 > 0) {
            int iMin = (int) Math.min(this.f23338j, j10);
            long j11 = iMin;
            j10 -= j11;
            Y(i6, iMin, (byte) 9, j10 == 0 ? (byte) 4 : (byte) 0);
            this.f23335e.R(this.f23337i, j11);
        }
    }
}
