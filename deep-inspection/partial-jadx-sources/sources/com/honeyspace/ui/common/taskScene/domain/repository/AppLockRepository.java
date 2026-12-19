package com.honeyspace.ui.common.taskScene.domain.repository;

import android.graphics.Bitmap;
import com.android.systemui.shared.recents.model.Task;

/* JADX INFO: loaded from: classes2.dex */
public interface AppLockRepository {
    Bitmap getAppLockBitmap();

    boolean getAppLockEnabled();

    boolean isAppLocked(Task task);

    void setAppLockBitmap(Bitmap bitmap);
}
