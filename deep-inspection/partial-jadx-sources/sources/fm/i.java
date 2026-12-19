package fm;

import java.util.concurrent.Executor;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes2.dex */
public final class i implements Executor {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final yl.d f11278h = new yl.d();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ThreadPoolExecutor f11279e;

    public i() {
        ThreadPoolExecutor threadPoolExecutor = new ThreadPoolExecutor(6, 6, 5L, TimeUnit.SECONDS, new LinkedBlockingQueue(), f11278h);
        this.f11279e = threadPoolExecutor;
        threadPoolExecutor.allowCoreThreadTimeOut(true);
    }

    @Override // java.util.concurrent.Executor
    public final void execute(Runnable runnable) {
        this.f11279e.execute(runnable);
    }
}
