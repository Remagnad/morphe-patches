package a4;

import android.os.Handler;
import android.os.Looper;
import java.util.LinkedHashSet;
import java.util.concurrent.Callable;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes.dex */
public final class d0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final ExecutorService f53e = Executors.newCachedThreadPool();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final LinkedHashSet f54a = new LinkedHashSet(1);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final LinkedHashSet f55b = new LinkedHashSet(1);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Handler f56c = new Handler(Looper.getMainLooper());

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public volatile b0 f57d = null;

    public d0(Callable callable, boolean z2) {
        if (!z2) {
            f53e.execute(new c0(this, callable));
            return;
        }
        try {
            a((b0) callable.call());
        } catch (Throwable th2) {
            a(new b0(th2));
        }
    }

    public final void a(b0 b0Var) {
        if (this.f57d != null) {
            throw new IllegalStateException("A task may only be set once.");
        }
        this.f57d = b0Var;
        this.f56c.post(new androidx.activity.b(6, this));
    }
}
