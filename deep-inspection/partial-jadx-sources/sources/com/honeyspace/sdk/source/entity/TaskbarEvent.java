package com.honeyspace.sdk.source.entity;

import com.android.systemui.shared.navigationbar.NavBarEvents;
import gi.k;
import i4.e;

/* JADX INFO: loaded from: classes.dex */
public interface TaskbarEvent {

    public static final class Disable implements TaskbarEvent {
        private final boolean animate;
        private final int disable1;
        private final int disable2;
        private final int displayId;

        public Disable(int i6, int i10, int i11, boolean z2) {
            this.displayId = i6;
            this.disable1 = i10;
            this.disable2 = i11;
            this.animate = z2;
        }

        public static /* synthetic */ Disable copy$default(Disable disable, int i6, int i10, int i11, boolean z2, int i12, Object obj) {
            if ((i12 & 1) != 0) {
                i6 = disable.displayId;
            }
            if ((i12 & 2) != 0) {
                i10 = disable.disable1;
            }
            if ((i12 & 4) != 0) {
                i11 = disable.disable2;
            }
            if ((i12 & 8) != 0) {
                z2 = disable.animate;
            }
            return disable.copy(i6, i10, i11, z2);
        }

        public final int component1() {
            return this.displayId;
        }

        public final int component2() {
            return this.disable1;
        }

        public final int component3() {
            return this.disable2;
        }

        public final boolean component4() {
            return this.animate;
        }

