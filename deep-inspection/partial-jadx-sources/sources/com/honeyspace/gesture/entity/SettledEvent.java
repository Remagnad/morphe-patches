package com.honeyspace.gesture.entity;

import android.support.v4.media.e;
import androidx.appcompat.widget.b3;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public interface SettledEvent {

    public static final class AccessibilityButtonClickedEvent implements SettledEvent {
        private final int displayId;

        public AccessibilityButtonClickedEvent(int i6) {
            this.displayId = i6;
        }

        public static /* synthetic */ AccessibilityButtonClickedEvent copy$default(AccessibilityButtonClickedEvent accessibilityButtonClickedEvent, int i6, int i10, Object obj) {
            if ((i10 & 1) != 0) {
                i6 = accessibilityButtonClickedEvent.displayId;
            }
            return accessibilityButtonClickedEvent.copy(i6);
        }

        public final int component1() {
            return this.displayId;
        }

        public final AccessibilityButtonClickedEvent copy(int i6) {
            return new AccessibilityButtonClickedEvent(i6);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof AccessibilityButtonClickedEvent) && this.displayId == ((AccessibilityButtonClickedEvent) obj).displayId;
        }

        public final int getDisplayId() {
            return this.displayId;
        }

        public int hashCode() {
            return Integer.hashCode(this.displayId);
        }

        public String toString() {
            return b3.d("AccessibilityButtonClickedEvent(displayId=", this.displayId, ")");
        }
    }

    public static final class AccessibilityButtonLongClickedEvent implements SettledEvent {
    }

    public static final class CloseSystemWindowEvent implements SettledEvent {
        private final String reason;

        public CloseSystemWindowEvent(String str) {
            k.m(str, "reason");
            this.reason = str;
        }

        public static /* synthetic */ CloseSystemWindowEvent copy$default(CloseSystemWindowEvent closeSystemWindowEvent, String str, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                str = closeSystemWindowEvent.reason;
            }
            return closeSystemWindowEvent.copy(str);
        }

        public final String component1() {
            return this.reason;
        }

        public final CloseSystemWindowEvent copy(String str) {
            k.m(str, "reason");
            return new CloseSystemWindowEvent(str);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof CloseSystemWindowEvent) && k.d(this.reason, ((CloseSystemWindowEvent) obj).reason);
        }

        public final String getReason() {
            return this.reason;
        }

        public int hashCode() {
            return this.reason.hashCode();
        }

        public String toString() {
            return e.r("CloseSystemWindowEvent(reason=", this.reason, ")");
        }
    }

    public static final class KeyPressEvent implements SettledEvent {
        private final int displayId;
        private final int keyCode;

        public KeyPressEvent(int i6, int i10) {
            this.keyCode = i6;
            this.displayId = i10;
        }

        public static /* synthetic */ KeyPressEvent copy$default(KeyPressEvent keyPressEvent, int i6, int i10, int i11, Object obj) {
            if ((i11 & 1) != 0) {
                i6 = keyPressEvent.keyCode;
            }
            if ((i11 & 2) != 0) {
                i10 = keyPressEvent.displayId;
            }
            return keyPressEvent.copy(i6, i10);
        }

        public final int component1() {
            return this.keyCode;
        }

        public final int component2() {
            return this.displayId;
        }

        public final KeyPressEvent copy(int i6, int i10) {
            return new KeyPressEvent(i6, i10);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof KeyPressEvent)) {
                return false;
            }
            KeyPressEvent keyPressEvent = (KeyPressEvent) obj;
            return this.keyCode == keyPressEvent.keyCode && this.displayId == keyPressEvent.displayId;
        }

        public final int getDisplayId() {
            return this.displayId;
        }

        public final int getKeyCode() {
            return this.keyCode;
        }

        public int hashCode() {
            return Integer.hashCode(this.displayId) + (Integer.hashCode(this.keyCode) * 31);
        }

        public String toString() {
            return e.n("KeyPressEvent(keyCode=", this.keyCode, ", displayId=", this.displayId, ")");
        }
    }

    public static final class StartAssistantEvent implements SettledEvent {
    }

    public static final class StartSplitByTwoTouchSwipeEvent implements SettledEvent {
    }

    public static final class StopScreenPinningEvent implements SettledEvent {
    }
}
