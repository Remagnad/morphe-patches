package l;

import android.os.Handler;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes.dex */
public final class c extends g.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f16633a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ExecutorService f16634b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public volatile Handler f16635c;

    public c() {
        super((g.a) null);
        this.f16633a = new Object();
        this.f16634b = Executors.newFixedThreadPool(4, new b());
    }

    public final void q(Runnable runnable) {
        this.f16634b.execute(runnable);
    }
}
