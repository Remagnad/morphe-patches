package com.honeyspace.ui.common.taskScene;

import com.honeyspace.ui.common.util.PercentRatio;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class SceneBoundInfo {
    private final PercentRatio dividerRatio;
    private final PercentRatio sceneRatio;

    /* JADX WARN: Multi-variable type inference failed */
    public SceneBoundInfo() {
        this(null, 0 == true ? 1 : 0, 3, 0 == true ? 1 : 0);
    }

    public static /* synthetic */ SceneBoundInfo copy$default(SceneBoundInfo sceneBoundInfo, PercentRatio percentRatio, PercentRatio percentRatio2, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            percentRatio = sceneBoundInfo.sceneRatio;
        }
        if ((i6 & 2) != 0) {
            percentRatio2 = sceneBoundInfo.dividerRatio;
        }
        return sceneBoundInfo.copy(percentRatio, percentRatio2);
    }

    public final PercentRatio component1() {
        return this.sceneRatio;
    }

    public final PercentRatio component2() {
        return this.dividerRatio;
    }

    public final SceneBoundInfo copy(PercentRatio percentRatio, PercentRatio percentRatio2) {
        k.m(percentRatio, "sceneRatio");
        k.m(percentRatio2, "dividerRatio");
        return new SceneBoundInfo(percentRatio, percentRatio2);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof SceneBoundInfo)) {
            return false;
        }
        SceneBoundInfo sceneBoundInfo = (SceneBoundInfo) obj;
        return k.d(this.sceneRatio, sceneBoundInfo.sceneRatio) && k.d(this.dividerRatio, sceneBoundInfo.dividerRatio);
    }

    public final PercentRatio getDividerRatio() {
        return this.dividerRatio;
    }

    public final PercentRatio getSceneRatio() {
        return this.sceneRatio;
    }

    public int hashCode() {
        return this.dividerRatio.hashCode() + (this.sceneRatio.hashCode() * 31);
    }

    public final SceneBoundInfo swap(boolean z2) {
        return new SceneBoundInfo(this.sceneRatio.swap(z2), this.dividerRatio.swap(z2));
    }

    public String toString() {
        return "sceneRatio : " + this.sceneRatio + ", dividerRatio : " + this.dividerRatio;
    }

    public SceneBoundInfo(PercentRatio percentRatio, PercentRatio percentRatio2) {
        k.m(percentRatio, "sceneRatio");
        k.m(percentRatio2, "dividerRatio");
        this.sceneRatio = percentRatio;
        this.dividerRatio = percentRatio2;
    }

    public /* synthetic */ SceneBoundInfo(PercentRatio percentRatio, PercentRatio percentRatio2, int i6, f fVar) {
        this((i6 & 1) != 0 ? new PercentRatio(1.0f, 1.0f) : percentRatio, (i6 & 2) != 0 ? new PercentRatio(0.0f, 0.0f) : percentRatio2);
    }
}
