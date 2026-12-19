package com.honeyspace.gesture.overlaywindow;

/* JADX INFO: loaded from: classes.dex */
public interface OverlayWindow {
    public static final Companion Companion = Companion.$$INSTANCE;
    public static final int LEASH = 0;
    public static final int S_GESTURE = 1;

    public static final class Companion {
        static final /* synthetic */ Companion $$INSTANCE = new Companion();
        public static final int LEASH = 0;
        public static final int S_GESTURE = 1;

        private Companion() {
        }
    }

    void addOverlayWindow(int i6, int i10, int i11);

    void removeOverlayWindow();

    void updateOverlayWindow();
}
