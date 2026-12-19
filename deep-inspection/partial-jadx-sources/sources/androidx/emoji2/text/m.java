package androidx.emoji2.text;

import java.util.concurrent.ThreadPoolExecutor;
import w8.h0;

/* JADX INFO: loaded from: classes.dex */
public final class m extends uh.a {

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final /* synthetic */ uh.a f1983t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final /* synthetic */ ThreadPoolExecutor f1984u;

    public m(uh.a aVar, ThreadPoolExecutor threadPoolExecutor) {
        this.f1983t = aVar;
        this.f1984u = threadPoolExecutor;
    }

    @Override // uh.a
    public final void S(Throwable th2) {
        ThreadPoolExecutor threadPoolExecutor = this.f1984u;
        try {
            this.f1983t.S(th2);
        } finally {
            threadPoolExecutor.shutdown();
        }
    }

    @Override // uh.a
    public final void T(h0 h0Var) {
        ThreadPoolExecutor threadPoolExecutor = this.f1984u;
        try {
            this.f1983t.T(h0Var);
        } finally {
            threadPoolExecutor.shutdown();
        }
    }
}
