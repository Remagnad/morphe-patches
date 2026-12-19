package com.android.systemui.shared.navigationbar;

import android.os.Bundle;
import android.os.Parcel;
import android.os.Parcelable;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.transition.data.AppTransitionParams;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class NavBarEvents implements Parcelable {
    public static final CREATOR CREATOR = new CREATOR(null);
    private int appearance;
    private EventType eventType;
    private boolean hiddenByKnox;
    private Bundle iconBitmapBundle;
    private IconType iconType;
    private Bundle insetsBundle;
    private boolean orderDefault;
    private Bundle pluginBundle;
    private int position;
    private Bundle remoteViewBundle;
    private boolean rotationLocked;
    private boolean transientShowing;

    public static final class CREATOR implements Parcelable.Creator<NavBarEvents> {
        private CREATOR() {
        }

        public /* synthetic */ CREATOR(f fVar) {
            this();
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public NavBarEvents createFromParcel(Parcel parcel) {
            k.m(parcel, "parcel");
            return new NavBarEvents(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public NavBarEvents[] newArray(int i6) {
            return new NavBarEvents[i6];
        }
    }

    public enum EventType {
        ON_UPDATE_NAVBAR_REMOTEVIEWS,
        ON_UPDATE_ICON_BITMAP,
        ON_ROTATION_LOCKED_CHANGED,
        ON_TRANSIENT_SHOWING_CHANGED,
        ON_APPEARANCE_CHANGED,
        ON_UPDATE_SPLUGIN_BUNDLE,
        ON_UPDATE_TASKBAR_VIS_BY_KNOX,
        ON_UPDATE_SIDE_BACK_GESTURE_INSETS
    }

    public enum IconType {
        TYPE_BACK,
        TYPE_BACK_LAND,
        TYPE_BACK_ALT,
        TYPE_BACK_ALT_LAND,
        TYPE_HOME,
        TYPE_RECENT,
        TYPE_DOCKED,
        TYPE_IME,
        TYPE_MENU,
        TYPE_SHOW_PIN,
        TYPE_HIDE_PIN,
        TYPE_A11Y,
        TYPE_BACK_CAR,
        TYPE_BACK_LAND_CAR,
        TYPE_BACK_ALT_CAR,
        TYPE_BACK_ALT_LAND_CAR,
        TYPE_HOME_CAR,
        TYPE_GESTURE_HINT,
        TYPE_GESTURE_HINT_VI,
        TYPE_GESTURE_HANDLE_HINT,
        TYPE_SECONDARY_HOME_HANDLE
    }

    public NavBarEvents() {
        this(null, null, null, null, false, 0, false, false, 0, null, false, null, 4095, null);
    }

    public final EventType component1() {
        return this.eventType;
    }

    public final Bundle component10() {
        return this.pluginBundle;
    }

    public final boolean component11() {
        return this.hiddenByKnox;
    }

    public final Bundle component12() {
        return this.insetsBundle;
    }

    public final IconType component2() {
        return this.iconType;
    }

    public final Bundle component3() {
        return this.remoteViewBundle;
    }

    public final Bundle component4() {
        return this.iconBitmapBundle;
    }

    public final boolean component5() {
        return this.orderDefault;
    }

    public final int component6() {
        return this.position;
    }

    public final boolean component7() {
        return this.rotationLocked;
    }

    public final boolean component8() {
        return this.transientShowing;
    }

    public final int component9() {
        return this.appearance;
    }

    public final NavBarEvents copy(EventType eventType, IconType iconType, Bundle bundle, Bundle bundle2, boolean z2, int i6, boolean z3, boolean z9, int i10, Bundle bundle3, boolean z10, Bundle bundle4) {
        return new NavBarEvents(eventType, iconType, bundle, bundle2, z2, i6, z3, z9, i10, bundle3, z10, bundle4);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof NavBarEvents)) {
            return false;
        }
        NavBarEvents navBarEvents = (NavBarEvents) obj;
        return this.eventType == navBarEvents.eventType && this.iconType == navBarEvents.iconType && k.d(this.remoteViewBundle, navBarEvents.remoteViewBundle) && k.d(this.iconBitmapBundle, navBarEvents.iconBitmapBundle) && this.orderDefault == navBarEvents.orderDefault && this.position == navBarEvents.position && this.rotationLocked == navBarEvents.rotationLocked && this.transientShowing == navBarEvents.transientShowing && this.appearance == navBarEvents.appearance && k.d(this.pluginBundle, navBarEvents.pluginBundle) && this.hiddenByKnox == navBarEvents.hiddenByKnox && k.d(this.insetsBundle, navBarEvents.insetsBundle);
    }

    public final int getAppearance() {
        return this.appearance;
    }

    public final EventType getEventType() {
        return this.eventType;
    }

    public final boolean getHiddenByKnox() {
        return this.hiddenByKnox;
    }

    public final Bundle getIconBitmapBundle() {
        return this.iconBitmapBundle;
    }

    public final IconType getIconType() {
        return this.iconType;
    }

    public final Bundle getInsetsBundle() {
        return this.insetsBundle;
    }

    public final boolean getOrderDefault() {
        return this.orderDefault;
    }

    public final Bundle getPluginBundle() {
        return this.pluginBundle;
    }

    public final int getPosition() {
        return this.position;
    }

    public final Bundle getRemoteViewBundle() {
        return this.remoteViewBundle;
    }

    public final boolean getRotationLocked() {
        return this.rotationLocked;
    }

    public final boolean getTransientShowing() {
        return this.transientShowing;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v10, types: [int] */
    /* JADX WARN: Type inference failed for: r0v13, types: [int] */
    /* JADX WARN: Type inference failed for: r0v15, types: [int] */
    /* JADX WARN: Type inference failed for: r2v10, types: [int] */
    /* JADX WARN: Type inference failed for: r2v13, types: [int] */
    /* JADX WARN: Type inference failed for: r2v15, types: [int] */
    /* JADX WARN: Type inference failed for: r2v22 */
    /* JADX WARN: Type inference failed for: r2v23 */
    /* JADX WARN: Type inference failed for: r2v24 */
    /* JADX WARN: Type inference failed for: r2v28 */
    /* JADX WARN: Type inference failed for: r2v29 */
    /* JADX WARN: Type inference failed for: r2v30 */
    /* JADX WARN: Type inference failed for: r3v0 */
    /* JADX WARN: Type inference failed for: r3v1, types: [int] */
    /* JADX WARN: Type inference failed for: r3v2 */
    public int hashCode() {
        EventType eventType = this.eventType;
        int iHashCode = (eventType == null ? 0 : eventType.hashCode()) * 31;
        IconType iconType = this.iconType;
        int iHashCode2 = (iHashCode + (iconType == null ? 0 : iconType.hashCode())) * 31;
        Bundle bundle = this.remoteViewBundle;
        int iHashCode3 = (iHashCode2 + (bundle == null ? 0 : bundle.hashCode())) * 31;
        Bundle bundle2 = this.iconBitmapBundle;
        int iHashCode4 = (iHashCode3 + (bundle2 == null ? 0 : bundle2.hashCode())) * 31;
        boolean z2 = this.orderDefault;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int iE = e.e(this.position, (iHashCode4 + r10) * 31, 31);
        boolean z3 = this.rotationLocked;
        ?? r11 = z3;
        if (z3) {
            r11 = 1;
        }
        int i6 = (iE + r11) * 31;
        boolean z9 = this.transientShowing;
        ?? r12 = z9;
        if (z9) {
            r12 = 1;
        }
        int iE2 = e.e(this.appearance, (i6 + r12) * 31, 31);
        Bundle bundle3 = this.pluginBundle;
        int iHashCode5 = (iE2 + (bundle3 == null ? 0 : bundle3.hashCode())) * 31;
        boolean z10 = this.hiddenByKnox;
        int i10 = (iHashCode5 + (z10 ? 1 : z10)) * 31;
        Bundle bundle4 = this.insetsBundle;
        return i10 + (bundle4 != null ? bundle4.hashCode() : 0);
    }

    public final void setAppearance(int i6) {
        this.appearance = i6;
    }

    public final void setEventType(EventType eventType) {
        this.eventType = eventType;
    }

    public final void setHiddenByKnox(boolean z2) {
        this.hiddenByKnox = z2;
    }

    public final void setIconBitmapBundle(Bundle bundle) {
        this.iconBitmapBundle = bundle;
    }

    public final void setIconType(IconType iconType) {
        this.iconType = iconType;
    }

    public final void setInsetsBundle(Bundle bundle) {
        this.insetsBundle = bundle;
    }

    public final void setOrderDefault(boolean z2) {
        this.orderDefault = z2;
    }

    public final void setPluginBundle(Bundle bundle) {
        this.pluginBundle = bundle;
    }

    public final void setPosition(int i6) {
        this.position = i6;
    }

    public final void setRemoteViewBundle(Bundle bundle) {
        this.remoteViewBundle = bundle;
    }

    public final void setRotationLocked(boolean z2) {
        this.rotationLocked = z2;
    }

    public final void setTransientShowing(boolean z2) {
        this.transientShowing = z2;
    }

    public String toString() {
        EventType eventType = this.eventType;
        IconType iconType = this.iconType;
        Bundle bundle = this.remoteViewBundle;
        Bundle bundle2 = this.iconBitmapBundle;
        boolean z2 = this.orderDefault;
        int i6 = this.position;
        boolean z3 = this.rotationLocked;
        boolean z9 = this.transientShowing;
        int i10 = this.appearance;
        Bundle bundle3 = this.pluginBundle;
        boolean z10 = this.hiddenByKnox;
        Bundle bundle4 = this.insetsBundle;
        StringBuilder sb2 = new StringBuilder("NavBarEvents(eventType=");
        sb2.append(eventType);
        sb2.append(", iconType=");
        sb2.append(iconType);
        sb2.append(", remoteViewBundle=");
        sb2.append(bundle);
        sb2.append(", iconBitmapBundle=");
        sb2.append(bundle2);
        sb2.append(", orderDefault=");
        sb2.append(z2);
        sb2.append(", position=");
        sb2.append(i6);
        sb2.append(", rotationLocked=");
        e.v(sb2, z3, ", transientShowing=", z9, ", appearance=");
        sb2.append(i10);
        sb2.append(", pluginBundle=");
        sb2.append(bundle3);
        sb2.append(", hiddenByKnox=");
        sb2.append(z10);
        sb2.append(", insetsBundle=");
        sb2.append(bundle4);
        sb2.append(")");
        return sb2.toString();
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i6) {
        k.m(parcel, "parcel");
        EventType eventType = this.eventType;
        parcel.writeString(eventType != null ? eventType.name() : null);
        IconType iconType = this.iconType;
        parcel.writeString(iconType != null ? iconType.name() : null);
        parcel.writeBundle(this.remoteViewBundle);
        parcel.writeBundle(this.iconBitmapBundle);
        parcel.writeByte(this.orderDefault ? (byte) 1 : (byte) 0);
        parcel.writeInt(this.position);
        parcel.writeBoolean(this.rotationLocked);
        parcel.writeBoolean(this.transientShowing);
        parcel.writeInt(this.appearance);
        parcel.writeBundle(this.pluginBundle);
        parcel.writeBoolean(this.hiddenByKnox);
        parcel.writeBundle(this.insetsBundle);
    }

    public NavBarEvents(EventType eventType, IconType iconType, Bundle bundle, Bundle bundle2, boolean z2, int i6, boolean z3, boolean z9, int i10, Bundle bundle3, boolean z10, Bundle bundle4) {
        this.eventType = eventType;
        this.iconType = iconType;
        this.remoteViewBundle = bundle;
        this.iconBitmapBundle = bundle2;
        this.orderDefault = z2;
        this.position = i6;
        this.rotationLocked = z3;
        this.transientShowing = z9;
        this.appearance = i10;
        this.pluginBundle = bundle3;
        this.hiddenByKnox = z10;
        this.insetsBundle = bundle4;
    }

    public /* synthetic */ NavBarEvents(EventType eventType, IconType iconType, Bundle bundle, Bundle bundle2, boolean z2, int i6, boolean z3, boolean z9, int i10, Bundle bundle3, boolean z10, Bundle bundle4, int i11, f fVar) {
        this((i11 & 1) != 0 ? null : eventType, (i11 & 2) != 0 ? null : iconType, (i11 & 4) != 0 ? null : bundle, (i11 & 8) != 0 ? null : bundle2, (i11 & 16) != 0 ? true : z2, (i11 & 32) != 0 ? 0 : i6, (i11 & 64) != 0 ? false : z3, (i11 & 128) != 0 ? false : z9, (i11 & 256) != 0 ? 0 : i10, (i11 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? null : bundle3, (i11 & 1024) == 0 ? z10 : false, (i11 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) == 0 ? bundle4 : null);
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public NavBarEvents(Parcel parcel) {
        k.m(parcel, "parcel");
        String string = parcel.readString();
        EventType eventTypeValueOf = string != null ? EventType.valueOf(string) : null;
        String string2 = parcel.readString();
        this(eventTypeValueOf, string2 != null ? IconType.valueOf(string2) : null, parcel.readBundle(), parcel.readBundle(), parcel.readByte() != 0, parcel.readInt(), parcel.readBoolean(), parcel.readBoolean(), parcel.readInt(), parcel.readBundle(), parcel.readBoolean(), parcel.readBundle());
    }
}
