package t2;

import android.view.Choreographer;
import kotlinx.coroutines.CancellableContinuation;
import kotlinx.coroutines.android.HandlerDispatcherKt;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class f implements Choreographer.FrameCallback {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f22729e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f22730h;

    public /* synthetic */ f(int i6, Object obj) {
        this.f22729e = i6;
        this.f22730h = obj;
    }

    @Override // android.view.Choreographer.FrameCallback
    public final void doFrame(long j10) {
        int i6 = this.f22729e;
        Object obj = this.f22730h;
        switch (i6) {
            case 0:
                ((Runnable) obj).run();
                break;
            default:
                HandlerDispatcherKt.m200postFrameCallback$lambda6((CancellableContinuation) obj, j10);
                break;
        }
    }
}
