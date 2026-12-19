package nn;

import java.lang.ref.Reference;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.concurrent.SynchronousQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes2.dex */
public final class h {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final ThreadPoolExecutor f18401g;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f18402a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f18403b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final androidx.activity.e f18404c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayDeque f18405d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final r6.c f18406e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f18407f;

    static {
        TimeUnit timeUnit = TimeUnit.SECONDS;
        SynchronousQueue synchronousQueue = new SynchronousQueue();
        byte[] bArr = on.c.f19545a;
        f18401g = new ThreadPoolExecutor(0, Integer.MAX_VALUE, 60L, timeUnit, synchronousQueue, new on.b("OkHttp ConnectionPool", true));
    }

    public h() {
        TimeUnit timeUnit = TimeUnit.MINUTES;
        this.f18404c = new androidx.activity.e(28, this);
        this.f18405d = new ArrayDeque();
        this.f18406e = new r6.c(15);
        this.f18402a = 5;
        this.f18403b = timeUnit.toNanos(5L);
    }

    public final int a(qn.b bVar, long j10) {
        ArrayList arrayList = bVar.f21052n;
        int i6 = 0;
        while (i6 < arrayList.size()) {
            Reference reference = (Reference) arrayList.get(i6);
            if (reference.get() != null) {
                i6++;
            } else {
                un.h.f24158a.m(((qn.d) reference).f21056a, "A connection to " + bVar.f21041c.f18367a.f18323a + " was leaked. Did you forget to close a response body?");
                arrayList.remove(i6);
                bVar.f21049k = true;
                if (arrayList.isEmpty()) {
                    bVar.f21053o = j10 - this.f18403b;
                    return 0;
                }
            }
        }
        return arrayList.size();
    }
}
