package t;

import android.support.v4.media.n;
import gi.k;
import java.util.ArrayList;
import java.util.concurrent.atomic.AtomicReference;

/* JADX INFO: loaded from: classes.dex */
public abstract class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final n f22693a = new n(3, (Object) null);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final Object f22694b = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final ArrayList f22695c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final AtomicReference f22696d;

    static {
        e eVar = e.f22669k;
        new ArrayList();
        f22695c = new ArrayList();
        b bVar = new b();
        eVar.t();
        AtomicReference atomicReference = new AtomicReference(bVar);
        f22696d = atomicReference;
        Object obj = atomicReference.get();
        k.l(obj, "currentGlobalSnapshot.get()");
    }

    public static final c a() {
        r.d dVar = (r.d) ((AtomicReference) f22693a.f587h).get();
        long id2 = Thread.currentThread().getId();
        int i6 = -1;
        int i10 = dVar.f21076a - 1;
        if (i10 != -1) {
            long[] jArr = dVar.f21077b;
            int i11 = 0;
            if (i10 != 0) {
                while (true) {
                    if (i11 > i10) {
                        i6 = -(i11 + 1);
                        break;
                    }
                    i6 = (i11 + i10) >>> 1;
                    long j10 = jArr[i6] - id2;
                    if (j10 >= 0) {
                        if (j10 <= 0) {
                            break;
                        }
                        i10 = i6 - 1;
                    } else {
                        i11 = i6 + 1;
                    }
                }
            } else {
                long j11 = jArr[0];
                if (j11 == id2) {
                    i6 = 0;
                } else if (j11 > id2) {
                    i6 = -2;
                }
            }
        }
        c cVar = (c) (i6 >= 0 ? dVar.f21078c[i6] : null);
        if (cVar != null) {
            return cVar;
        }
        Object obj = f22696d.get();
        k.l(obj, "currentGlobalSnapshot.get()");
        return (c) obj;
    }
}
