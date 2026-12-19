package com.samsung.android.gtscell.data;

import gi.k;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class GtsExpression {
    private final boolean disabled;
    private final List<GtsExpressionValue> expressionSubValues;
    private final GtsExpressionValue expressionValue;
    private final String itemKey;
    private final String subTitle;
    private final String title;

    /* JADX WARN: Multi-variable type inference failed */
    public GtsExpression(String str, String str2, String str3, boolean z2, GtsExpressionValue gtsExpressionValue, List<? extends GtsExpressionValue> list) {
        k.n(str, "itemKey");
        k.n(str2, "title");
        k.n(str3, "subTitle");
        k.n(gtsExpressionValue, "expressionValue");
        k.n(list, "expressionSubValues");
        this.itemKey = str;
        this.title = str2;
        this.subTitle = str3;
        this.disabled = z2;
        this.expressionValue = gtsExpressionValue;
        this.expressionSubValues = list;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ GtsExpression copy$default(GtsExpression gtsExpression, String str, String str2, String str3, boolean z2, GtsExpressionValue gtsExpressionValue, List list, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            str = gtsExpression.itemKey;
        }
        if ((i6 & 2) != 0) {
            str2 = gtsExpression.title;
        }
        String str4 = str2;
        if ((i6 & 4) != 0) {
            str3 = gtsExpression.subTitle;
        }
        String str5 = str3;
        if ((i6 & 8) != 0) {
            z2 = gtsExpression.disabled;
        }
        boolean z3 = z2;
        if ((i6 & 16) != 0) {
            gtsExpressionValue = gtsExpression.expressionValue;
        }
        GtsExpressionValue gtsExpressionValue2 = gtsExpressionValue;
        if ((i6 & 32) != 0) {
            list = gtsExpression.expressionSubValues;
        }
        return gtsExpression.copy(str, str4, str5, z3, gtsExpressionValue2, list);
    }

    public final String component1() {
        return this.itemKey;
    }

    public final String component2() {
        return this.title;
    }

    public final String component3() {
        return this.subTitle;
    }

    public final boolean component4() {
        return this.disabled;
    }

    public final GtsExpressionValue component5() {
        return this.expressionValue;
    }

    public final List<GtsExpressionValue> component6() {
        return this.expressionSubValues;
    }

    public final GtsExpression copy(String str, String str2, String str3, boolean z2, GtsExpressionValue gtsExpressionValue, List<? extends GtsExpressionValue> list) {
        k.n(str, "itemKey");
        k.n(str2, "title");
        k.n(str3, "subTitle");
        k.n(gtsExpressionValue, "expressionValue");
        k.n(list, "expressionSubValues");
        return new GtsExpression(str, str2, str3, z2, gtsExpressionValue, list);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof GtsExpression)) {
            return false;
        }
        GtsExpression gtsExpression = (GtsExpression) obj;
        return k.d(this.itemKey, gtsExpression.itemKey) && k.d(this.title, gtsExpression.title) && k.d(this.subTitle, gtsExpression.subTitle) && this.disabled == gtsExpression.disabled && k.d(this.expressionValue, gtsExpression.expressionValue) && k.d(this.expressionSubValues, gtsExpression.expressionSubValues);
    }

    public final boolean getDisabled() {
        return this.disabled;
    }

    public final List<GtsExpressionValue> getExpressionSubValues() {
        return this.expressionSubValues;
    }

    public final GtsExpressionValue getExpressionValue() {
        return this.expressionValue;
    }

    public final String getItemKey() {
        return this.itemKey;
    }

    public final String getSubTitle() {
        return this.subTitle;
    }

    public final String getTitle() {
        return this.title;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v8, types: [int] */
    /* JADX WARN: Type inference failed for: r2v12 */
    /* JADX WARN: Type inference failed for: r2v15 */
    /* JADX WARN: Type inference failed for: r2v7, types: [int] */
    public int hashCode() {
        String str = this.itemKey;
        int iHashCode = (str != null ? str.hashCode() : 0) * 31;
        String str2 = this.title;
        int iHashCode2 = (iHashCode + (str2 != null ? str2.hashCode() : 0)) * 31;
        String str3 = this.subTitle;
        int iHashCode3 = (iHashCode2 + (str3 != null ? str3.hashCode() : 0)) * 31;
        boolean z2 = this.disabled;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = (iHashCode3 + r10) * 31;
        GtsExpressionValue gtsExpressionValue = this.expressionValue;
        int iHashCode4 = (i6 + (gtsExpressionValue != null ? gtsExpressionValue.hashCode() : 0)) * 31;
        List<GtsExpressionValue> list = this.expressionSubValues;
        return iHashCode4 + (list != null ? list.hashCode() : 0);
    }

    public String toString() {
        return "GtsExpression(itemKey=" + this.itemKey + ", title=" + this.title + ", subTitle=" + this.subTitle + ", disabled=" + this.disabled + ", expressionValue=" + this.expressionValue + ", expressionSubValues=" + this.expressionSubValues + ")";
    }
}
