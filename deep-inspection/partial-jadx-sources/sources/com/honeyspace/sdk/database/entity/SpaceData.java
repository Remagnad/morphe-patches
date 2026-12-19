package com.honeyspace.sdk.database.entity;

import com.honeyspace.common.constants.ParserConstants;
import gi.k;
import i4.e;

/* JADX INFO: loaded from: classes.dex */
public final class SpaceData {
    private final String dbName;
    private final String packageName;
    private final String title;
    private final String uniqueKey;

    public SpaceData(String str, String str2, String str3, String str4) {
        k.m(str, "dbName");
        k.m(str2, "title");
        k.m(str3, "uniqueKey");
        k.m(str4, ParserConstants.ATTR_PACKAGE_NAME);
        this.dbName = str;
        this.title = str2;
        this.uniqueKey = str3;
        this.packageName = str4;
    }

    public static /* synthetic */ SpaceData copy$default(SpaceData spaceData, String str, String str2, String str3, String str4, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            str = spaceData.dbName;
        }
        if ((i6 & 2) != 0) {
            str2 = spaceData.title;
        }
        if ((i6 & 4) != 0) {
            str3 = spaceData.uniqueKey;
        }
        if ((i6 & 8) != 0) {
            str4 = spaceData.packageName;
        }
        return spaceData.copy(str, str2, str3, str4);
    }

    public final String component1() {
        return this.dbName;
    }

    public final String component2() {
        return this.title;
    }

    public final String component3() {
        return this.uniqueKey;
    }

    public final String component4() {
        return this.packageName;
    }

    public final SpaceData copy(String str, String str2, String str3, String str4) {
        k.m(str, "dbName");
        k.m(str2, "title");
        k.m(str3, "uniqueKey");
        k.m(str4, ParserConstants.ATTR_PACKAGE_NAME);
        return new SpaceData(str, str2, str3, str4);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof SpaceData)) {
            return false;
        }
        SpaceData spaceData = (SpaceData) obj;
        return k.d(this.dbName, spaceData.dbName) && k.d(this.title, spaceData.title) && k.d(this.uniqueKey, spaceData.uniqueKey) && k.d(this.packageName, spaceData.packageName);
    }

    public final String getDbName() {
        return this.dbName;
    }

    public final String getPackageName() {
        return this.packageName;
    }

    public final String getTitle() {
        return this.title;
    }

    public final String getUniqueKey() {
        return this.uniqueKey;
    }

    public int hashCode() {
        return this.packageName.hashCode() + e.f(this.uniqueKey, e.f(this.title, this.dbName.hashCode() * 31, 31), 31);
    }

    public String toString() {
        String str = this.dbName;
        String str2 = this.title;
        String str3 = this.uniqueKey;
        String str4 = this.packageName;
        StringBuilder sbM = e.m("SpaceData(dbName=", str, ", title=", str2, ", uniqueKey=");
        sbM.append(str3);
        sbM.append(", packageName=");
        sbM.append(str4);
        sbM.append(")");
        return sbM.toString();
    }
}
