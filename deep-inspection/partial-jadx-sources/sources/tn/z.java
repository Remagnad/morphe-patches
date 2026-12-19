package tn;

import java.io.IOException;
import java.io.InterruptedIOException;
import java.util.ArrayDeque;

/* JADX INFO: loaded from: classes2.dex */
public final class z {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public long f23469a = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public long f23470b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f23471c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final u f23472d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ArrayDeque f23473e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f23474f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final y f23475g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final x f23476h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final nn.v f23477i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final nn.v f23478j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public b f23479k;

    public z(int i6, u uVar, boolean z2, boolean z3, nn.o oVar) {
        ArrayDeque arrayDeque = new ArrayDeque();
        this.f23473e = arrayDeque;
        int i10 = 1;
        this.f23477i = new nn.v(i10, this);
        this.f23478j = new nn.v(i10, this);
        this.f23479k = null;
        if (uVar == null) {
            throw new NullPointerException("connection == null");
        }
        this.f23471c = i6;
        this.f23472d = uVar;
        this.f23470b = uVar.f23444u.c();
        y yVar = new y(this, uVar.f23443t.c());
        this.f23475g = yVar;
        x xVar = new x(this);
        this.f23476h = xVar;
        yVar.f23467k = z3;
        xVar.f23461i = z2;
        if (oVar != null) {
            arrayDeque.add(oVar);
        }
        if (e() && oVar != null) {
            throw new IllegalStateException("locally-initiated streams shouldn't have headers yet");
        }
        if (!e() && oVar == null) {
            throw new IllegalStateException("remotely-initiated streams should have headers");
        }
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0017  */
    public final void a() {
        boolean z2;
        boolean zF;
        synchronized (this) {
            y yVar = this.f23475g;
            if (yVar.f23467k || !yVar.f23466j) {
                z2 = false;
            } else {
                x xVar = this.f23476h;
                if (xVar.f23461i || xVar.f23460h) {
                    z2 = true;
                } else {
                    z2 = false;
                }
            }
            zF = f();
        }
        if (z2) {
            c(b.CANCEL);
        } else {
            if (zF) {
                return;
            }
            this.f23472d.a0(this.f23471c);
        }
    }

    public final void b() throws IOException {
        x xVar = this.f23476h;
        if (xVar.f23460h) {
            throw new IOException("stream closed");
        }
        if (xVar.f23461i) {
            throw new IOException("stream finished");
        }
        if (this.f23479k != null) {
            throw new d0(this.f23479k);
        }
    }

    public final void c(b bVar) {
        if (d(bVar)) {
            this.f23472d.w.c0(this.f23471c, bVar);
        }
    }

    public final boolean d(b bVar) {
        synchronized (this) {
            if (this.f23479k != null) {
                return false;
            }
            if (this.f23475g.f23467k && this.f23476h.f23461i) {
                return false;
            }
            this.f23479k = bVar;
            notifyAll();
            this.f23472d.a0(this.f23471c);
            return true;
        }
    }

    public final boolean e() {
        return this.f23472d.f23430e == ((this.f23471c & 1) == 1);
    }

    public final synchronized boolean f() {
        if (this.f23479k != null) {
            return false;
        }
        y yVar = this.f23475g;
        if (yVar.f23467k || yVar.f23466j) {
            x xVar = this.f23476h;
            if ((xVar.f23461i || xVar.f23460h) && this.f23474f) {
                return false;
            }
        }
        return true;
    }

    public final void g() throws InterruptedIOException {
        try {
            wait();
        } catch (InterruptedException unused) {
            Thread.currentThread().interrupt();
            throw new InterruptedIOException();
        }
    }
}
