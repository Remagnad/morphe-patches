package com.honeyspace.ui.common;

import android.content.Context;
import android.view.Display;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneyGeneratedComponentManagerEntryPoint;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceComponentEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.sdk.HoneyScreenManager;
import dagger.hilt.EntryPoints;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class ScreenManagerUtil {
    public static final ScreenManagerUtil INSTANCE = new ScreenManagerUtil();

    private ScreenManagerUtil() {
    }

    public final HoneyScreenManager getScreenManager(Context context) {
        k.m(context, "context");
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeySpaceComponent = ((HoneyGeneratedComponentManagerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), HoneyGeneratedComponentManagerEntryPoint.class)).getHoneySpaceComponent();
        Display display = context.getDisplay();
        return ((HoneySpaceComponentEntryPoint) EntryPoints.get(honeySpaceComponent.generatedComponent(display != null ? display.getDisplayId() : 0), HoneySpaceComponentEntryPoint.class)).getHoneyScreenManager();
    }
}
