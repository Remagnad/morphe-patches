package d0;

import com.honeyspace.common.log.LoggingConstants;
import java.util.concurrent.CancellationException;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.ScheduledFuture;
import java.util.concurrent.TimeUnit;
import java.util.concurrent.atomic.AtomicReferenceFieldUpdater;
import java.util.concurrent.locks.LockSupport;
import java.util.logging.Level;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes.dex */
public abstract class h implements t7.a {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final boolean f8245j = Boolean.parseBoolean(System.getProperty("guava.concurrent.generate_cancellation_cause", "false"));

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final Logger f8246k = Logger.getLogger(h.class.getName());

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final g.b f8247l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final Object f8248m;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public volatile Object f8249e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public volatile d f8250h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public volatile g f8251i;

    static {
        g.b fVar;
        try {
            fVar = new e(AtomicReferenceFieldUpdater.newUpdater(g.class, Thread.class, LoggingConstants.VALUE_A), AtomicReferenceFieldUpdater.newUpdater(g.class, g.class, LoggingConstants.VALUE_B), AtomicReferenceFieldUpdater.newUpdater(h.class, g.class, "i"), AtomicReferenceFieldUpdater.newUpdater(h.class, d.class, "h"), AtomicReferenceFieldUpdater.newUpdater(h.class, Object.class, "e"));
            th = null;
        } catch (Throwable th2) {
            th = th2;
            fVar = new f();
        }
        f8247l = fVar;
        if (th != null) {
            f8246k.log(Level.SEVERE, "SafeAtomicHelper is broken!", th);
        }
        f8248m = new Object();
    }

    public static void b(h hVar) {
        g gVar;
        d dVar;
        do {
            gVar = hVar.f8251i;
        } while (!f8247l.c(hVar, gVar, g.f8242c));
        while (gVar != null) {
            Thread thread = gVar.f8243a;
            if (thread != null) {
                gVar.f8243a = null;
                LockSupport.unpark(thread);
            }
            gVar = gVar.f8244b;
        }
        do {
            dVar = hVar.f8250h;
        } while (!f8247l.a(hVar, dVar));
        d dVar2 = null;
        while (dVar != null) {
            d dVar3 = dVar.f8236a;
            dVar.f8236a = dVar2;
            dVar2 = dVar;
            dVar = dVar3;
        }
        while (dVar2 != null) {
            dVar2 = dVar2.f8236a;
            try {
                throw null;
            } catch (RuntimeException e3) {
                f8246k.log(Level.SEVERE, "RuntimeException while executing runnable null with executor null", (Throwable) e3);
            }
        }
    }

    public static Object c(Object obj) throws ExecutionException {
        if (obj instanceof a) {
            Throwable th2 = ((a) obj).f8232a;
            CancellationException cancellationException = new CancellationException("Task was cancelled.");
            cancellationException.initCause(th2);
            throw cancellationException;
        }
        if (obj instanceof c) {
            throw new ExecutionException(((c) obj).f8234a);
        }
        if (obj == f8248m) {
            return null;
        }
        return obj;
    }

    public final void a(StringBuilder sb2) {
        Object obj;
        boolean z2 = false;
        while (true) {
            try {
                try {
                    obj = get();
                    break;
                } catch (InterruptedException unused) {
                    z2 = true;
                } catch (Throwable th2) {
                    if (z2) {
                        Thread.currentThread().interrupt();
                    }
                    throw th2;
                }
            } catch (CancellationException unused2) {
                sb2.append("CANCELLED");
                return;
            } catch (RuntimeException e3) {
                sb2.append("UNKNOWN, cause=[");
                sb2.append(e3.getClass());
                sb2.append(" thrown from get()]");
                return;
            } catch (ExecutionException e10) {
                sb2.append("FAILURE, cause=[");
                sb2.append(e10.getCause());
                sb2.append("]");
                return;
            }
        }
        if (z2) {
            Thread.currentThread().interrupt();
        }
        sb2.append("SUCCESS, result=[");
        sb2.append(obj == this ? "this future" : String.valueOf(obj));
        sb2.append("]");
    }

