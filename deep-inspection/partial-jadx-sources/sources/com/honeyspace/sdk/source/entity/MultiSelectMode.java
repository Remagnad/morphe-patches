package com.honeyspace.sdk.source.entity;

/* JADX INFO: loaded from: classes.dex */
public final class MultiSelectMode {
    private final boolean visibility;
    private final boolean withAnimation;

    public MultiSelectMode(boolean z2, boolean z3) {
        this.visibility = z2;
        this.withAnimation = z3;
    }

    public static /* synthetic */ MultiSelectMode copy$default(MultiSelectMode multiSelectMode, boolean z2, boolean z3, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            z2 = multiSelectMode.visibility;
        }
        if ((i6 & 2) != 0) {
            z3 = multiSelectMode.withAnimation;
        }
        return multiSelectMode.copy(z2, z3);
    }

    public final boolean component1() {
        return this.visibility;
    }

    public final boolean component2() {
        return this.withAnimation;
    }

    public final MultiSelectMode copy(boolean z2, boolean z3) {
        return new MultiSelectMode(z2, z3);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof MultiSelectMode)) {
            return false;
        }
        MultiSelectMode multiSelectMode = (MultiSelectMode) obj;
        return this.visibility == multiSelectMode.visibility && this.withAnimation == multiSelectMode.withAnimation;
    }

    public final boolean getVisibility() {
        return this.visibility;
    }

    public final boolean getWithAnimation() {
        return this.withAnimation;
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
        boolean z2 = this.visibility;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = r10 * 31;
        boolean z3 = this.withAnimation;
        return i6 + (z3 ? 1 : z3);
    }

    public String toString() {
        return "MultiSelectMode(visibility=" + this.visibility + ", withAnimation=" + this.withAnimation + ")";
    }
}
