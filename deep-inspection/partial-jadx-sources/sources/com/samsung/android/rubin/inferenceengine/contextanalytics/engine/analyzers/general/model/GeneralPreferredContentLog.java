package com.samsung.android.rubin.inferenceengine.contextanalytics.engine.analyzers.general.model;

import android.os.Parcel;
import android.os.Parcelable;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.samsung.android.rubin.inferenceengine.contextanalytics.models.logger.a;
import gi.k;
import i4.e;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class GeneralPreferredContentLog extends a implements Parcelable {
    public static final Parcelable.Creator<GeneralPreferredContentLog> CREATOR = new Creator();
    private final List<String> featureList;
    private final String label;
    private final long timestamp;

    public static final class Creator implements Parcelable.Creator<GeneralPreferredContentLog> {
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public final GeneralPreferredContentLog createFromParcel(Parcel parcel) {
            k.m(parcel, "parcel");
            return new GeneralPreferredContentLog(parcel.readString(), parcel.createStringArrayList(), parcel.readLong());
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public final GeneralPreferredContentLog[] newArray(int i6) {
            return new GeneralPreferredContentLog[i6];
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public GeneralPreferredContentLog(String str, List<String> list, long j10) {
        super(j10);
        k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        k.m(list, "featureList");
        this.label = str;
        this.featureList = list;
        this.timestamp = j10;
    }

    private final long component3() {
        return this.timestamp;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ GeneralPreferredContentLog copy$default(GeneralPreferredContentLog generalPreferredContentLog, String str, List list, long j10, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            str = generalPreferredContentLog.label;
        }
        if ((i6 & 2) != 0) {
            list = generalPreferredContentLog.featureList;
        }
        if ((i6 & 4) != 0) {
            j10 = generalPreferredContentLog.timestamp;
        }
        return generalPreferredContentLog.copy(str, list, j10);
    }

    public final String component1() {
        return this.label;
    }

    public final List<String> component2() {
        return this.featureList;
    }

    public final GeneralPreferredContentLog copy(String str, List<String> list, long j10) {
        k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        k.m(list, "featureList");
        return new GeneralPreferredContentLog(str, list, j10);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof GeneralPreferredContentLog)) {
            return false;
        }
        GeneralPreferredContentLog generalPreferredContentLog = (GeneralPreferredContentLog) obj;
        return k.d(this.label, generalPreferredContentLog.label) && k.d(this.featureList, generalPreferredContentLog.featureList) && this.timestamp == generalPreferredContentLog.timestamp;
    }

    public final List<String> getFeatureList() {
        return this.featureList;
    }

    public final String getLabel() {
        return this.label;
    }

    public int hashCode() {
        return Long.hashCode(this.timestamp) + com.honeyspace.ui.common.parser.a.d(this.featureList, this.label.hashCode() * 31, 31);
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("GeneralPreferredContentLog(label=");
        sb2.append(this.label);
        sb2.append(", featureList=");
        sb2.append(this.featureList);
        sb2.append(", timestamp=");
        return e.j(sb2, this.timestamp, ')');
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i6) {
        k.m(parcel, "out");
        parcel.writeString(this.label);
        parcel.writeStringList(this.featureList);
        parcel.writeLong(this.timestamp);
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public GeneralPreferredContentLog(String str, long j10) {
        this(str, new ArrayList(), j10);
        k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
    }
}
