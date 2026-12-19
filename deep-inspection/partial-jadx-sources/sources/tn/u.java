package tn;

import com.honeyspace.transition.data.AppTransitionParams;
import java.io.Closeable;
import java.io.IOException;
import java.io.InterruptedIOException;
import java.net.Socket;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.ScheduledThreadPoolExecutor;
import java.util.concurrent.SynchronousQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes2.dex */
public final class u implements Closeable {

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final ThreadPoolExecutor f23429z;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f23430e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final p f23431h;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f23433j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f23434k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f23435l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f23436m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final ScheduledThreadPoolExecutor f23437n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final ThreadPoolExecutor f23438o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final qh.a f23439p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f23440q;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public long f23442s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final f.o f23443t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final f.o f23444u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final Socket f23445v;
    public final a0 w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final r f23446x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final LinkedHashSet f23447y;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LinkedHashMap f23432i = new LinkedHashMap();

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public long f23441r = 0;

    static {
        TimeUnit timeUnit = TimeUnit.SECONDS;
        SynchronousQueue synchronousQueue = new SynchronousQueue();
        byte[] bArr = on.c.f19545a;
        f23429z = new ThreadPoolExecutor(0, Integer.MAX_VALUE, 60L, timeUnit, synchronousQueue, new on.b("OkHttp Http2Connection", true));
    }

    public u(n nVar) {
        f.o oVar = new f.o();
        this.f23443t = oVar;
        f.o oVar2 = new f.o();
        this.f23444u = oVar2;
        this.f23447y = new LinkedHashSet();
        this.f23439p = c0.f23362g;
        this.f23430e = true;
        this.f23431h = nVar.f23415e;
        this.f23435l = 3;
        oVar.f(7, 16777216);
        String str = nVar.f23412b;
        this.f23433j = str;
        ScheduledThreadPoolExecutor scheduledThreadPoolExecutor = new ScheduledThreadPoolExecutor(1, new on.b(on.c.k("OkHttp %s Writer", str), false));
        this.f23437n = scheduledThreadPoolExecutor;
        if (nVar.f23416f != 0) {
            q qVar = new q(this, false, 0, 0);
            long j10 = nVar.f23416f;
            scheduledThreadPoolExecutor.scheduleAtFixedRate(qVar, j10, j10, TimeUnit.MILLISECONDS);
        }
        this.f23438o = new ThreadPoolExecutor(0, 1, 60L, TimeUnit.SECONDS, new LinkedBlockingQueue(), new on.b(on.c.k("OkHttp %s Push Observer", str), true));
        oVar2.f(7, 65535);
        oVar2.f(5, AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON);
        this.f23442s = oVar2.c();
        this.f23445v = nVar.f23411a;
        this.w = new a0(nVar.f23414d, true);
        this.f23446x = new r(this, new w(nVar.f23413c, true));
    }

    public final void N(b bVar, b bVar2) throws IOException {
        z[] zVarArr = null;
        try {
            b0(bVar);
            e = null;
        } catch (IOException e3) {
            e = e3;
        }
        synchronized (this) {
            if (!this.f23432i.isEmpty()) {
                zVarArr = (z[]) this.f23432i.values().toArray(new z[this.f23432i.size()]);
                this.f23432i.clear();
            }
        }
        if (zVarArr != null) {
            for (z zVar : zVarArr) {
                try {
                    zVar.c(bVar2);
                } catch (IOException e10) {
                    if (e != null) {
                        e = e10;
                    }
                }
            }
        }
        try {
            this.w.close();
        } catch (IOException e11) {
            if (e == null) {
                e = e11;
            }
        }
        try {
            this.f23445v.close();
        } catch (IOException e12) {
            e = e12;
        }
        this.f23437n.shutdown();
        this.f23438o.shutdown();
        if (e != null) {
            throw e;
        }
    }

    public final void U() {
        try {
            b bVar = b.PROTOCOL_ERROR;
            N(bVar, bVar);
        } catch (IOException unused) {
        }
    }

    public final synchronized z Y(int i6) {
        return (z) this.f23432i.get(Integer.valueOf(i6));
    }

    public final synchronized void Z(on.a aVar) {
        synchronized (this) {
        }
        if (!this.f23436m) {
            this.f23438o.execute(aVar);
        }
    }

    public final synchronized z a0(int i6) {
        z zVar;
        zVar = (z) this.f23432i.remove(Integer.valueOf(i6));
        notifyAll();
        return zVar;
    }

    public final void b0(b bVar) {
        synchronized (this.w) {
            synchronized (this) {
                if (this.f23436m) {
                    return;
                }
                this.f23436m = true;
                this.w.Z(this.f23434k, bVar, on.c.f19545a);
            }
        }
    }

    public final synchronized void c0(long j10) {
        long j11 = this.f23441r + j10;
        this.f23441r = j11;
        if (j11 >= this.f23443t.c() / 2) {
            f0(0, this.f23441r);
            this.f23441r = 0L;
        }
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        N(b.NO_ERROR, b.CANCEL);
    }

    public final void d0(int i6, boolean z2, xn.f fVar, long j10) {
        long j11;
        int iMin;
        long j12;
        if (j10 == 0) {
            this.w.U(z2, i6, fVar, 0);
            return;
        }
        while (j10 > 0) {
            synchronized (this) {
                while (true) {
                    try {
                        j11 = this.f23442s;
                        if (j11 <= 0) {
                            if (!this.f23432i.containsKey(Integer.valueOf(i6))) {
                                throw new IOException("stream closed");
                            }
                            wait();
                        }
                    } catch (InterruptedException unused) {
                        Thread.currentThread().interrupt();
                        throw new InterruptedIOException();
                    }
                    throw th;
                }
                iMin = Math.min((int) Math.min(j10, j11), this.w.f23338j);
                j12 = iMin;
                this.f23442s -= j12;
            }
            j10 -= j12;
            this.w.U(z2 && j10 == 0, i6, fVar, iMin);
        }
    }

    public final void e0(int i6, b bVar) {
        try {
            this.f23437n.execute(new j(this, "OkHttp %s stream %d", new Object[]{this.f23433j, Integer.valueOf(i6)}, i6, bVar, 0));
        } catch (RejectedExecutionException unused) {
        }
    }

    public final void f0(int i6, long j10) {
        try {
            this.f23437n.execute(new k(this, new Object[]{this.f23433j, Integer.valueOf(i6)}, i6, j10));
        } catch (RejectedExecutionException unused) {
        }
    }

    public final void flush() {
        a0 a0Var = this.w;
        synchronized (a0Var) {
            if (a0Var.f23339k) {
                throw new IOException("closed");
            }
            a0Var.f23335e.flush();
        }
    }
}
