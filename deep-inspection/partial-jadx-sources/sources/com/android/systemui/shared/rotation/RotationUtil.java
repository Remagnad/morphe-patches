package com.android.systemui.shared.rotation;

import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class RotationUtil {
    public static final Companion Companion = new Companion(null);
    private static final boolean[][] ccwCheckArray = {new boolean[]{false, true, true, false}, new boolean[]{false, false, false, true}, new boolean[]{true, false, false, true}, new boolean[]{true, true, true, false}};
    private static int floatingButtonPosition;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final int getFloatingButtonPosition() {
            return RotationUtil.floatingButtonPosition;
        }

        public final boolean isRotationCCW(int i6, int i10) {
            return RotationUtil.ccwCheckArray[i6][i10];
        }

        public final void setFloatingButtonPosition(int i6) {
            RotationUtil.floatingButtonPosition = i6;
        }

        /* JADX WARN: Code duplicated, block: B:24:0x0031  */
        /* JADX WARN: Code duplicated, block: B:25:0x0033  */
        /* JADX WARN: Code duplicated, block: B:7:0x0013  */
        public final void setFloatingRotationButtonPosition(int i6, int i10) {
            int i11 = 53;
            if (i6 != 0) {
                if (i6 != 1) {
                    if (i6 != 2) {
                        if (i6 != 3) {
                            i11 = 85;
                        } else if (i10 == 0) {
                            i11 = 83;
                        } else if (i10 == 1) {
                            i11 = 51;
                        } else if (i10 != 2) {
                            i11 = 85;
                        }
                    } else if (i10 == 0) {
                        i11 = 51;
                    } else if (i10 != 1) {
                        if (i10 != 3) {
                            i11 = 85;
                        } else {
                            i11 = 83;
                        }
                    }
                } else if (i10 != 0) {
                    if (i10 == 2) {
                        i11 = 83;
                    } else if (i10 != 3) {
                        i11 = 85;
                    } else {
                        i11 = 51;
                    }
                }
            } else if (i10 == 1) {
                i11 = 83;
            } else if (i10 == 2) {
                i11 = 51;
            } else if (i10 != 3) {
                i11 = 85;
            }
            setFloatingButtonPosition(i11);
        }
    }
}
