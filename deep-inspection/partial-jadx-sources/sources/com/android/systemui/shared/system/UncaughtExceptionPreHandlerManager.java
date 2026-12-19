package com.android.systemui.shared.system;

import android.util.Log;
import gi.k;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.CopyOnWriteArrayList;
import javax.inject.Inject;
import javax.inject.Singleton;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class UncaughtExceptionPreHandlerManager {
    private final List<Thread.UncaughtExceptionHandler> handlers = new CopyOnWriteArrayList();
    private final GlobalUncaughtExceptionHandler globalUncaughtExceptionPreHandler = new GlobalUncaughtExceptionHandler();

    public final class GlobalUncaughtExceptionHandler implements Thread.UncaughtExceptionHandler {
        public GlobalUncaughtExceptionHandler() {
        }

        @Override // java.lang.Thread.UncaughtExceptionHandler
        public void uncaughtException(Thread thread, Throwable th2) {
            UncaughtExceptionPreHandlerManager.this.handleUncaughtException(thread, th2);
        }
    }

    @Inject
    public UncaughtExceptionPreHandlerManager() {
    }

    private final void addHandler(Thread.UncaughtExceptionHandler uncaughtExceptionHandler) {
        if (this.handlers.contains(uncaughtExceptionHandler)) {
            return;
        }
        this.handlers.add(uncaughtExceptionHandler);
    }

    private final void checkGlobalHandlerSetup() {
        Thread.UncaughtExceptionHandler uncaughtExceptionPreHandler = Thread.getUncaughtExceptionPreHandler();
        if (k.d(uncaughtExceptionPreHandler, this.globalUncaughtExceptionPreHandler)) {
            return;
        }
        if (uncaughtExceptionPreHandler instanceof GlobalUncaughtExceptionHandler) {
            throw new IllegalStateException("Two UncaughtExceptionPreHandlerManagers created");
        }
        if (uncaughtExceptionPreHandler != null) {
            addHandler(uncaughtExceptionPreHandler);
        }
        Thread.setUncaughtExceptionPreHandler(this.globalUncaughtExceptionPreHandler);
    }

    public final void handleUncaughtException(Thread thread, Throwable th2) {
        Iterator<Thread.UncaughtExceptionHandler> it = this.handlers.iterator();
        while (it.hasNext()) {
            try {
                it.next().uncaughtException(thread, th2);
            } catch (Exception e3) {
                Log.wtf("Uncaught exception pre-handler error", e3);
            }
        }
    }

    public final void registerHandler(Thread.UncaughtExceptionHandler uncaughtExceptionHandler) {
        k.m(uncaughtExceptionHandler, "handler");
        checkGlobalHandlerSetup();
        addHandler(uncaughtExceptionHandler);
    }
}
