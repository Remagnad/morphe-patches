package com.samsung.android.rubin.sdk.module.generalpreference.preferredcontent.model;

import android.support.v4.media.e;
import com.honeyspace.ui.common.data.SharedDataConstants;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class GeneralPreferredContentLog {
    private final List<String> featureList;
    private final String label;
    private final long timestamp;

    public GeneralPreferredContentLog(String str, long j10, List<String> list) {
        k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        k.m(list, "featureList");
        this.label = str;
        this.timestamp = j10;
        this.featureList = list;
    }

    private final long component2() {
        return this.timestamp;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ GeneralPreferredContentLog copy$default(GeneralPreferredContentLog generalPreferredContentLog, String str, long j10, List list, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            str = generalPreferredContentLog.label;
        }
        if ((i6 & 2) != 0) {
            j10 = generalPreferredContentLog.timestamp;
        }
        if ((i6 & 4) != 0) {
            list = generalPreferredContentLog.featureList;
        }
        return generalPreferredContentLog.copy(str, j10, list);
    }

    public final String component1() {
        return this.label;
    }

    public final List<String> component3() {
        return this.featureList;
    }

    public final GeneralPreferredContentLog copy(String str, long j10, List<String> list) {
        k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        k.m(list, "featureList");
        return new GeneralPreferredContentLog(str, j10, list);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof GeneralPreferredContentLog)) {
            return false;
        }
        GeneralPreferredContentLog generalPreferredContentLog = (GeneralPreferredContentLog) obj;
        return k.d(this.label, generalPreferredContentLog.label) && this.timestamp == generalPreferredContentLog.timestamp && k.d(this.featureList, generalPreferredContentLog.featureList);
    }

    public final List<String> getFeatureList() {
        return this.featureList;
    }

    public final String getLabel() {
        return this.label;
    }

    public int hashCode() {
        return this.featureList.hashCode() + e.h(this.timestamp, this.label.hashCode() * 31, 31);
    }

    public final com.samsung.android.rubin.inferenceengine.contextanalytics.engine.analyzers.general.model.GeneralPreferredContentLog toOriginalModel() {
        return new com.samsung.android.rubin.inferenceengine.contextanalytics.engine.analyzers.general.model.GeneralPreferredContentLog(this.label, this.featureList, this.timestamp);
    }

    public String toString() {
        return "GeneralPreferredContentLog(label=" + this.label + ", timestamp=" + this.timestamp + ", featureList=" + this.featureList + ')';
    }

    public /* synthetic */ GeneralPreferredContentLog(String str, long j10, List list, int i6, f fVar) {
        this(str, j10, (i6 & 4) != 0 ? new ArrayList() : list);
    }
}
