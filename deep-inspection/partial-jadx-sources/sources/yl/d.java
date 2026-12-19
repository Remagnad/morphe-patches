package yl;

import java.util.concurrent.ThreadFactory;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: loaded from: classes2.dex */
public final class d implements ThreadFactory {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f26176a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f26177b;

    public d(oc.a aVar) {
        this.f26176a = 0;
        this.f26177b = aVar;
    }

    @Override // java.util.concurrent.ThreadFactory
    public final Thread newThread(Runnable runnable) {
        switch (this.f26176a) {
            case 0:
                Thread thread = new Thread(runnable);
                thread.setPriority(1);
                thread.setDaemon(true);
                return thread;
            default:
                return new Thread(runnable, "BranchThread #" + ((AtomicInteger) this.f26177b).getAndIncrement());
        }
    }

    public d() {
        this.f26176a = 1;
        this.f26177b = new AtomicInteger(1);
    }
}
