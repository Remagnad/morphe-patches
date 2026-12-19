package f7;

import android.content.Context;
import android.os.Bundle;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.RejectedExecutionException;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static f f10395e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f10397a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ExecutorService f10398b = (ExecutorService) a.f10373b.f10374a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f10399c = f10396f;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final j7.a f10394d = new j7.a("SetupCompatServiceInvoker", 0);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final long f10396f = TimeUnit.SECONDS.toMillis(10);

    public f(Context context) {
        this.f10397a = context;
    }

    public static synchronized f a(Context context) {
        if (f10395e == null) {
            f10395e = new f(context.getApplicationContext());
        }
        return f10395e;
    }

    public final void b(int i6, Bundle bundle) {
        try {
            this.f10398b.execute(new t2.a(this, i6, bundle, 1));
        } catch (RejectedExecutionException e3) {
            f10394d.b(String.format("Metric of type %d dropped since queue is full.", Integer.valueOf(i6)), e3);
        }
    }
}
