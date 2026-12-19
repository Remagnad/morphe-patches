package v0;

import java.util.concurrent.ThreadFactory;

/* JADX INFO: loaded from: classes.dex */
public final class j implements ThreadFactory {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f24187a = "fonts-androidx";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f24188b = 10;

    @Override // java.util.concurrent.ThreadFactory
    public final Thread newThread(Runnable runnable) {
        return new i(runnable, this.f24187a, this.f24188b);
    }
}
