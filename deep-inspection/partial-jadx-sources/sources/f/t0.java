package f;

import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public final class t0 implements Executor {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f10106e;

    @Override // java.util.concurrent.Executor
    public final void execute(Runnable runnable) {
        switch (this.f10106e) {
            case 0:
                new Thread(runnable).start();
                break;
            default:
                l.a.r().q(runnable);
                break;
        }
    }
}
