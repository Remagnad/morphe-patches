package com.samsung.android.rubin.inferenceengine.contextanalytics.engine.analyzers.general.model;

import android.os.Parcel;
import android.os.Parcelable;
import com.honeyspace.ui.common.data.SharedDataConstants;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class GeneralMultiLabelClassification implements Parcelable {
    public static final Parcelable.Creator<GeneralMultiLabelClassification> CREATOR = new Creator();
    private final String label;
    private final List<GeneralLRLog> logs;

    public static final class Creator implements Parcelable.Creator<GeneralMultiLabelClassification> {
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public final GeneralMultiLabelClassification createFromParcel(Parcel parcel) {
            k.m(parcel, "parcel");
            String string = parcel.readString();
            int i6 = parcel.readInt();
            ArrayList arrayList = new ArrayList(i6);
            for (int i10 = 0; i10 != i6; i10++) {
                arrayList.add(GeneralLRLog.CREATOR.createFromParcel(parcel));
            }
            return new GeneralMultiLabelClassification(string, arrayList);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public final GeneralMultiLabelClassification[] newArray(int i6) {
            return new GeneralMultiLabelClassification[i6];
        }
    }

    public GeneralMultiLabelClassification(String str, List<GeneralLRLog> list) {
        k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        k.m(list, "logs");
        this.label = str;
        this.logs = list;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ GeneralMultiLabelClassification copy$default(GeneralMultiLabelClassification generalMultiLabelClassification, String str, List list, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            str = generalMultiLabelClassification.label;
        }
        if ((i6 & 2) != 0) {
            list = generalMultiLabelClassification.logs;
        }
        return generalMultiLabelClassification.copy(str, list);
    }

    public final String component1() {
        return this.label;
    }

    public final List<GeneralLRLog> component2() {
        return this.logs;
    }

    public final GeneralMultiLabelClassification copy(String str, List<GeneralLRLog> list) {
        k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        k.m(list, "logs");
        return new GeneralMultiLabelClassification(str, list);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof GeneralMultiLabelClassification)) {
            return false;
        }
        GeneralMultiLabelClassification generalMultiLabelClassification = (GeneralMultiLabelClassification) obj;
        return k.d(this.label, generalMultiLabelClassification.label) && k.d(this.logs, generalMultiLabelClassification.logs);
    }

    public final String getLabel() {
        return this.label;
    }

    public final List<GeneralLRLog> getLogs() {
        return this.logs;
    }

    public int hashCode() {
        return this.logs.hashCode() + (this.label.hashCode() * 31);
    }

    public String toString() {
        return "GeneralMultiLabelClassification(label=" + this.label + ", logs=" + this.logs + ')';
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i6) {
        k.m(parcel, "out");
        parcel.writeString(this.label);
        List<GeneralLRLog> list = this.logs;
        parcel.writeInt(list.size());
        Iterator<GeneralLRLog> it = list.iterator();
        while (it.hasNext()) {
            it.next().writeToParcel(parcel, i6);
        }
    }
}
