package com.honeyspace.sdk.source.entity;

/* JADX INFO: loaded from: classes.dex */
public final class GestureFinish extends GestureEvent {
    private final boolean goToRecent;

    public GestureFinish(boolean z2) {
        super(null);
        this.goToRecent = z2;
    }

    public static /* synthetic */ GestureFinish copy$default(GestureFinish gestureFinish, boolean z2, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            z2 = gestureFinish.goToRecent;
        }
        return gestureFinish.copy(z2);
    }

    public final boolean component1() {
        return this.goToRecent;
    }

    public final GestureFinish copy(boolean z2) {
        return new GestureFinish(z2);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        return (obj instanceof GestureFinish) && this.goToRecent == ((GestureFinish) obj).goToRecent;
    }

    public final boolean getGoToRecent() {
        return this.goToRecent;
    }

    public int hashCode() {
        boolean z2 = this.goToRecent;
        if (z2) {
            return 1;
        }
        return z2 ? 1 : 0;
    }

    public String toString() {
        return "GestureFinish(goToRecent=" + this.goToRecent + ")";
    }
}
