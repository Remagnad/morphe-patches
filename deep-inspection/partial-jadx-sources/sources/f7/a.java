package f7;

import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.Executor;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f10373b = new a(new ThreadPoolExecutor(1, 1, 0, TimeUnit.SECONDS, new ArrayBlockingQueue(50), new androidx.emoji2.text.a("SetupCompatServiceInvoker", 1)));

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Executor f10374a;

    public a(ThreadPoolExecutor threadPoolExecutor) {
        this.f10374a = threadPoolExecutor;
    }
}
