package com.android.systemui.unfold.updates;

import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes.dex */
public interface FoldProvider {

    public interface FoldCallback {
        void onFoldUpdated(boolean z2);
    }

    void registerCallback(FoldCallback foldCallback, Executor executor);

    void unregisterCallback(FoldCallback foldCallback);
}
