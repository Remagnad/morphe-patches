package com.samsung.android.rubin.sdk.module.generalcollection.model;

import android.support.v4.media.e;
import gi.k;
import java.util.HashMap;
import java.util.Map;
import java.util.TimeZone;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class SingleCollectionLog {

    /* JADX INFO: renamed from: cd, reason: collision with root package name */
    private Map<String, String> f7649cd;
    private String collectionId;
    private long time;
    private String timezone;

    public SingleCollectionLog() {
        this(null, null, 0L, null, 15, null);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ SingleCollectionLog copy$default(SingleCollectionLog singleCollectionLog, String str, Map map, long j10, String str2, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            str = singleCollectionLog.collectionId;
        }
        if ((i6 & 2) != 0) {
            map = singleCollectionLog.f7649cd;
        }
        Map map2 = map;
        if ((i6 & 4) != 0) {
            j10 = singleCollectionLog.time;
        }
        long j11 = j10;
        if ((i6 & 8) != 0) {
            str2 = singleCollectionLog.timezone;
        }
        return singleCollectionLog.copy(str, map2, j11, str2);
    }

    public final String component1() {
        return this.collectionId;
    }

    public final Map<String, String> component2() {
        return this.f7649cd;
    }

    public final long component3() {
        return this.time;
    }

    public final String component4() {
        return this.timezone;
    }

    public final SingleCollectionLog copy(String str, Map<String, String> map, long j10, String str2) {
        k.m(str, "collectionId");
        k.m(map, "cd");
        k.m(str2, "timezone");
        return new SingleCollectionLog(str, map, j10, str2);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof SingleCollectionLog)) {
            return false;
        }
        SingleCollectionLog singleCollectionLog = (SingleCollectionLog) obj;
        return k.d(this.collectionId, singleCollectionLog.collectionId) && k.d(this.f7649cd, singleCollectionLog.f7649cd) && this.time == singleCollectionLog.time && k.d(this.timezone, singleCollectionLog.timezone);
    }

    public final Map<String, String> getCd() {
        return this.f7649cd;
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
        return this.timezone.hashCode() + e.h(this.time, (this.f7649cd.hashCode() + (this.collectionId.hashCode() * 31)) * 31, 31);
    }

    public final void setCd(Map<String, String> map) {
        k.m(map, "<set-?>");
        this.f7649cd = map;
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
        StringBuilder sb2 = new StringBuilder("SingleCollectionLog(collectionId=");
        sb2.append(this.collectionId);
        sb2.append(", cd=");
        sb2.append(this.f7649cd);
        sb2.append(", time=");
        sb2.append(this.time);
        sb2.append(", timezone=");
        return i4.e.k(sb2, this.timezone, ')');
    }

    public SingleCollectionLog(String str, Map<String, String> map, long j10, String str2) {
        k.m(str, "collectionId");
        k.m(map, "cd");
        k.m(str2, "timezone");
        this.collectionId = str;
        this.f7649cd = map;
        this.time = j10;
        this.timezone = str2;
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public /* synthetic */ SingleCollectionLog(String str, Map map, long j10, String str2, int i6, f fVar) {
        str = (i6 & 1) != 0 ? "" : str;
        Map map2 = (i6 & 2) != 0 ? new HashMap() : map;
        long jCurrentTimeMillis = (i6 & 4) != 0 ? System.currentTimeMillis() : j10;
        if ((i6 & 8) != 0) {
            str2 = TimeZone.getDefault().getID();
            k.l(str2, "getDefault().id");
        }
        this(str, map2, jCurrentTimeMillis, str2);
    }
}
