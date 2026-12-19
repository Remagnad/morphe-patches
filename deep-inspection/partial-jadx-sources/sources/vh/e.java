package vh;

import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.support.v4.media.n;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes2.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Uri f24566a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Executor f24567b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final n0.f f24568c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final d f24569d = new d(this, new Handler(Looper.getMainLooper()));

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ n f24570e;

    public e(n nVar, Uri uri, Executor executor, n0.f fVar) {
        this.f24570e = nVar;
        this.f24566a = uri;
        this.f24567b = executor;
        this.f24568c = fVar;
    }
}
