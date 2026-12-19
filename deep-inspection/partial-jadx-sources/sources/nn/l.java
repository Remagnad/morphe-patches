package nn;

import java.io.InterruptedIOException;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.SynchronousQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes2.dex */
public final class l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public ThreadPoolExecutor f18428a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayDeque f18429b = new ArrayDeque();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final ArrayDeque f18430c = new ArrayDeque();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayDeque f18431d = new ArrayDeque();

    public final void a(ArrayDeque arrayDeque, Object obj) {
        synchronized (this) {
            if (!arrayDeque.remove(obj)) {
                throw new AssertionError("Call wasn't in-flight!");
            }
        }
        c();
    }

    public final void b(w wVar) {
        a(this.f18430c, wVar);
    }

    /* JADX WARN: Code duplicated, block: B:30:0x007b  */
    /* JADX WARN: Code duplicated, block: B:34:0x0086 A[Catch: all -> 0x00d6, TryCatch #1 {, blocks: (B:32:0x0082, B:34:0x0086, B:35:0x00a4), top: B:60:0x0082 }] */
    /* JADX WARN: Code duplicated, block: B:60:0x0082 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    public final void c() {
        int size;
        int i6;
        w wVar;
        ArrayList arrayList = new ArrayList();
        synchronized (this) {
            Iterator it = this.f18429b.iterator();
            while (true) {
                int i10 = 0;
                if (!it.hasNext()) {
                    break;
                }
                w wVar2 = (w) it.next();
                if (this.f18430c.size() >= 64) {
                    break;
                }
                Iterator it2 = this.f18430c.iterator();
                while (it2.hasNext()) {
                    x xVar = ((w) it2.next()).f18504i;
                    if (!xVar.f18510l && xVar.f18509k.f18512a.f18442d.equals(wVar2.f18504i.f18509k.f18512a.f18442d)) {
                        i10++;
                    }
                }
                if (i10 < 5) {
                    it.remove();
                    arrayList.add(wVar2);
                    this.f18430c.add(wVar2);
                }
            }
            synchronized (this) {
                int size2 = this.f18430c.size() + this.f18431d.size();
            }
            size = arrayList.size();
            for (i6 = 0; i6 < size; i6++) {
                wVar = (w) arrayList.get(i6);
                synchronized (this) {
                    if (this.f18428a == null) {
                        TimeUnit timeUnit = TimeUnit.SECONDS;
                        SynchronousQueue synchronousQueue = new SynchronousQueue();
                        byte[] bArr = on.c.f19545a;
                        this.f18428a = new ThreadPoolExecutor(0, Integer.MAX_VALUE, 60L, timeUnit, synchronousQueue, new on.b("OkHttp Dispatcher", false));
                    }
                    ThreadPoolExecutor threadPoolExecutor = this.f18428a;
                }
                x xVar2 = wVar.f18504i;
                try {
                    try {
                        threadPoolExecutor.execute(wVar);
                    } catch (RejectedExecutionException e3) {
                        InterruptedIOException interruptedIOException = new InterruptedIOException("executor rejected");
                        interruptedIOException.initCause(e3);
                        xVar2.f18508j.getClass();
                        wVar.f18503h.b(xVar2, interruptedIOException);
                        xVar2.f18505e.f18474e.b(wVar);
                    }
                } catch (Throwable th2) {
                    xVar2.f18505e.f18474e.b(wVar);
                    throw th2;
                }
            }
        }
        size = arrayList.size();
        while (i6 < size) {
            wVar = (w) arrayList.get(i6);
            synchronized (this) {
                if (this.f18428a == null) {
                    TimeUnit timeUnit2 = TimeUnit.SECONDS;
                    SynchronousQueue synchronousQueue2 = new SynchronousQueue();
                    byte[] bArr2 = on.c.f19545a;
                    this.f18428a = new ThreadPoolExecutor(0, Integer.MAX_VALUE, 60L, timeUnit2, synchronousQueue2, new on.b("OkHttp Dispatcher", false));
                }
                ThreadPoolExecutor threadPoolExecutor2 = this.f18428a;
                x xVar3 = wVar.f18504i;
                threadPoolExecutor2.execute(wVar);
            }
        }
    }
}
