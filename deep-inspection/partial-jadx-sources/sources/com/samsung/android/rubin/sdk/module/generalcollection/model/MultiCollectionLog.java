package com.samsung.android.rubin.sdk.module.generalcollection.model;

import android.support.v4.media.e;
import com.honeyspace.ui.common.parser.a;
import gi.k;
import java.util.List;
import java.util.Map;
import java.util.TimeZone;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class MultiCollectionLog {
    private List<? extends Map<String, String>> cdl;
    private String collectionId;
    private long time;
    private String timezone;

    public MultiCollectionLog(String str, List<? extends Map<String, String>> list, long j10, String str2) {
        k.m(str, "collectionId");
        k.m(list, "cdl");
        k.m(str2, "timezone");
        this.collectionId = str;
        this.cdl = list;
        this.time = j10;
        this.timezone = str2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ MultiCollectionLog copy$default(MultiCollectionLog multiCollectionLog, String str, List list, long j10, String str2, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            str = multiCollectionLog.collectionId;
        }
        if ((i6 & 2) != 0) {
            list = multiCollectionLog.cdl;
        }
        List list2 = list;
        if ((i6 & 4) != 0) {
            j10 = multiCollectionLog.time;
        }
        long j11 = j10;
        if ((i6 & 8) != 0) {
            str2 = multiCollectionLog.timezone;
        }
        return multiCollectionLog.copy(str, list2, j11, str2);
    }

    public final String component1() {
        return this.collectionId;
    }

    public final List<Map<String, String>> component2() {
        return this.cdl;
    }

    public final long component3() {
        return this.time;
    }

    public final String component4() {
        return this.timezone;
    }

    public final MultiCollectionLog copy(String str, List<? extends Map<String, String>> list, long j10, String str2) {
        k.m(str, "collectionId");
        k.m(list, "cdl");
        k.m(str2, "timezone");
        return new MultiCollectionLog(str, list, j10, str2);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof MultiCollectionLog)) {
            return false;
        }
        MultiCollectionLog multiCollectionLog = (MultiCollectionLog) obj;
        return k.d(this.collectionId, multiCollectionLog.collectionId) && k.d(this.cdl, multiCollectionLog.cdl) && this.time == multiCollectionLog.time && k.d(this.timezone, multiCollectionLog.timezone);
    }

    public final List<Map<String, String>> getCdl() {
        return this.cdl;
    }

    public final String getCollectionId() {
        return this.collectionId;
    }

    public final long getTime() {
        return this.time;
    }

    public final String getTimezone() {
        return this.timezone;
    }

    public int hashCode() {
        return this.timezone.hashCode() + e.h(this.time, a.d(this.cdl, this.collectionId.hashCode() * 31, 31), 31);
    }

    public final void setCdl(List<? extends Map<String, String>> list) {
        k.m(list, "<set-?>");
        this.cdl = list;
    }

    public final void setCollectionId(String str) {
        k.m(str, "<set-?>");
        this.collectionId = str;
    }

    public final void setTime(long j10) {
        this.time = j10;
    }

    public final void setTimezone(String str) {
        k.m(str, "<set-?>");
        this.timezone = str;
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("MultiCollectionLog(collectionId=");
        sb2.append(this.collectionId);
        sb2.append(", cdl=");
        sb2.append(this.cdl);
        sb2.append(", time=");
        sb2.append(this.time);
        sb2.append(", timezone=");
        return i4.e.k(sb2, this.timezone, ')');
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public /* synthetic */ MultiCollectionLog(String str, List list, long j10, String str2, int i6, f fVar) {
        String str3 = (i6 & 1) != 0 ? "" : str;
        long jCurrentTimeMillis = (i6 & 4) != 0 ? System.currentTimeMillis() : j10;
        if ((i6 & 8) != 0) {
            str2 = TimeZone.getDefault().getID();
            k.l(str2, "getDefault().id");
        }
        this(str3, list, jCurrentTimeMillis, str2);
    }
}
