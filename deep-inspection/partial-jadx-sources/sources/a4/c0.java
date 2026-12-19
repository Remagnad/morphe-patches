package a4;

import java.util.concurrent.Callable;
import java.util.concurrent.ExecutionException;
import java.util.concurrent.FutureTask;

/* JADX INFO: loaded from: classes.dex */
public final class c0 extends FutureTask {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ d0 f51e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public c0(d0 d0Var, Callable callable) {
        super(callable);
        this.f51e = d0Var;
    }

    @Override // java.util.concurrent.FutureTask
    public final void done() {
        d0 d0Var = this.f51e;
        if (isCancelled()) {
            return;
        }
        try {
            d0Var.a((b0) get());
        } catch (InterruptedException | ExecutionException e3) {
            d0Var.a(new b0(e3));
        }
    }
}
