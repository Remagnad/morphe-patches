package com.samsung.android.rubin.inferenceengine.contextanalytics.engine.analyzers.general.model;

import android.os.Parcel;
import android.os.Parcelable;
import com.honeyspace.ui.common.data.SharedDataConstants;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class GeneralMultiLabelClassificationContent implements Parcelable {
    public static final Parcelable.Creator<GeneralMultiLabelClassificationContent> CREATOR = new Creator();
    private final List<GeneralLRContent> contents;
    private final String label;

    public static final class Creator implements Parcelable.Creator<GeneralMultiLabelClassificationContent> {
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public final GeneralMultiLabelClassificationContent createFromParcel(Parcel parcel) {
            k.m(parcel, "parcel");
            String string = parcel.readString();
            int i6 = parcel.readInt();
            ArrayList arrayList = new ArrayList(i6);
            for (int i10 = 0; i10 != i6; i10++) {
                arrayList.add(GeneralLRContent.CREATOR.createFromParcel(parcel));
            }
            return new GeneralMultiLabelClassificationContent(string, arrayList);
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // android.os.Parcelable.Creator
        public final GeneralMultiLabelClassificationContent[] newArray(int i6) {
            return new GeneralMultiLabelClassificationContent[i6];
        }
    }

    public GeneralMultiLabelClassificationContent(String str, List<GeneralLRContent> list) {
        k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        k.m(list, "contents");
        this.label = str;
        this.contents = list;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ GeneralMultiLabelClassificationContent copy$default(GeneralMultiLabelClassificationContent generalMultiLabelClassificationContent, String str, List list, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            str = generalMultiLabelClassificationContent.label;
        }
        if ((i6 & 2) != 0) {
            list = generalMultiLabelClassificationContent.contents;
        }
        return generalMultiLabelClassificationContent.copy(str, list);
    }

    public final String component1() {
        return this.label;
    }

    public final List<GeneralLRContent> component2() {
        return this.contents;
    }

    public final GeneralMultiLabelClassificationContent copy(String str, List<GeneralLRContent> list) {
        k.m(str, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        k.m(list, "contents");
        return new GeneralMultiLabelClassificationContent(str, list);
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof GeneralMultiLabelClassificationContent)) {
            return false;
        }
        GeneralMultiLabelClassificationContent generalMultiLabelClassificationContent = (GeneralMultiLabelClassificationContent) obj;
        return k.d(this.label, generalMultiLabelClassificationContent.label) && k.d(this.contents, generalMultiLabelClassificationContent.contents);
    }

    public final List<GeneralLRContent> getContents() {
        return this.contents;
    }

    public final String getLabel() {
        return this.label;
    }

    public int hashCode() {
        return this.contents.hashCode() + (this.label.hashCode() * 31);
    }

    public String toString() {
        return "GeneralMultiLabelClassificationContent(label=" + this.label + ", contents=" + this.contents + ')';
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i6) {
        k.m(parcel, "out");
        parcel.writeString(this.label);
        List<GeneralLRContent> list = this.contents;
        parcel.writeInt(list.size());
        Iterator<GeneralLRContent> it = list.iterator();
        while (it.hasNext()) {
            it.next().writeToParcel(parcel, i6);
        }
    }
}
