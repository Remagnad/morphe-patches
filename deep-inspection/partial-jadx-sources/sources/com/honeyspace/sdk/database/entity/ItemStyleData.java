package com.honeyspace.sdk.database.entity;

import com.honeyspace.ui.common.parser.a;
import gi.k;
import i4.e;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class ItemStyleData {
    private byte[] blobData;

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    private final int f6259id;
    private Integer intData;
    private final int itemId;
    private Float realData;
    private final String styleName;
    private String textData;

    public ItemStyleData(int i6, int i10, String str, String str2, Integer num, Float f10, byte[] bArr) {
        k.m(str, "styleName");
        this.f6259id = i6;
        this.itemId = i10;
        this.styleName = str;
        this.textData = str2;
        this.intData = num;
        this.realData = f10;
        this.blobData = bArr;
    }

    public static /* synthetic */ ItemStyleData copy$default(ItemStyleData itemStyleData, int i6, int i10, String str, String str2, Integer num, Float f10, byte[] bArr, int i11, Object obj) {
        if ((i11 & 1) != 0) {
            i6 = itemStyleData.f6259id;
        }
        if ((i11 & 2) != 0) {
            i10 = itemStyleData.itemId;
        }
        int i12 = i10;
        if ((i11 & 4) != 0) {
            str = itemStyleData.styleName;
        }
        String str3 = str;
        if ((i11 & 8) != 0) {
            str2 = itemStyleData.textData;
        }
        String str4 = str2;
        if ((i11 & 16) != 0) {
            num = itemStyleData.intData;
        }
        Integer num2 = num;
        if ((i11 & 32) != 0) {
            f10 = itemStyleData.realData;
        }
        Float f11 = f10;
        if ((i11 & 64) != 0) {
            bArr = itemStyleData.blobData;
        }
        return itemStyleData.copy(i6, i12, str3, str4, num2, f11, bArr);
    }

    public final int component1() {
        return this.f6259id;
    }

    public final int component2() {
        return this.itemId;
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

    public final ItemStyleData copy(int i6, int i10, String str, String str2, Integer num, Float f10, byte[] bArr) {
        k.m(str, "styleName");
        return new ItemStyleData(i6, i10, str, str2, num, f10, bArr);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof ItemStyleData)) {
            return false;
        }
        ItemStyleData itemStyleData = (ItemStyleData) obj;
        return this.f6259id == itemStyleData.f6259id && this.itemId == itemStyleData.itemId && k.d(this.styleName, itemStyleData.styleName) && k.d(this.textData, itemStyleData.textData) && k.d(this.intData, itemStyleData.intData) && k.d(this.realData, itemStyleData.realData) && k.d(this.blobData, itemStyleData.blobData);
    }

    public final byte[] getBlobData() {
        return this.blobData;
    }

    public final int getId() {
        return this.f6259id;
    }

    public final Integer getIntData() {
        return this.intData;
    }

    public final int getItemId() {
        return this.itemId;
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
        int iF = e.f(this.styleName, e.e(this.itemId, Integer.hashCode(this.f6259id) * 31, 31), 31);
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
        int i6 = this.f6259id;
        int i10 = this.itemId;
        String str = this.styleName;
        String str2 = this.textData;
        Integer num = this.intData;
        Float f10 = this.realData;
        String string = Arrays.toString(this.blobData);
        StringBuilder sbS = android.support.v4.media.e.s("ItemStyleData(id=", i6, ", itemId=", i10, ", styleName=");
        android.support.v4.media.e.A(sbS, str, ", textData=", str2, ", intData=");
        sbS.append(num);
        sbS.append(", realData=");
        sbS.append(f10);
        sbS.append(", blobData=");
        return a.m(sbS, string, ")");
    }
}
