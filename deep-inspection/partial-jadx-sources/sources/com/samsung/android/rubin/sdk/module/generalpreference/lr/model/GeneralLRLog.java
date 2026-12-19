package com.samsung.android.rubin.sdk.module.generalpreference.lr.model;

import android.support.v4.media.e;
import com.honeyspace.ui.common.data.SharedDataConstants;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class GeneralLRLog {
    private final List<String> featureList;
    private final String label;
    private final long timestamp;

    public GeneralLRLog(String str, long j10, List<String> list) {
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
    public static /* synthetic */ GeneralLRLog copy$default(GeneralLRLog generalLRLog, String str, long j10, List list, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            str = generalLRLog.label;
        }
        if ((i6 & 2) != 0) {
            j10 = generalLRLog.timestamp;
        }
        if ((i6 & 4) != 0) {
            list = generalLRLog.featureList;
        }
        return generalLRLog.copy(str, j10, list);
    }

    public final String component1() {
        return this.label;
    }

    public final List<String> component3() {
        return this.featureList;
    }

    public final GeneralLRLog copy(String str, long j10, List<String> list) {
        k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        k.m(list, "featureList");
        return new GeneralLRLog(str, j10, list);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof GeneralLRLog)) {
            return false;
        }
        GeneralLRLog generalLRLog = (GeneralLRLog) obj;
        return k.d(this.label, generalLRLog.label) && this.timestamp == generalLRLog.timestamp && k.d(this.featureList, generalLRLog.featureList);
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

    public final com.samsung.android.rubin.inferenceengine.contextanalytics.engine.analyzers.general.model.GeneralLRLog toOriginalModel() {
        return new com.samsung.android.rubin.inferenceengine.contextanalytics.engine.analyzers.general.model.GeneralLRLog(this.label, this.featureList, this.timestamp);
    }

    public String toString() {
        return "GeneralLRLog(label=" + this.label + ", timestamp=" + this.timestamp + ", featureList=" + this.featureList + ')';
    }

    public /* synthetic */ GeneralLRLog(String str, long j10, List list, int i6, f fVar) {
        this(str, j10, (i6 & 4) != 0 ? new ArrayList() : list);
    }
}
