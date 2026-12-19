package com.honeyspace.common.utils;

import android.content.Context;
import com.honeyspace.common.ui.taskbar.TaskbarController;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.sdk.HoneySpaceManager;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.source.PreferenceDataSource;

/* JADX INFO: loaded from: classes.dex */
public interface HoneySpaceUtility {

    public static final class DefaultImpls {
        public static /* synthetic */ CoverSyncHelper getCoverSyncHelper$default(HoneySpaceUtility honeySpaceUtility, Context context, int i6, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getCoverSyncHelper");
            }
            if ((i6 & 1) != 0) {
                context = null;
            }
            return honeySpaceUtility.getCoverSyncHelper(context);
        }

        public static /* synthetic */ HoneySpaceManager getHoneySpaceManager$default(HoneySpaceUtility honeySpaceUtility, int i6, int i10, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getHoneySpaceManager");
            }
            if ((i10 & 1) != 0) {
                i6 = 0;
            }
            return honeySpaceUtility.getHoneySpaceManager(i6);
        }

        public static /* synthetic */ HoneySystemController getHoneySystemController$default(HoneySpaceUtility honeySpaceUtility, int i6, int i10, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getHoneySystemController");
            }
            if ((i10 & 1) != 0) {
                i6 = 0;
            }
            return honeySpaceUtility.getHoneySystemController(i6);
        }

        public static /* synthetic */ PreferenceDataSource getPreferenceDataSource$default(HoneySpaceUtility honeySpaceUtility, int i6, int i10, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getPreferenceDataSource");
            }
            if ((i10 & 1) != 0) {
                i6 = 0;
            }
            return honeySpaceUtility.getPreferenceDataSource(i6);
        }

        public static /* synthetic */ TaskbarController getTaskBarController$default(HoneySpaceUtility honeySpaceUtility, int i6, int i10, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: getTaskBarController");
            }
            if ((i10 & 1) != 0) {
                i6 = 0;
            }
            return honeySpaceUtility.getTaskBarController(i6);
        }
    }

    CoverSyncHelper getCoverSyncHelper(Context context);

    HoneySpaceManager getHoneySpaceManager(int i6);

    HoneySystemController getHoneySystemController(int i6);

    PreferenceDataSource getPreferenceDataSource(int i6);

    TaskbarController getTaskBarController(int i6);

    WindowBounds getWindowBound(Context context);
}
