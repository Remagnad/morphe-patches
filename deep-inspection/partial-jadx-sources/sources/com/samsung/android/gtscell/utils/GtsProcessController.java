package com.samsung.android.gtscell.utils;

import android.app.ActivityManager;
import android.content.Context;
import android.os.Binder;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.Process;
import com.samsung.android.gtscell.log.GLogger;
import gi.k;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.concurrent.atomic.AtomicInteger;
import mm.h;
import mm.l;
import mm.n;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
public final class GtsProcessController {
    private static final long TIMEOUT = 30000;
    private static GtsTimer timer;
    public static final GtsProcessController INSTANCE = new GtsProcessController();
    private static final IBinder token = new Binder();
    private static final AtomicBoolean forcingToImportant = new AtomicBoolean(false);
    private static final AtomicBoolean shouldCheckPermission = new AtomicBoolean(true);
    private static final AtomicInteger permissionState = new AtomicInteger(-1);

    private GtsProcessController() {
    }

    private final ActivityManager getActivityManager(Context context) {
        Object systemService = context.getSystemService("activity");
        if (systemService != null) {
            return (ActivityManager) systemService;
        }
        throw new l("null cannot be cast to non-null type android.app.ActivityManager");
    }

    public final void setProcessImportant(final Context context, final boolean z2) {
        Object objN;
        k.n(context, "context");
        if (Config.INSTANCE.isSamsungDevice()) {
            if (shouldCheckPermission.getAndSet(false)) {
                permissionState.set(context.checkSelfPermission("android.permission.SET_PROCESS_LIMIT"));
            }
            if (permissionState.get() == 0) {
                try {
                    AtomicBoolean atomicBoolean = forcingToImportant;
                    if (atomicBoolean.compareAndSet(!z2, z2)) {
                        GLogger.Companion.getGlobal().info("setProcessImportant isForeground:" + z2, new Object[0]);
                        Context applicationContext = context.getApplicationContext();
                        k.i(applicationContext, "context.applicationContext");
                        final ActivityManager activityManager = getActivityManager(applicationContext);
                        activityManager.semSetProcessImportant(token, Process.myPid(), z2);
                        if (z2) {
                            GtsTimer gtsTimer = new GtsTimer(new Handler(Looper.getMainLooper()), TIMEOUT, new Runnable() { // from class: com.samsung.android.gtscell.utils.GtsProcessController$setProcessImportant$$inlined$runCatching$lambda$1
                                @Override // java.lang.Runnable
                                public void run() {
                                    synchronized (this) {
                                        GLogger.Companion.getGlobal().info("timer expired", new Object[0]);
                                        ActivityManager activityManager2 = activityManager;
                                        GtsProcessController gtsProcessController = this;
                                        activityManager2.semSetProcessImportant(GtsProcessController.token, Process.myPid(), false);
                                        GtsProcessController gtsProcessController2 = this;
                                        GtsProcessController.forcingToImportant.set(false);
                                    }
                                }
                            });
                            gtsTimer.start();
                            timer = gtsTimer;
                        } else {
                            GtsTimer gtsTimer2 = timer;
                            if (gtsTimer2 != null) {
                                gtsTimer2.stop();
                            }
                            timer = null;
                        }
                    } else if (z2 && atomicBoolean.get()) {
                        GLogger.Companion.getGlobal().info("timer refresh", new Object[0]);
                        GtsTimer gtsTimer3 = timer;
                        if (gtsTimer3 != null) {
                            gtsTimer3.refresh();
                        }
                    }
                    objN = n.f17980a;
                } catch (Throwable th2) {
                    objN = a.n(th2);
                }
                Throwable thA = h.a(objN);
                if (thA == null) {
                    return;
                }
                GLogger.Companion.getGlobal().error(thA, "setProcessImportant", new Object[0]);
            }
        }
    }
}