    @Override // java.util.concurrent.Future
    public final boolean cancel(boolean z2) {
        a aVar;
        Object obj = this.f8249e;
        if ((obj == null) | false) {
            if (f8245j) {
                aVar = new a(new CancellationException("Future.cancel() was called."), z2);
            } else {
                aVar = z2 ? a.f8230b : a.f8231c;
            }
            if (f8247l.b(this, obj, aVar)) {
                b(this);
                return true;
            }
        }
        return false;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public String d() {
        if (!(this instanceof ScheduledFuture)) {
            return null;
        }
        return "remaining delay=[" + ((ScheduledFuture) this).getDelay(TimeUnit.MILLISECONDS) + " ms]";
    }

    public final void e(g gVar) {
        gVar.f8243a = null;
        while (true) {
            g gVar2 = this.f8251i;
            if (gVar2 == g.f8242c) {
                return;
            }
            g gVar3 = null;
            while (gVar2 != null) {
                g gVar4 = gVar2.f8244b;
                if (gVar2.f8243a != null) {
                    gVar3 = gVar2;
                } else if (gVar3 != null) {
                    gVar3.f8244b = gVar4;
                    if (gVar3.f8243a == null) {
                    }
                } else if (!f8247l.c(this, gVar2, gVar4)) {
                }
                gVar2 = gVar4;
            }
            return;
        }
    }

    /* JADX WARN: Code duplicated, block: B:45:0x0098  */
    /* JADX WARN: Code duplicated, block: B:47:0x009c  */
    /* JADX WARN: Code duplicated, block: B:48:0x009e  */
    /* JADX WARN: Code duplicated, block: B:53:0x00a7  */
    /* JADX WARN: Code duplicated, block: B:55:0x00ad A[EDGE_INSN: B:55:0x00ad->B:56:0x00b3 BREAK  A[LOOP:0: B:21:0x003e->B:85:?]] */
    /* JADX WARN: Code duplicated, block: B:59:0x00bc  */
    /* JADX WARN: Code duplicated, block: B:61:0x00f0  */
    /* JADX WARN: Code duplicated, block: B:63:0x0108  */
    /* JADX WARN: Code duplicated, block: B:68:0x0110  */
    /* JADX WARN: Code duplicated, block: B:70:0x0127  */
    /* JADX WARN: Code duplicated, block: B:73:0x0133  */
    /* JADX WARN: Code duplicated, block: B:77:0x0153  */
    /* JADX WARN: Code duplicated, block: B:79:0x015f  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:55:0x00ad -> B:56:0x00b3). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    @Override // java.util.concurrent.Future
    public final java.lang.Object get(long r18, java.util.concurrent.TimeUnit r20) {
        /*
            Method dump skipped, instruction units count: 369
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: d0.h.get(long, java.util.concurrent.TimeUnit):java.lang.Object");
    }

    @Override // java.util.concurrent.Future
    public final boolean isCancelled() {
        return this.f8249e instanceof a;
    }

    @Override // java.util.concurrent.Future
    public final boolean isDone() {
        return (this.f8249e != null) & true;
    }

    public final String toString() {
        String strD;
        StringBuilder sb2 = new StringBuilder();
        sb2.append(super.toString());
        sb2.append("[status=");
        if (this.f8249e instanceof a) {
            sb2.append("CANCELLED");
        } else if (isDone()) {
            a(sb2);
        } else {
            try {
                strD = d();
            } catch (RuntimeException e3) {
                strD = "Exception thrown from implementation: " + e3.getClass();
            }
            if (strD != null && !strD.isEmpty()) {
                sb2.append("PENDING, info=[");
                sb2.append(strD);
                sb2.append("]");
            } else if (isDone()) {
                a(sb2);
            } else {
                sb2.append("PENDING");
            }
        }
        sb2.append("]");
        return sb2.toString();
    }

    @Override // java.util.concurrent.Future
    public final Object get() throws InterruptedException {
        Object obj;
        if (!Thread.interrupted()) {
            Object obj2 = this.f8249e;
            if ((obj2 != null) & true) {
                return c(obj2);
            }
            g gVar = this.f8251i;
            g gVar2 = g.f8242c;
            if (gVar != gVar2) {
                g gVar3 = new g();
                do {
                    g.b bVar = f8247l;
                    bVar.o(gVar3, gVar);
                    if (bVar.c(this, gVar, gVar3)) {
                        do {
                            LockSupport.park(this);
                            if (!Thread.interrupted()) {
                                obj = this.f8249e;
                            } else {
                                e(gVar3);
                                throw new InterruptedException();
                            }
                        } while (!((obj != null) & true));
                        return c(obj);
                    }
                    gVar = this.f8251i;
                } while (gVar != gVar2);
            }
            return c(this.f8249e);
        }
        throw new InterruptedException();
    }
}
