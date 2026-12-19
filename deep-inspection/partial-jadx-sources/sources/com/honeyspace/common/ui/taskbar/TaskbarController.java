package com.honeyspace.common.ui.taskbar;

/* JADX INFO: loaded from: classes.dex */
public interface TaskbarController {

    public static final class DefaultImpls {
        public static /* synthetic */ void extendTaskbarHeight$default(TaskbarController taskbarController, boolean z2, int i6, int i10, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: extendTaskbarHeight");
            }
            if ((i10 & 2) != 0) {
                i6 = 0;
            }
            taskbarController.extendTaskbarHeight(z2, i6);
        }

        public static void moveHintDistance(TaskbarController taskbarController, int i6, int i10, int i11, int i12) {
        }

        public static void onIMEWindowStatusChanged(TaskbarController taskbarController, long j10, int i6, int i10) {
        }

        public static void resetHintVI(TaskbarController taskbarController) {
        }

        public static void updateTaskbarAvailable(TaskbarController taskbarController, boolean z2) {
        }
    }

    void destroy();

    void extendTaskbarHeight(boolean z2, int i6);

    boolean getSearcleAvailable();

    void initialize();

    boolean isStashTipsShowing();

    void moveHintDistance(int i6, int i10, int i11, int i12);

    boolean needUnStash();

    void onIMEWindowStatusChanged(long j10, int i6, int i10);

    void resetHintVI();

    void taskbarPerformed();

    void unStash();

    void updateFloatingGestureProgress(float f10);

    void updateTaskbarAvailable(boolean z2);

    void updateTaskbarState(int i6, boolean z2);
}
