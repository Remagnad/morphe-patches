package hk;

import android.os.HandlerThread;

/* JADX INFO: loaded from: classes2.dex */
public abstract class q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final v f13906a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final v f13907b;

    static {
        HandlerThread handlerThread = new HandlerThread("model-loader", 10);
        handlerThread.start();
        f13906a = new v(handlerThread.getLooper());
        HandlerThread handlerThread2 = new HandlerThread("binder-loader", 10);
        handlerThread2.start();
        f13907b = new v(handlerThread2.getLooper());
    }
}
