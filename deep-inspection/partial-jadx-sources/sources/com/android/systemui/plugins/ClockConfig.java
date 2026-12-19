package com.android.systemui.plugins;

import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class ClockConfig {
    private final boolean isReactiveToTone;
    private final boolean useAlternateSmartspaceAODTransition;

    /* JADX WARN: Illegal instructions before constructor call */
    public ClockConfig() {
        boolean z2 = false;
        this(z2, z2, 3, null);
    }

    public static /* synthetic */ ClockConfig copy$default(ClockConfig clockConfig, boolean z2, boolean z3, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            z2 = clockConfig.useAlternateSmartspaceAODTransition;
        }
        if ((i6 & 2) != 0) {
            z3 = clockConfig.isReactiveToTone;
        }
        return clockConfig.copy(z2, z3);
    }

    public final boolean component1() {
        return this.useAlternateSmartspaceAODTransition;
    }

    public final boolean component2() {
        return this.isReactiveToTone;
    }

    public final ClockConfig copy(boolean z2, boolean z3) {
        return new ClockConfig(z2, z3);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ClockConfig)) {
            return false;
        }
        ClockConfig clockConfig = (ClockConfig) obj;
        return this.useAlternateSmartspaceAODTransition == clockConfig.useAlternateSmartspaceAODTransition && this.isReactiveToTone == clockConfig.isReactiveToTone;
    }

    public final boolean getUseAlternateSmartspaceAODTransition() {
        return this.useAlternateSmartspaceAODTransition;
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
        boolean z2 = this.useAlternateSmartspaceAODTransition;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = r10 * 31;
        boolean z3 = this.isReactiveToTone;
        return i6 + (z3 ? 1 : z3);
    }

    public final boolean isReactiveToTone() {
        return this.isReactiveToTone;
    }

    public String toString() {
        return "ClockConfig(useAlternateSmartspaceAODTransition=" + this.useAlternateSmartspaceAODTransition + ", isReactiveToTone=" + this.isReactiveToTone + ")";
    }

    public ClockConfig(boolean z2, boolean z3) {
        this.useAlternateSmartspaceAODTransition = z2;
        this.isReactiveToTone = z3;
    }

    public /* synthetic */ ClockConfig(boolean z2, boolean z3, int i6, f fVar) {
        this((i6 & 1) != 0 ? false : z2, (i6 & 2) != 0 ? true : z3);
    }
}
