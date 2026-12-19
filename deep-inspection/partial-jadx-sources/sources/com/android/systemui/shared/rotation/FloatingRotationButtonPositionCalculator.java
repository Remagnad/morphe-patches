package com.android.systemui.shared.rotation;

import com.android.systemui.navigationbar.BasicRuneWrapper;

/* JADX INFO: loaded from: classes.dex */
public final class FloatingRotationButtonPositionCalculator {
    private final int defaultMargin;
    private final boolean floatingRotationButtonPositionLeft;
    private final int taskbarMarginBottom;
    private final int taskbarMarginLeft;

    public static final class Position {
        private final int gravity;
        private final int translationX;
        private final int translationY;

        public Position(int i6, int i10, int i11) {
            this.gravity = i6;
            this.translationX = i10;
            this.translationY = i11;
        }

        public static /* synthetic */ Position copy$default(Position position, int i6, int i10, int i11, int i12, Object obj) {
            if ((i12 & 1) != 0) {
                i6 = position.gravity;
            }
            if ((i12 & 2) != 0) {
                i10 = position.translationX;
            }
            if ((i12 & 4) != 0) {
                i11 = position.translationY;
            }
            return position.copy(i6, i10, i11);
        }

        public final int component1() {
            return this.gravity;
        }

        public final int component2() {
            return this.translationX;
        }

        public final int component3() {
            return this.translationY;
        }

        public final Position copy(int i6, int i10, int i11) {
            return new Position(i6, i10, i11);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof Position)) {
                return false;
            }
            Position position = (Position) obj;
            return this.gravity == position.gravity && this.translationX == position.translationX && this.translationY == position.translationY;
        }

        public final int getGravity() {
            return this.gravity;
        }

        public final int getTranslationX() {
            return this.translationX;
        }

        public final int getTranslationY() {
            return this.translationY;
        }

        public int hashCode() {
            return Integer.hashCode(this.translationY) + i4.e.e(this.translationX, Integer.hashCode(this.gravity) * 31, 31);
        }

        public String toString() {
            int i6 = this.gravity;
            int i10 = this.translationX;
            return com.honeyspace.ui.common.parser.a.l(android.support.v4.media.e.s("Position(gravity=", i6, ", translationX=", i10, ", translationY="), this.translationY, ")");
        }
    }

    public FloatingRotationButtonPositionCalculator(int i6, int i10, int i11, boolean z2) {
        this.defaultMargin = i6;
        this.taskbarMarginLeft = i10;
        this.taskbarMarginBottom = i11;
        this.floatingRotationButtonPositionLeft = z2;
    }

    private final int resolveGravity(int i6) {
        if (this.floatingRotationButtonPositionLeft) {
            if (i6 == 0) {
                return 83;
            }
            if (i6 != 1) {
                if (i6 != 2) {
                    if (i6 != 3) {
                        throw new IllegalArgumentException(android.support.v4.media.e.l("Invalid rotation ", i6));
                    }
                    return 51;
                }
                return 53;
            }
            return 85;
        }
        if (i6 != 0) {
            if (i6 != 1) {
                if (i6 != 2) {
                    if (i6 == 3) {
                        return 83;
                    }
                    throw new IllegalArgumentException(android.support.v4.media.e.l("Invalid rotation ", i6));
                }
                return 51;
            }
            return 53;
        }
        return 85;
    }

    public final Position calculatePosition(int i6, boolean z2, boolean z3) {
        boolean z9 = false;
        if ((i6 == 0 || i6 == 1) && z2 && !z3) {
            z9 = true;
        }
        int floatingButtonPosition = BasicRuneWrapper.NAVBAR_ENABLED ? RotationUtil.Companion.getFloatingButtonPosition() : resolveGravity(i6);
        int i10 = z9 ? this.taskbarMarginLeft : this.defaultMargin;
        int i11 = z9 ? this.taskbarMarginBottom : this.defaultMargin;
        if ((floatingButtonPosition & 5) == 5) {
            i10 = -i10;
        }
        if ((floatingButtonPosition & 80) == 80) {
            i11 = -i11;
        }
        return new Position(floatingButtonPosition, i10, i11);
    }
}
