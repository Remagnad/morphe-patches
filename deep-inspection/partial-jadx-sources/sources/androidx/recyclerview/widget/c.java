package androidx.recyclerview.widget;

import java.util.concurrent.Executor;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Object f3128c = new Object();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static ExecutorService f3129d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Executor f3130a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final gi.k f3131b;

    public c(nb.a aVar) {
        this.f3131b = aVar;
    }

    public final fe.g a() {
        if (this.f3130a == null) {
            synchronized (f3128c) {
                try {
                    if (f3129d == null) {
                        f3129d = Executors.newFixedThreadPool(2);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            this.f3130a = f3129d;
        }
        return new fe.g(null, this.f3130a, this.f3131b, 8);
    }
}
