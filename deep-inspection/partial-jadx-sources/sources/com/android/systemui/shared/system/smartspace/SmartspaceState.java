package com.android.systemui.shared.system.smartspace;

import android.graphics.Rect;
import android.os.Parcel;
import android.os.Parcelable;
import gi.k;
import kotlin.jvm.internal.f;
import kotlin.jvm.internal.s;

/* JADX INFO: loaded from: classes.dex */
public final class SmartspaceState implements Parcelable {
    public static final CREATOR CREATOR = new CREATOR(null);
    private Rect boundsOnScreen;
    private int selectedPage;
    private boolean visibleOnScreen;

    public static final class CREATOR implements Parcelable.Creator<SmartspaceState> {
        private CREATOR() {
        }

        public /* synthetic */ CREATOR(f fVar) {
            this();
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public SmartspaceState createFromParcel(Parcel parcel) {
            k.m(parcel, "parcel");
            return new SmartspaceState(parcel);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public SmartspaceState[] newArray(int i6) {
            return new SmartspaceState[i6];
        }
    }

    public SmartspaceState() {
        this.boundsOnScreen = new Rect();
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public final Rect getBoundsOnScreen() {
        return this.boundsOnScreen;
    }

    public final int getSelectedPage() {
        return this.selectedPage;
    }

    public final boolean getVisibleOnScreen() {
        return this.visibleOnScreen;
    }

    public final void setBoundsOnScreen(Rect rect) {
        k.m(rect, "<set-?>");
        this.boundsOnScreen = rect;
    }

    public final void setSelectedPage(int i6) {
        this.selectedPage = i6;
    }

    public final void setVisibleOnScreen(boolean z2) {
        this.visibleOnScreen = z2;
    }

    public String toString() {
        return "boundsOnScreen: " + this.boundsOnScreen + ", selectedPage: " + this.selectedPage + ", visibleOnScreen: " + this.visibleOnScreen;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i6) {
        if (parcel != null) {
            parcel.writeParcelable(this.boundsOnScreen, 0);
        }
        if (parcel != null) {
            parcel.writeInt(this.selectedPage);
        }
        if (parcel != null) {
            parcel.writeBoolean(this.visibleOnScreen);
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public SmartspaceState(Parcel parcel) {
        this();
        k.m(parcel, "parcel");
        Parcelable parcelable = parcel.readParcelable(new s() { // from class: com.android.systemui.shared.system.smartspace.SmartspaceState.1
            @Override // kotlin.jvm.internal.s, bn.m
            public Object get(Object obj) {
                return obj.getClass();
            }
        }.getClass().getClassLoader());
        k.l(parcelable, "parcel.readParcelable(Re…ss.javaClass.classLoader)");
        this.boundsOnScreen = (Rect) parcelable;
        this.selectedPage = parcel.readInt();
        this.visibleOnScreen = parcel.readBoolean();
    }
}
