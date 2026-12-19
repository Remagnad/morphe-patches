package com.honeyspace.sdk.database;

import android.appwidget.AppWidgetHost;
import android.os.UserHandle;
import kotlin.coroutines.Continuation;
import mm.n;

/* JADX INFO: loaded from: classes.dex */
public interface DataSanitizer {

    public static final class DefaultImpls {
        public static /* synthetic */ void updateWrongContainerItemsForFold$default(DataSanitizer dataSanitizer, boolean z2, int i6, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: updateWrongContainerItemsForFold");
            }
            if ((i6 & 1) != 0) {
                z2 = false;
            }
            dataSanitizer.updateWrongContainerItemsForFold(z2);
        }
    }

    void sanitize();

    void sanitizeAppWidget(AppWidgetHost appWidgetHost);

    void sanitizeDeepShortcut();

    Object updateDeepShortcutPinnedState(UserHandle userHandle, Continuation<? super n> continuation);

    void updateWrongContainerItemsForFold(boolean z2);
}
