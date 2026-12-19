package com.android.systemui.plugins.qs;

/* JADX INFO: loaded from: classes.dex */
public interface QSContainerController {

    public static final class DefaultImpls {
        public static void setCustomizerShowing(QSContainerController qSContainerController, boolean z2) {
            qSContainerController.setCustomizerShowing(z2, 0L);
        }
    }

    void setCustomizerAnimating(boolean z2);

    void setCustomizerShowing(boolean z2);

    void setCustomizerShowing(boolean z2, long j10);

    void setDetailShowing(boolean z2);
}
