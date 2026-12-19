package com.android.systemui.unfold.system;

import android.content.Context;
import android.hardware.devicestate.DeviceStateManager;
import com.android.systemui.unfold.updates.FoldProvider;
import gi.k;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.Executor;
import java.util.function.Consumer;
import javax.inject.Inject;
import javax.inject.Singleton;

/* JADX INFO: loaded from: classes.dex */
@Singleton
public final class DeviceStateManagerFoldProvider implements FoldProvider {
    private final Map<FoldProvider.FoldCallback, DeviceStateManager.DeviceStateCallback> callbacks;
    private final Context context;
    private final DeviceStateManager deviceStateManager;

    public final class FoldStateListener extends DeviceStateManager.FoldStateListener {
        final /* synthetic */ DeviceStateManagerFoldProvider this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public FoldStateListener(DeviceStateManagerFoldProvider deviceStateManagerFoldProvider, Context context, final FoldProvider.FoldCallback foldCallback) {
            super(context, new Consumer() { // from class: com.android.systemui.unfold.system.DeviceStateManagerFoldProvider.FoldStateListener.1
                @Override // java.util.function.Consumer
                public final void accept(Boolean bool) {
                    FoldProvider.FoldCallback foldCallback2 = foldCallback;
                    k.l(bool, "it");
                    foldCallback2.onFoldUpdated(bool.booleanValue());
                }
            });
            k.m(context, "context");
            k.m(foldCallback, "listener");
            this.this$0 = deviceStateManagerFoldProvider;
        }
    }

    @Inject
    public DeviceStateManagerFoldProvider(DeviceStateManager deviceStateManager, Context context) {
        k.m(deviceStateManager, "deviceStateManager");
        k.m(context, "context");
        this.deviceStateManager = deviceStateManager;
        this.context = context;
        this.callbacks = new HashMap();
    }

    @Override // com.android.systemui.unfold.updates.FoldProvider
    public void registerCallback(FoldProvider.FoldCallback foldCallback, Executor executor) {
        k.m(foldCallback, "callback");
        k.m(executor, "executor");
        DeviceStateManager.DeviceStateCallback foldStateListener = new FoldStateListener(this, this.context, foldCallback);
        this.deviceStateManager.registerCallback(executor, foldStateListener);
        this.callbacks.put(foldCallback, foldStateListener);
    }

    @Override // com.android.systemui.unfold.updates.FoldProvider
    public void unregisterCallback(FoldProvider.FoldCallback foldCallback) {
        k.m(foldCallback, "callback");
        DeviceStateManager.DeviceStateCallback deviceStateCallbackRemove = this.callbacks.remove(foldCallback);
        if (deviceStateCallbackRemove != null) {
            this.deviceStateManager.unregisterCallback(deviceStateCallbackRemove);
        }
    }
}
