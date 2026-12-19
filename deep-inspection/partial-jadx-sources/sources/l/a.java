package l;

import android.os.Handler;
import android.os.Looper;
import f.t0;

/* JADX INFO: loaded from: classes.dex */
public final class a extends g.b {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static volatile a f16629b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final t0 f16630c = new t0(2);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c f16631a;

    public a() {
        super((g.a) null);
        this.f16631a = new c();
    }

    public static a r() {
        if (f16629b != null) {
            return f16629b;
        }
        synchronized (a.class) {
            if (f16629b == null) {
                f16629b = new a();
            }
        }
        return f16629b;
    }

    public final void q(Runnable runnable) {
        this.f16631a.q(runnable);
    }

    public final boolean s() {
        this.f16631a.getClass();
        return Looper.getMainLooper().getThread() == Thread.currentThread();
    }

    public final void t(Runnable runnable) {
        c cVar = this.f16631a;
        if (cVar.f16635c == null) {
            synchronized (cVar.f16633a) {
                if (cVar.f16635c == null) {
                    cVar.f16635c = Handler.createAsync(Looper.getMainLooper());
                }
            }
        }
        cVar.f16635c.post(runnable);
    }
}