        public final Disable copy(int i6, int i10, int i11, boolean z2) {
            return new Disable(i6, i10, i11, z2);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof Disable)) {
                return false;
            }
            Disable disable = (Disable) obj;
            return this.displayId == disable.displayId && this.disable1 == disable.disable1 && this.disable2 == disable.disable2 && this.animate == disable.animate;
        }

        public final boolean getAnimate() {
            return this.animate;
        }

        public final int getDisable1() {
            return this.disable1;
        }

        public final int getDisable2() {
            return this.disable2;
        }

        public final int getDisplayId() {
            return this.displayId;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v5, types: [int] */
        /* JADX WARN: Type inference failed for: r3v2, types: [int] */
        /* JADX WARN: Type inference failed for: r3v3 */
        /* JADX WARN: Type inference failed for: r3v4 */
        public int hashCode() {
            int iE = e.e(this.disable2, e.e(this.disable1, Integer.hashCode(this.displayId) * 31, 31), 31);
            boolean z2 = this.animate;
            ?? r10 = z2;
            if (z2) {
                r10 = 1;
            }
            return iE + r10;
        }

        public String toString() {
            int i6 = this.displayId;
            int i10 = this.disable1;
            int i11 = this.disable2;
            boolean z2 = this.animate;
            StringBuilder sbS = android.support.v4.media.e.s("Disable(displayId=", i6, ", disable1=", i10, ", disable2=");
            sbS.append(i11);
            sbS.append(", animate=");
            sbS.append(z2);
            sbS.append(")");
            return sbS.toString();
        }
    }

    public static final class HandleNavigationBarEvent implements TaskbarEvent {
        private final NavBarEvents eventData;

        public HandleNavigationBarEvent(NavBarEvents navBarEvents) {
            k.m(navBarEvents, "eventData");
            this.eventData = navBarEvents;
        }

        public static /* synthetic */ HandleNavigationBarEvent copy$default(HandleNavigationBarEvent handleNavigationBarEvent, NavBarEvents navBarEvents, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                navBarEvents = handleNavigationBarEvent.eventData;
            }
            return handleNavigationBarEvent.copy(navBarEvents);
        }

        public final NavBarEvents component1() {
            return this.eventData;
        }

        public final HandleNavigationBarEvent copy(NavBarEvents navBarEvents) {
            k.m(navBarEvents, "eventData");
            return new HandleNavigationBarEvent(navBarEvents);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof HandleNavigationBarEvent) && k.d(this.eventData, ((HandleNavigationBarEvent) obj).eventData);
        }

        public final NavBarEvents getEventData() {
            return this.eventData;
        }

        public int hashCode() {
            return this.eventData.hashCode();
        }

        public String toString() {
            return "HandleNavigationBarEvent(eventData=" + this.eventData + ")";
        }
    }

    public static final class Initialized implements TaskbarEvent {
        public static final Initialized INSTANCE = new Initialized();

        private Initialized() {
        }
    }

    public static final class NavButtonsDarkIntensityChanged implements TaskbarEvent {
        private final float darkIntensity;

        public NavButtonsDarkIntensityChanged(float f10) {
            this.darkIntensity = f10;
        }

        public static /* synthetic */ NavButtonsDarkIntensityChanged copy$default(NavButtonsDarkIntensityChanged navButtonsDarkIntensityChanged, float f10, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                f10 = navButtonsDarkIntensityChanged.darkIntensity;
            }
            return navButtonsDarkIntensityChanged.copy(f10);
        }

        public final float component1() {
            return this.darkIntensity;
        }

        public final NavButtonsDarkIntensityChanged copy(float f10) {
            return new NavButtonsDarkIntensityChanged(f10);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof NavButtonsDarkIntensityChanged) && Float.compare(this.darkIntensity, ((NavButtonsDarkIntensityChanged) obj).darkIntensity) == 0;
        }

        public final float getDarkIntensity() {
            return this.darkIntensity;
        }

        public int hashCode() {
            return Float.hashCode(this.darkIntensity);
        }

        public String toString() {
            return "NavButtonsDarkIntensityChanged(darkIntensity=" + this.darkIntensity + ")";
        }
    }

    public static final class NotifyPayInfo implements TaskbarEvent {
        private final boolean isShowing;
        private final int width;

        public NotifyPayInfo(boolean z2, int i6) {
            this.isShowing = z2;
            this.width = i6;
        }

        public static /* synthetic */ NotifyPayInfo copy$default(NotifyPayInfo notifyPayInfo, boolean z2, int i6, int i10, Object obj) {
            if ((i10 & 1) != 0) {
                z2 = notifyPayInfo.isShowing;
            }
            if ((i10 & 2) != 0) {
                i6 = notifyPayInfo.width;
            }
            return notifyPayInfo.copy(z2, i6);
        }

        public final boolean component1() {
            return this.isShowing;
        }

        public final int component2() {
            return this.width;
        }

        public final NotifyPayInfo copy(boolean z2, int i6) {
            return new NotifyPayInfo(z2, i6);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof NotifyPayInfo)) {
                return false;
            }
            NotifyPayInfo notifyPayInfo = (NotifyPayInfo) obj;
            return this.isShowing == notifyPayInfo.isShowing && this.width == notifyPayInfo.width;
        }

        public final int getWidth() {
            return this.width;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v1, types: [int] */
        /* JADX WARN: Type inference failed for: r0v3 */
        /* JADX WARN: Type inference failed for: r0v4 */
        public int hashCode() {
            boolean z2 = this.isShowing;
            ?? r10 = z2;
            if (z2) {
                r10 = 1;
            }
            return Integer.hashCode(this.width) + (r10 * 31);
        }

        public final boolean isShowing() {
            return this.isShowing;
        }

        public String toString() {
            return "NotifyPayInfo(isShowing=" + this.isShowing + ", width=" + this.width + ")";
        }
    }

    public static final class OnRotationProposal implements TaskbarEvent {
        private final boolean isValid;
        private final int rotation;

        public OnRotationProposal(int i6, boolean z2) {
            this.rotation = i6;
            this.isValid = z2;
        }

        public static /* synthetic */ OnRotationProposal copy$default(OnRotationProposal onRotationProposal, int i6, boolean z2, int i10, Object obj) {
            if ((i10 & 1) != 0) {
                i6 = onRotationProposal.rotation;
            }
            if ((i10 & 2) != 0) {
                z2 = onRotationProposal.isValid;
            }
            return onRotationProposal.copy(i6, z2);
        }

        public final int component1() {
            return this.rotation;
        }

        public final boolean component2() {
            return this.isValid;
        }

        public final OnRotationProposal copy(int i6, boolean z2) {
            return new OnRotationProposal(i6, z2);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof OnRotationProposal)) {
                return false;
            }
            OnRotationProposal onRotationProposal = (OnRotationProposal) obj;
            return this.rotation == onRotationProposal.rotation && this.isValid == onRotationProposal.isValid;
        }

        public final int getRotation() {
            return this.rotation;
        }

        /* JADX WARN: Multi-variable type inference failed */
        /* JADX WARN: Type inference failed for: r0v3, types: [int] */
        /* JADX WARN: Type inference failed for: r1v2, types: [int] */
        /* JADX WARN: Type inference failed for: r1v3 */
        /* JADX WARN: Type inference failed for: r1v4 */
        public int hashCode() {
            int iHashCode = Integer.hashCode(this.rotation) * 31;
            boolean z2 = this.isValid;
            ?? r10 = z2;
            if (z2) {
                r10 = 1;
            }
            return iHashCode + r10;
        }

        public final boolean isValid() {
            return this.isValid;
        }

        public String toString() {
            return "OnRotationProposal(rotation=" + this.rotation + ", isValid=" + this.isValid + ")";
        }
    }

    public static final class OnSystemBarAttributesChanged implements TaskbarEvent {
        private final int behavior;
        private final int displayId;

        public OnSystemBarAttributesChanged(int i6, int i10) {
            this.displayId = i6;
            this.behavior = i10;
        }

        public static /* synthetic */ OnSystemBarAttributesChanged copy$default(OnSystemBarAttributesChanged onSystemBarAttributesChanged, int i6, int i10, int i11, Object obj) {
            if ((i11 & 1) != 0) {
                i6 = onSystemBarAttributesChanged.displayId;
            }
            if ((i11 & 2) != 0) {
                i10 = onSystemBarAttributesChanged.behavior;
            }
            return onSystemBarAttributesChanged.copy(i6, i10);
        }

        public final int component1() {
            return this.displayId;
        }

        public final int component2() {
            return this.behavior;
        }

        public final OnSystemBarAttributesChanged copy(int i6, int i10) {
            return new OnSystemBarAttributesChanged(i6, i10);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof OnSystemBarAttributesChanged)) {
                return false;
            }
            OnSystemBarAttributesChanged onSystemBarAttributesChanged = (OnSystemBarAttributesChanged) obj;
            return this.displayId == onSystemBarAttributesChanged.displayId && this.behavior == onSystemBarAttributesChanged.behavior;
        }

        public final int getBehavior() {
            return this.behavior;
        }

        public final int getDisplayId() {
            return this.displayId;
        }

        public int hashCode() {
            return Integer.hashCode(this.behavior) + (Integer.hashCode(this.displayId) * 31);
        }

        public String toString() {
            return android.support.v4.media.e.n("OnSystemBarAttributesChanged(displayId=", this.displayId, ", behavior=", this.behavior, ")");
        }
    }

    public static final class SystemUiStateChanged implements TaskbarEvent {
        private final long stateFlags;

        public SystemUiStateChanged(long j10) {
            this.stateFlags = j10;
        }

        public static /* synthetic */ SystemUiStateChanged copy$default(SystemUiStateChanged systemUiStateChanged, long j10, int i6, Object obj) {
            if ((i6 & 1) != 0) {
                j10 = systemUiStateChanged.stateFlags;
            }
            return systemUiStateChanged.copy(j10);
        }

        public final long component1() {
            return this.stateFlags;
        }

        public final SystemUiStateChanged copy(long j10) {
            return new SystemUiStateChanged(j10);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            return (obj instanceof SystemUiStateChanged) && this.stateFlags == ((SystemUiStateChanged) obj).stateFlags;
        }

        public final long getStateFlags() {
            return this.stateFlags;
        }

        public int hashCode() {
            return Long.hashCode(this.stateFlags);
        }

        public String toString() {
            return "SystemUiStateChanged(stateFlags=" + this.stateFlags + ")";
        }
    }
}
