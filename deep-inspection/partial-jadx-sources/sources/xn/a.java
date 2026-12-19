package xn;

import com.android.systemui.shared.system.QuickStepContract;
import java.io.IOException;
import java.io.OutputStream;

/* JADX INFO: loaded from: classes2.dex */
public final class a implements u {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25754e = 1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f25755h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f25756i;

    public a(OutputStream outputStream, nn.v vVar) {
        this.f25755h = vVar;
        this.f25756i = outputStream;
    }

    @Override // xn.u
    public final void R(f fVar, long j10) throws IOException {
        d dVar;
        int i6 = this.f25754e;
        Object obj = this.f25755h;
        Object obj2 = this.f25756i;
        switch (i6) {
            case 0:
                y.a(fVar.f25770h, 0L, j10);
                while (j10 > 0) {
                    r rVar = fVar.f25769e;
                    long j11 = 0;
                    try {
                        try {
                            while (j11 < QuickStepContract.SYSUI_STATE_ONE_HANDED_ACTIVE) {
                                j11 += (long) (rVar.f25803c - rVar.f25802b);
                                if (j11 >= j10) {
                                    j11 = j10;
                                    dVar = (d) obj2;
                                    dVar.i();
                                    ((u) obj).R(fVar, j11);
                                    j10 -= j11;
                                    dVar.k(true);
                                } else {
                                    rVar = rVar.f25806f;
                                }
                            }
                            ((u) obj).R(fVar, j11);
                            j10 -= j11;
                            dVar.k(true);
                        } catch (IOException e3) {
                            throw ((d) obj2).j(e3);
                        }
                    } catch (Throwable th2) {
                        dVar.k(false);
                        throw th2;
                    }
                    dVar = (d) obj2;
                    dVar.i();
                }
                return;
            default:
                y.a(fVar.f25770h, 0L, j10);
                while (j10 > 0) {
                    ((x) obj).f();
                    r rVar2 = fVar.f25769e;
                    int iMin = (int) Math.min(j10, rVar2.f25803c - rVar2.f25802b);
                    ((OutputStream) obj2).write(rVar2.f25801a, rVar2.f25802b, iMin);
                    int i10 = rVar2.f25802b + iMin;
                    rVar2.f25802b = i10;
                    long j12 = iMin;
                    j10 -= j12;
                    fVar.f25770h -= j12;
                    if (i10 == rVar2.f25803c) {
                        fVar.f25769e = rVar2.a();
                        s.X(rVar2);
                    }
                }
                return;
        }
    }

    @Override // xn.u
    public final x a() {
        switch (this.f25754e) {
            case 0:
                return (d) this.f25756i;
            default:
                return (x) this.f25755h;
        }
    }

    @Override // xn.u, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        int i6 = this.f25754e;
        Object obj = this.f25756i;
        switch (i6) {
            case 0:
                d dVar = (d) obj;
                dVar.i();
                try {
                    try {
                        ((u) this.f25755h).close();
                        dVar.k(true);
                        return;
                    } catch (IOException e3) {
                        throw ((d) obj).j(e3);
                    }
                } catch (Throwable th2) {
                    dVar.k(false);
                    throw th2;
                }
            default:
                ((OutputStream) obj).close();
                return;
        }
    }

    @Override // xn.u, java.io.Flushable
    public final void flush() throws IOException {
        int i6 = this.f25754e;
        Object obj = this.f25756i;
        switch (i6) {
            case 0:
                d dVar = (d) obj;
                dVar.i();
                try {
                    try {
                        ((u) this.f25755h).flush();
                        dVar.k(true);
                        return;
                    } catch (IOException e3) {
                        throw ((d) obj).j(e3);
                    }
                } catch (Throwable th2) {
                    dVar.k(false);
                    throw th2;
                }
            default:
                ((OutputStream) obj).flush();
                return;
        }
    }

    public final String toString() {
        switch (this.f25754e) {
            case 0:
                return "AsyncTimeout.sink(" + ((u) this.f25755h) + ")";
            default:
                return "sink(" + ((OutputStream) this.f25756i) + ")";
        }
    }

    public a(nn.v vVar, a aVar) {
        this.f25756i = vVar;
        this.f25755h = aVar;
    }
}
