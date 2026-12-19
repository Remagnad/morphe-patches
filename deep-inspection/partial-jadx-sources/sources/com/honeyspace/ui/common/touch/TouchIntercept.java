package com.honeyspace.ui.common.touch;

import android.graphics.PointF;

/* JADX INFO: loaded from: classes2.dex */
public interface TouchIntercept {
    public static final Companion Companion = Companion.$$INSTANCE;
    public static final int HORIZONTAL = 1;
    public static final int VERTICAL = 0;

    public static final class Companion {
        static final /* synthetic */ Companion $$INSTANCE = new Companion();
        public static final int HORIZONTAL = 1;
        public static final int VERTICAL = 0;

        private Companion() {
        }
    }

    boolean canTouchToMinusOnePage(PointF pointF);

    boolean touchInWidget(int i6, PointF pointF);
}
