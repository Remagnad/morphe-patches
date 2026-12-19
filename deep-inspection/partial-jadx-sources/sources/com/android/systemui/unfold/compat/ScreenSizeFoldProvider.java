package com.android.systemui.unfold.compat;

import android.content.Context;
import android.content.res.Configuration;
import com.android.systemui.unfold.updates.FoldProvider;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public final class ScreenSizeFoldProvider implements FoldProvider {
    private List<FoldProvider.FoldCallback> callbacks;
    private boolean isFolded;

    public ScreenSizeFoldProvider(Context context) {
        k.m(context, "context");
        this.callbacks = new ArrayList();
        Configuration configuration = context.getResources().getConfiguration();
        k.l(configuration, "context.resources.configuration");
        onConfigurationChange(configuration);
    }

    public final void onConfigurationChange(Configuration configuration) {
        k.m(configuration, "newConfig");
        boolean z2 = configuration.smallestScreenWidthDp < 600;
        if (z2 == this.isFolded) {
            return;
        }
        this.isFolded = z2;
        Iterator<T> it = this.callbacks.iterator();
        while (it.hasNext()) {
            ((FoldProvider.FoldCallback) it.next()).onFoldUpdated(this.isFolded);
        }
    }

    @Override // com.android.systemui.unfold.updates.FoldProvider
    public void registerCallback(FoldProvider.FoldCallback foldCallback, Executor executor) {
        k.m(foldCallback, "callback");
        k.m(executor, "executor");
        this.callbacks.add(foldCallback);
        foldCallback.onFoldUpdated(this.isFolded);
    }

    @Override // com.android.systemui.unfold.updates.FoldProvider
    public void unregisterCallback(FoldProvider.FoldCallback foldCallback) {
        k.m(foldCallback, "callback");
        this.callbacks.remove(foldCallback);
    }
}
