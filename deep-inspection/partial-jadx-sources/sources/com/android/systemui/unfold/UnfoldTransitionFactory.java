package com.android.systemui.unfold;

import android.content.Context;
import android.hardware.SensorManager;
import android.hardware.display.DisplayManager;
import android.os.Handler;
import com.android.systemui.shared.launcher.ViewCompat;
import com.android.systemui.unfold.config.UnfoldTransitionConfig;
import com.android.systemui.unfold.updates.FoldProvider;
import com.android.systemui.unfold.updates.screen.ScreenStatusProvider;
import com.android.systemui.unfold.util.CurrentActivityTypeProvider;
import com.samsung.android.gtscell.data.FieldName;
import gi.k;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public final class UnfoldTransitionFactory {
    public static final RemoteUnfoldSharedComponent createRemoteUnfoldSharedComponent(Context context, UnfoldTransitionConfig unfoldTransitionConfig, Executor executor, Handler handler, Executor executor2, String str, DisplayManager displayManager) {
        k.m(context, "context");
        k.m(unfoldTransitionConfig, FieldName.CONFIG);
        k.m(executor, "mainExecutor");
        k.m(handler, "mainHandler");
        k.m(executor2, "singleThreadBgExecutor");
        k.m(str, "tracingTagPrefix");
        k.m(displayManager, "displayManager");
        return DaggerRemoteUnfoldSharedComponent.factory().create(context, unfoldTransitionConfig, executor, handler, executor2, displayManager, str);
    }

    public static final UnfoldSharedComponent createUnfoldSharedComponent(Context context, UnfoldTransitionConfig unfoldTransitionConfig, ScreenStatusProvider screenStatusProvider, FoldProvider foldProvider, CurrentActivityTypeProvider currentActivityTypeProvider, SensorManager sensorManager, Handler handler, Executor executor, Executor executor2, String str, DisplayManager displayManager) {
        k.m(context, "context");
        k.m(unfoldTransitionConfig, FieldName.CONFIG);
        k.m(screenStatusProvider, "screenStatusProvider");
        k.m(foldProvider, "foldProvider");
        k.m(currentActivityTypeProvider, "activityTypeProvider");
        k.m(sensorManager, "sensorManager");
        k.m(handler, "mainHandler");
        k.m(executor, "mainExecutor");
        k.m(executor2, "singleThreadBgExecutor");
        k.m(str, "tracingTagPrefix");
        k.m(displayManager, "displayManager");
        UnfoldSharedComponent.Factory factory = DaggerUnfoldSharedComponent.factory();
        k.l(factory, "factory()");
        return UnfoldSharedComponent.Factory.DefaultImpls.create$default(factory, context, unfoldTransitionConfig, screenStatusProvider, foldProvider, currentActivityTypeProvider, sensorManager, handler, executor, executor2, str, displayManager, null, ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION, null);
    }
}
