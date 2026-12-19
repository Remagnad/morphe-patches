package com.honeyspace.sdk.source.entity;

/* JADX INFO: loaded from: classes.dex */
public final class GestureTaskListViewAppeared extends GestureEvent {
    private final boolean homeIsOnTop;
    private final boolean isAppear;

    public GestureTaskListViewAppeared(boolean z2, boolean z3) {
        super(null);
        this.isAppear = z2;
        this.homeIsOnTop = z3;
    }

    public static /* synthetic */ GestureTaskListViewAppeared copy$default(GestureTaskListViewAppeared gestureTaskListViewAppeared, boolean z2, boolean z3, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            z2 = gestureTaskListViewAppeared.isAppear;
        }
        if ((i6 & 2) != 0) {
            z3 = gestureTaskListViewAppeared.homeIsOnTop;
        }
        return gestureTaskListViewAppeared.copy(z2, z3);
    }

    public final boolean component1() {
        return this.isAppear;
    }

    public final boolean component2() {
        return this.homeIsOnTop;
    }

    public final GestureTaskListViewAppeared copy(boolean z2, boolean z3) {
        return new GestureTaskListViewAppeared(z2, z3);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof GestureTaskListViewAppeared)) {
            return false;
        }
        GestureTaskListViewAppeared gestureTaskListViewAppeared = (GestureTaskListViewAppeared) obj;
        return this.isAppear == gestureTaskListViewAppeared.isAppear && this.homeIsOnTop == gestureTaskListViewAppeared.homeIsOnTop;
    }

    public final boolean getHomeIsOnTop() {
        return this.homeIsOnTop;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v1, types: [int] */
    /* JADX WARN: Type inference failed for: r0v3, types: [int] */
    /* JADX WARN: Type inference failed for: r0v4 */
    /* JADX WARN: Type inference failed for: r0v5 */
    /* JADX WARN: Type inference failed for: r1v0 */
    /* JADX WARN: Type inference failed for: r1v1, types: [int] */
    /* JADX WARN: Type inference failed for: r1v2 */
    public int hashCode() {
        boolean z2 = this.isAppear;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = r10 * 31;
        boolean z3 = this.homeIsOnTop;
        return i6 + (z3 ? 1 : z3);
    }

    public final boolean isAppear() {
        return this.isAppear;
    }

    public String toString() {
        return "GestureTaskListViewAppeared(isAppear=" + this.isAppear + ", homeIsOnTop=" + this.homeIsOnTop + ")";
    }
}
