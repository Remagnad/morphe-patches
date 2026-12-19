package f;

import java.util.ArrayDeque;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public final class s0 implements Executor {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f10099e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Executor f10100h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Runnable f10101i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Object f10102j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ArrayDeque f10103k;

    public s0(Executor executor, int i6) {
        this.f10099e = i6;
        if (i6 != 1) {
            this.f10102j = new Object();
            this.f10103k = new ArrayDeque();
            this.f10100h = executor;
        } else {
            gi.k.m(executor, "executor");
            this.f10100h = executor;
            this.f10103k = new ArrayDeque();
            this.f10102j = new Object();
        }
    }

    public final void a() {
        switch (this.f10099e) {
            case 0:
                synchronized (this.f10102j) {
                    Runnable runnable = (Runnable) this.f10103k.poll();
                    this.f10101i = runnable;
                    if (runnable != null) {
                        this.f10100h.execute(runnable);
                    }
                    break;
                }
                return;
            default:
                synchronized (this.f10102j) {
                    Object objPoll = this.f10103k.poll();
                    Runnable runnable2 = (Runnable) objPoll;
                    this.f10101i = runnable2;
                    if (objPoll != null) {
                        this.f10100h.execute(runnable2);
                    }
                    break;
                }
                return;
        }
    }

    @Override // java.util.concurrent.Executor
    public final void execute(Runnable runnable) {
        switch (this.f10099e) {
            case 0:
                synchronized (this.f10102j) {
                    this.f10103k.add(new e(1, this, runnable));
                    if (this.f10101i == null) {
                        a();
                    }
                    break;
                }
                return;
            default:
                gi.k.m(runnable, "command");
                synchronized (this.f10102j) {
                    this.f10103k.offer(new e(11, runnable, this));
                    if (this.f10101i == null) {
                        a();
                    }
                    break;
                }
                return;
        }
    }
}
