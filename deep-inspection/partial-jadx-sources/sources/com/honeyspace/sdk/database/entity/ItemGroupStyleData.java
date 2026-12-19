package com.honeyspace.sdk.database.entity;

import com.honeyspace.ui.common.parser.a;
import gi.k;
import i4.e;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class ItemGroupStyleData {
    private byte[] blobData;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f6258id;
    private Integer intData;
    private final int itemGroupId;
    private Float realData;
    private final String styleName;
    private String textData;

    public ItemGroupStyleData(int i6, int i10, String str, String str2, Integer num, Float f10, byte[] bArr) {
        k.m(str, "styleName");
        this.f6258id = i6;
        this.itemGroupId = i10;
        this.styleName = str;
        this.textData = str2;
        this.intData = num;
        this.realData = f10;
        this.blobData = bArr;
    }

    public static /* synthetic */ ItemGroupStyleData copy$default(ItemGroupStyleData itemGroupStyleData, int i6, int i10, String str, String str2, Integer num, Float f10, byte[] bArr, int i11, Object obj) {
        if ((i11 & 1) != 0) {
            i6 = itemGroupStyleData.f6258id;
        }
        if ((i11 & 2) != 0) {
            i10 = itemGroupStyleData.itemGroupId;
        }
        int i12 = i10;
        if ((i11 & 4) != 0) {
            str = itemGroupStyleData.styleName;
        }
        String str3 = str;
        if ((i11 & 8) != 0) {
            str2 = itemGroupStyleData.textData;
        }
        String str4 = str2;
        if ((i11 & 16) != 0) {
            num = itemGroupStyleData.intData;
        }
        Integer num2 = num;
        if ((i11 & 32) != 0) {
            f10 = itemGroupStyleData.realData;
        }
        Float f11 = f10;
        if ((i11 & 64) != 0) {
            bArr = itemGroupStyleData.blobData;
        }
        return itemGroupStyleData.copy(i6, i12, str3, str4, num2, f11, bArr);
    }

    public final int component1() {
        return this.f6258id;
    }

    public final int component2() {
        return this.itemGroupId;
    }

    public final String component3() {
        return this.styleName;
    }

    public final String component4() {
        return this.textData;
    }

    public final Integer component5() {
        return this.intData;
    }

    public final Float component6() {
        return this.realData;
    }

    public final byte[] component7() {
        return this.blobData;
    }

    public final ItemGroupStyleData copy(int i6, int i10, String str, String str2, Integer num, Float f10, byte[] bArr) {
        k.m(str, "styleName");
        return new ItemGroupStyleData(i6, i10, str, str2, num, f10, bArr);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ItemGroupStyleData)) {
            return false;
        }
        ItemGroupStyleData itemGroupStyleData = (ItemGroupStyleData) obj;
        return this.f6258id == itemGroupStyleData.f6258id && this.itemGroupId == itemGroupStyleData.itemGroupId && k.d(this.styleName, itemGroupStyleData.styleName) && k.d(this.textData, itemGroupStyleData.textData) && k.d(this.intData, itemGroupStyleData.intData) && k.d(this.realData, itemGroupStyleData.realData) && k.d(this.blobData, itemGroupStyleData.blobData);
    }

    public final byte[] getBlobData() {
        return this.blobData;
    }

    public final int getId() {
        return this.f6258id;
    }

    public final Integer getIntData() {
        return this.intData;
    }

    public final int getItemGroupId() {
        return this.itemGroupId;
    }

    public final Float getRealData() {
        return this.realData;
    }

    public final String getStyleName() {
        return this.styleName;
    }

    public final String getTextData() {
        return this.textData;
    }

    public int hashCode() {
        int iF = e.f(this.styleName, e.e(this.itemGroupId, Integer.hashCode(this.f6258id) * 31, 31), 31);
        String str = this.textData;
        int iHashCode = (iF + (str == null ? 0 : str.hashCode())) * 31;
        Integer num = this.intData;
        int iHashCode2 = (iHashCode + (num == null ? 0 : num.hashCode())) * 31;
        Float f10 = this.realData;
        int iHashCode3 = (iHashCode2 + (f10 == null ? 0 : f10.hashCode())) * 31;
        byte[] bArr = this.blobData;
        return iHashCode3 + (bArr != null ? Arrays.hashCode(bArr) : 0);
    }

    public final void setBlobData(byte[] bArr) {
        this.blobData = bArr;
    }

    public final void setIntData(Integer num) {
        this.intData = num;
    }

    public final void setRealData(Float f10) {
        this.realData = f10;
    }

    public final void setTextData(String str) {
        this.textData = str;
    }

    public String toString() {
        int i6 = this.f6258id;
        int i10 = this.itemGroupId;
        String str = this.styleName;
        String str2 = this.textData;
        Integer num = this.intData;
        Float f10 = this.realData;
        String string = Arrays.toString(this.blobData);
        StringBuilder sbS = android.support.v4.media.e.s("ItemGroupStyleData(id=", i6, ", itemGroupId=", i10, ", styleName=");
        android.support.v4.media.e.A(sbS, str, ", textData=", str2, ", intData=");
        sbS.append(num);
        sbS.append(", realData=");
        sbS.append(f10);
        sbS.append(", blobData=");
        return a.m(sbS, string, ")");
    }
}
