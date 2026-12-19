package com.honeyspace.sdk;

/* JADX INFO: loaded from: classes.dex */
public interface BackgroundEffectOperator {

    public static final class DefaultImpls {
        public static void checkAndUpdateBackgroundEffect(BackgroundEffectOperator backgroundEffectOperator, boolean z2) {
        }

        public static /* synthetic */ void checkAndUpdateBackgroundEffect$default(BackgroundEffectOperator backgroundEffectOperator, boolean z2, int i6, Object obj) {
            if (obj != null) {
                throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: checkAndUpdateBackgroundEffect");
            }
            if ((i6 & 1) != 0) {
                z2 = false;
            }
            backgroundEffectOperator.checkAndUpdateBackgroundEffect(z2);
        }
    }

    void checkAndUpdateBackgroundEffect(boolean z2);
}
