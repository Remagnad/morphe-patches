package com.android.systemui.plugins;

import com.honeyspace.ui.common.parser.a;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes.dex */
public final class ClockFaceConfig {
    private final boolean hasCustomPositionUpdatedAnimation;
    private final boolean hasCustomWeatherDataDisplay;
    private final ClockTickRate tickRate;

    public ClockFaceConfig() {
        this(null, false, false, 7, null);
    }

    public static /* synthetic */ ClockFaceConfig copy$default(ClockFaceConfig clockFaceConfig, ClockTickRate clockTickRate, boolean z2, boolean z3, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            clockTickRate = clockFaceConfig.tickRate;
        }
        if ((i6 & 2) != 0) {
            z2 = clockFaceConfig.hasCustomWeatherDataDisplay;
        }
        if ((i6 & 4) != 0) {
            z3 = clockFaceConfig.hasCustomPositionUpdatedAnimation;
        }
        return clockFaceConfig.copy(clockTickRate, z2, z3);
    }

    public final ClockTickRate component1() {
        return this.tickRate;
    }

    public final boolean component2() {
        return this.hasCustomWeatherDataDisplay;
    }

    public final boolean component3() {
        return this.hasCustomPositionUpdatedAnimation;
    }

    public final ClockFaceConfig copy(ClockTickRate clockTickRate, boolean z2, boolean z3) {
        k.m(clockTickRate, "tickRate");
        return new ClockFaceConfig(clockTickRate, z2, z3);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ClockFaceConfig)) {
            return false;
        }
        ClockFaceConfig clockFaceConfig = (ClockFaceConfig) obj;
        return this.tickRate == clockFaceConfig.tickRate && this.hasCustomWeatherDataDisplay == clockFaceConfig.hasCustomWeatherDataDisplay && this.hasCustomPositionUpdatedAnimation == clockFaceConfig.hasCustomPositionUpdatedAnimation;
    }

    public final boolean getHasCustomPositionUpdatedAnimation() {
        return this.hasCustomPositionUpdatedAnimation;
    }

    public final boolean getHasCustomWeatherDataDisplay() {
        return this.hasCustomWeatherDataDisplay;
    }

    public final ClockTickRate getTickRate() {
        return this.tickRate;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v3, types: [int] */
    /* JADX WARN: Type inference failed for: r0v5, types: [int] */
    /* JADX WARN: Type inference failed for: r1v1, types: [int] */
    /* JADX WARN: Type inference failed for: r1v2 */
    /* JADX WARN: Type inference failed for: r1v3 */
    /* JADX WARN: Type inference failed for: r2v0 */
    /* JADX WARN: Type inference failed for: r2v1, types: [int] */
    /* JADX WARN: Type inference failed for: r2v2 */
    public int hashCode() {
        int iHashCode = this.tickRate.hashCode() * 31;
        boolean z2 = this.hasCustomWeatherDataDisplay;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = (iHashCode + r10) * 31;
        boolean z3 = this.hasCustomPositionUpdatedAnimation;
        return i6 + (z3 ? 1 : z3);
    }

    public String toString() {
        ClockTickRate clockTickRate = this.tickRate;
        boolean z2 = this.hasCustomWeatherDataDisplay;
        boolean z3 = this.hasCustomPositionUpdatedAnimation;
        StringBuilder sb2 = new StringBuilder("ClockFaceConfig(tickRate=");
        sb2.append(clockTickRate);
        sb2.append(", hasCustomWeatherDataDisplay=");
        sb2.append(z2);
        sb2.append(", hasCustomPositionUpdatedAnimation=");
        return a.n(sb2, z3, ")");
    }

    public ClockFaceConfig(ClockTickRate clockTickRate, boolean z2, boolean z3) {
        k.m(clockTickRate, "tickRate");
        this.tickRate = clockTickRate;
        this.hasCustomWeatherDataDisplay = z2;
        this.hasCustomPositionUpdatedAnimation = z3;
    }

    public /* synthetic */ ClockFaceConfig(ClockTickRate clockTickRate, boolean z2, boolean z3, int i6, f fVar) {
        this((i6 & 1) != 0 ? ClockTickRate.PER_MINUTE : clockTickRate, (i6 & 2) != 0 ? false : z2, (i6 & 4) != 0 ? false : z3);
    }
}
