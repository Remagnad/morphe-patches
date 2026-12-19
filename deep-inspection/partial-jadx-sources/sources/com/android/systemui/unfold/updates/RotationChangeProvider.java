package com.android.systemui.unfold.updates;

import android.content.Context;
import android.hardware.display.DisplayManager;
import android.os.Handler;
import android.os.RemoteException;
import android.view.Display;
import com.android.systemui.unfold.dagger.UnfoldMain;
import com.android.systemui.unfold.util.CallbackController;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import javax.inject.Inject;

/* JADX INFO: loaded from: classes.dex */
public final class RotationChangeProvider implements CallbackController<RotationListener> {
    private final Context context;
    private final RotationDisplayListener displayListener;
    private final DisplayManager displayManager;
    private Integer lastRotation;
    private final List<RotationListener> listeners;
    private final Handler mainHandler;

    public final class RotationDisplayListener implements DisplayManager.DisplayListener {
        public RotationDisplayListener() {
        }

        @Override // android.hardware.display.DisplayManager.DisplayListener
        public void onDisplayAdded(int i6) {
        }

        @Override // android.hardware.display.DisplayManager.DisplayListener
        public void onDisplayChanged(int i6) {
            Integer num;
            Display display = RotationChangeProvider.this.context.getDisplay();
            if (display != null && i6 == display.getDisplayId()) {
                int rotation = display.getRotation();
                if (RotationChangeProvider.this.lastRotation == null || (num = RotationChangeProvider.this.lastRotation) == null || num.intValue() != rotation) {
                    Iterator it = RotationChangeProvider.this.listeners.iterator();
                    while (it.hasNext()) {
                        ((RotationListener) it.next()).onRotationChanged(rotation);
                    }
                    RotationChangeProvider.this.lastRotation = Integer.valueOf(rotation);
                }
            }
        }

        @Override // android.hardware.display.DisplayManager.DisplayListener
        public void onDisplayRemoved(int i6) {
        }
    }

    public interface RotationListener {
        void onRotationChanged(int i6);
    }

    @Inject
    public RotationChangeProvider(DisplayManager displayManager, Context context, @UnfoldMain Handler handler) {
        k.m(displayManager, "displayManager");
        k.m(context, "context");
        k.m(handler, "mainHandler");
        this.displayManager = displayManager;
        this.context = context;
        this.mainHandler = handler;
        this.listeners = new ArrayList();
        this.displayListener = new RotationDisplayListener();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void subscribeToRotation() {
        try {
            this.displayManager.registerDisplayListener(this.displayListener, this.mainHandler);
        } catch (RemoteException e3) {
            RuntimeException runtimeExceptionRethrowFromSystemServer = e3.rethrowFromSystemServer();
            k.l(runtimeExceptionRethrowFromSystemServer, "e.rethrowFromSystemServer()");
            throw runtimeExceptionRethrowFromSystemServer;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void unsubscribeToRotation() {
        try {
            this.displayManager.unregisterDisplayListener(this.displayListener);
        } catch (RemoteException e3) {
            RuntimeException runtimeExceptionRethrowFromSystemServer = e3.rethrowFromSystemServer();
            k.l(runtimeExceptionRethrowFromSystemServer, "e.rethrowFromSystemServer()");
            throw runtimeExceptionRethrowFromSystemServer;
        }
    }

    @Override // com.android.systemui.unfold.util.CallbackController
    public void addCallback(final RotationListener rotationListener) {
        k.m(rotationListener, "listener");
        this.mainHandler.post(new Runnable() { // from class: com.android.systemui.unfold.updates.RotationChangeProvider.addCallback.1
            @Override // java.lang.Runnable
            public final void run() {
                if (RotationChangeProvider.this.listeners.isEmpty()) {
                    RotationChangeProvider.this.subscribeToRotation();
                }
                RotationChangeProvider.this.listeners.add(rotationListener);
            }
        });
    }

    @Override // com.android.systemui.unfold.util.CallbackController
    public void removeCallback(final RotationListener rotationListener) {
        k.m(rotationListener, "listener");
        this.mainHandler.post(new Runnable() { // from class: com.android.systemui.unfold.updates.RotationChangeProvider.removeCallback.1
            @Override // java.lang.Runnable
            public final void run() {
                RotationChangeProvider.this.listeners.remove(rotationListener);
                if (RotationChangeProvider.this.listeners.isEmpty()) {
                    RotationChangeProvider.this.unsubscribeToRotation();
                    RotationChangeProvider.this.lastRotation = null;
                }
            }
        });
    }
}
