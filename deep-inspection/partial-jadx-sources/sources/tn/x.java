package tn;

import com.android.systemui.shared.system.QuickStepContract;
import java.io.InterruptedIOException;

/* JADX INFO: loaded from: classes2.dex */
public final class x implements xn.u {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final xn.f f23459e = new xn.f();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f23460h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f23461i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ z f23462j;

    public x(z zVar) {
        this.f23462j = zVar;
    }

    public final void N(boolean z2) throws InterruptedIOException {
        z zVar;
        long jMin;
        z zVar2;
        synchronized (this.f23462j) {
            this.f23462j.f23478j.i();
            while (true) {
                try {
                    zVar = this.f23462j;
                    if (zVar.f23470b > 0 || this.f23461i || this.f23460h || zVar.f23479k != null) {
                        break;
                    } else {
                        zVar.g();
                    }
                } catch (Throwable th2) {
                    this.f23462j.f23478j.o();
                    throw th2;
                }
            }
            zVar.f23478j.o();
            this.f23462j.b();
            jMin = Math.min(this.f23462j.f23470b, this.f23459e.f25770h);
            zVar2 = this.f23462j;
            zVar2.f23470b -= jMin;
        }
        zVar2.f23478j.i();
        try {
            z zVar3 = this.f23462j;
            zVar3.f23472d.d0(zVar3.f23471c, z2 && jMin == this.f23459e.f25770h, this.f23459e, jMin);
        } finally {
            this.f23462j.f23478j.o();
        }
    }

    @Override // xn.u
    public final void R(xn.f fVar, long j10) throws InterruptedIOException {
        xn.f fVar2 = this.f23459e;
        fVar2.R(fVar, j10);
        while (fVar2.f25770h >= QuickStepContract.SYSUI_STATE_BUBBLES_EXPANDED) {
            N(false);
        }
    }

    @Override // xn.u
    public final xn.x a() {
        return this.f23462j.f23478j;
    }

    @Override // xn.u, java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws InterruptedIOException {
        synchronized (this.f23462j) {
            if (this.f23460h) {
                return;
            }
            z zVar = this.f23462j;
            if (!zVar.f23476h.f23461i) {
                if (this.f23459e.f25770h > 0) {
                    while (this.f23459e.f25770h > 0) {
                        N(true);
                    }
                } else {
                    zVar.f23472d.d0(zVar.f23471c, true, null, 0L);
                }
            }
            synchronized (this.f23462j) {
                this.f23460h = true;
            }
            this.f23462j.f23472d.flush();
            this.f23462j.a();
        }
    }

    @Override // xn.u, java.io.Flushable
    public final void flush() throws InterruptedIOException {
        synchronized (this.f23462j) {
            this.f23462j.b();
        }
        while (this.f23459e.f25770h > 0) {
            N(false);
            this.f23462j.f23472d.flush();
        }
    }
}
