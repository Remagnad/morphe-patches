package com.android.systemui.unfold.util;

/* JADX INFO: loaded from: classes.dex */
public interface CurrentActivityTypeProvider {

    public static final class DefaultImpls {
        public static void init(CurrentActivityTypeProvider currentActivityTypeProvider) {
        }

        public static void uninit(CurrentActivityTypeProvider currentActivityTypeProvider) {
        }
    }

    void init();

    Boolean isHomeActivity();

    void uninit();
}
