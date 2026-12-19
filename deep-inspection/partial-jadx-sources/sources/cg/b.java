package cg;

import gi.k;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes2.dex */
public final class b implements a {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static volatile b f4602c;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final zf.a f4603a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ExecutorService f4604b;

    public b(zf.b bVar) {
        this.f4603a = bVar;
        ExecutorService executorServiceNewSingleThreadExecutor = Executors.newSingleThreadExecutor();
        k.l(executorServiceNewSingleThreadExecutor, "newSingleThreadExecutor()");
        this.f4604b = executorServiceNewSingleThreadExecutor;
    }
}
