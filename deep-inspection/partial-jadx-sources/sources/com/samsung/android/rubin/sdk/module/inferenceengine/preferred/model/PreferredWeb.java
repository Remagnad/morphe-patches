package com.samsung.android.rubin.sdk.module.inferenceengine.preferred.model;

import android.support.v4.media.e;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import com.samsung.android.rubin.sdk.common.IntToBooleanMapper;
import com.samsung.android.rubin.sdk.common.Tpo;
import com.samsung.android.rubin.sdk.common.TpoContext;
import com.samsung.android.rubin.sdk.common.TpoContextMapper;
import com.samsung.android.rubin.sdk.common.WeekType;
import com.samsung.android.rubin.sdk.common.WeekTypeMapper;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class PreferredWeb {

    @ContractKey(key = "alias")
    private final String alias;

    @ContractKey(key = "confidence")
    private final float confidence;

    @ContractKey(key = "dominant")
    private final String dominant;

    @ContractKey(key = "end_time")
    private final long endTime;

    @ContractKey(key = "favicon")
    private final String favicon;

    @ContractKey(key = "hit_count")
    private final int hitCount;

    @ContractKey(key = "is_confident")
    @ContractMapper(IntToBooleanMapper.class)
    private final boolean isConfident;

    @ContractKey(key = "language")
    private final String language;

    @ContractKey(key = "start_time")
    private final long startTime;

    @ContractKey(key = "title")
    private final String title;

    @ContractKey(key = "total_count")
    private final int totalCount;

    @ContractKey(key = "touchicon")
    private final String touchicon;

    @ContractKey(key = "tpo_context")
    @ContractMapper(TpoContextMapper.class)
    private final TpoContext tpoContext;

    @ContractKey(key = "tpo_reference_id")
    private final long tpoReferenceId;

    @ContractKey(key = "updated_time")
    private final long updatedTime;

    @ContractKey(key = "url")
    private final String url;

    @ContractKey(key = "week_type")
    @ContractMapper(WeekTypeMapper.class)
    private final WeekType weekType;

    public PreferredWeb() {
        this(0L, 0L, null, null, 0L, null, null, null, null, null, null, null, 0.0f, false, 0, 0, 0L, 131071, null);
    }

    public final long component1() {
        return this.startTime;
    }

    public final String component10() {
        return this.dominant;
    }

    public final String component11() {
        return this.alias;
    }

    public final String component12() {
        return this.language;
    }

    public final float component13() {
        return this.confidence;
    }

    public final boolean component14() {
        return this.isConfident;
    }

    public final int component15() {
        return this.hitCount;
    }

    public final int component16() {
        return this.totalCount;
    }

    public final long component17() {
        return this.updatedTime;
    }

    public final long component2() {
        return this.endTime;
    }

    public final WeekType component3() {
        return this.weekType;
    }

    public final TpoContext component4() {
        return this.tpoContext;
    }

    public final long component5() {
        return this.tpoReferenceId;
    }

    public final String component6() {
        return this.title;
    }

    public final String component7() {
        return this.url;
    }

    public final String component8() {
        return this.favicon;
    }

    public final String component9() {
        return this.touchicon;
    }

    public final PreferredWeb copy(long j10, long j11, WeekType weekType, TpoContext tpoContext, long j12, String str, String str2, String str3, String str4, String str5, String str6, String str7, float f10, boolean z2, int i6, int i10, long j13) {
        k.m(weekType, "weekType");
        k.m(tpoContext, "tpoContext");
        k.m(str, "title");
        k.m(str2, "url");
        k.m(str3, "favicon");
        k.m(str4, "touchicon");
        k.m(str5, "dominant");
        k.m(str6, "alias");
        k.m(str7, "language");
        return new PreferredWeb(j10, j11, weekType, tpoContext, j12, str, str2, str3, str4, str5, str6, str7, f10, z2, i6, i10, j13);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof PreferredWeb)) {
            return false;
        }
        PreferredWeb preferredWeb = (PreferredWeb) obj;
        return this.startTime == preferredWeb.startTime && this.endTime == preferredWeb.endTime && this.weekType == preferredWeb.weekType && k.d(this.tpoContext, preferredWeb.tpoContext) && this.tpoReferenceId == preferredWeb.tpoReferenceId && k.d(this.title, preferredWeb.title) && k.d(this.url, preferredWeb.url) && k.d(this.favicon, preferredWeb.favicon) && k.d(this.touchicon, preferredWeb.touchicon) && k.d(this.dominant, preferredWeb.dominant) && k.d(this.alias, preferredWeb.alias) && k.d(this.language, preferredWeb.language) && Float.compare(this.confidence, preferredWeb.confidence) == 0 && this.isConfident == preferredWeb.isConfident && this.hitCount == preferredWeb.hitCount && this.totalCount == preferredWeb.totalCount && this.updatedTime == preferredWeb.updatedTime;
    }

    public final String getAlias() {
        return this.alias;
    }

    public final float getConfidence() {
        return this.confidence;
    }

    public final String getDominant() {
        return this.dominant;
    }

    public final long getEndTime() {
        return this.endTime;
    }

    public final String getFavicon() {
        return this.favicon;
    }

    public final int getHitCount() {
        return this.hitCount;
    }

    public final String getLanguage() {
        return this.language;
    }

    public final long getStartTime() {
        return this.startTime;
    }

    public final String getTitle() {
        return this.title;
    }

    public final int getTotalCount() {
        return this.totalCount;
    }

    public final String getTouchicon() {
        return this.touchicon;
    }

    public final TpoContext getTpoContext() {
        return this.tpoContext;
    }

    public final long getTpoReferenceId() {
        return this.tpoReferenceId;
    }

    public final long getUpdatedTime() {
        return this.updatedTime;
    }

    public final String getUrl() {
        return this.url;
    }

    public final WeekType getWeekType() {
        return this.weekType;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v17, types: [int] */
    /* JADX WARN: Type inference failed for: r1v15, types: [int] */
    /* JADX WARN: Type inference failed for: r1v19 */
    /* JADX WARN: Type inference failed for: r1v20 */
    public int hashCode() {
        int iG = e.g(this.confidence, i4.e.f(this.language, i4.e.f(this.alias, i4.e.f(this.dominant, i4.e.f(this.touchicon, i4.e.f(this.favicon, i4.e.f(this.url, i4.e.f(this.title, e.h(this.tpoReferenceId, (this.tpoContext.hashCode() + ((this.weekType.hashCode() + e.h(this.endTime, Long.hashCode(this.startTime) * 31, 31)) * 31)) * 31, 31), 31), 31), 31), 31), 31), 31), 31), 31);
        boolean z2 = this.isConfident;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return Long.hashCode(this.updatedTime) + i4.e.e(this.totalCount, i4.e.e(this.hitCount, (iG + r10) * 31, 31), 31);
    }

    public final boolean isConfident() {
        return this.isConfident;
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("PreferredWeb(startTime=");
        sb2.append(this.startTime);
        sb2.append(", endTime=");
        sb2.append(this.endTime);
        sb2.append(", weekType=");
        sb2.append(this.weekType);
        sb2.append(", tpoContext=");
        sb2.append(this.tpoContext);
        sb2.append(", tpoReferenceId=");
        sb2.append(this.tpoReferenceId);
        sb2.append(", title=");
        sb2.append(this.title);
        sb2.append(", url=");
        sb2.append(this.url);
        sb2.append(", favicon=");
        sb2.append(this.favicon);
        sb2.append(", touchicon=");
        sb2.append(this.touchicon);
        sb2.append(", dominant=");
        sb2.append(this.dominant);
        sb2.append(", alias=");
        sb2.append(this.alias);
        sb2.append(", language=");
        sb2.append(this.language);
        sb2.append(", confidence=");
        sb2.append(this.confidence);
        sb2.append(", isConfident=");
        sb2.append(this.isConfident);
        sb2.append(", hitCount=");
        sb2.append(this.hitCount);
        sb2.append(", totalCount=");
        sb2.append(this.totalCount);
        sb2.append(", updatedTime=");
        return i4.e.j(sb2, this.updatedTime, ')');
    }

    public PreferredWeb(long j10, long j11, WeekType weekType, TpoContext tpoContext, long j12, String str, String str2, String str3, String str4, String str5, String str6, String str7, float f10, boolean z2, int i6, int i10, long j13) {
        k.m(weekType, "weekType");
        k.m(tpoContext, "tpoContext");
        k.m(str, "title");
        k.m(str2, "url");
        k.m(str3, "favicon");
        k.m(str4, "touchicon");
        k.m(str5, "dominant");
        k.m(str6, "alias");
        k.m(str7, "language");
        this.startTime = j10;
        this.endTime = j11;
        this.weekType = weekType;
        this.tpoContext = tpoContext;
        this.tpoReferenceId = j12;
        this.title = str;
        this.url = str2;
        this.favicon = str3;
        this.touchicon = str4;
        this.dominant = str5;
        this.alias = str6;
        this.language = str7;
        this.confidence = f10;
        this.isConfident = z2;
        this.hitCount = i6;
        this.totalCount = i10;
        this.updatedTime = j13;
    }

    public /* synthetic */ PreferredWeb(long j10, long j11, WeekType weekType, TpoContext tpoContext, long j12, String str, String str2, String str3, String str4, String str5, String str6, String str7, float f10, boolean z2, int i6, int i10, long j13, int i11, f fVar) {
        this((i11 & 1) != 0 ? -1L : j10, (i11 & 2) != 0 ? -1L : j11, (i11 & 4) != 0 ? WeekType.UNKNOWN : weekType, (i11 & 8) != 0 ? Tpo.Unknown.UNKNOWN : tpoContext, (i11 & 16) != 0 ? -1L : j12, (i11 & 32) != 0 ? "UNKNOWN" : str, (i11 & 64) != 0 ? "UNKNOWN" : str2, (i11 & 128) != 0 ? "UNKNOWN" : str3, (i11 & 256) != 0 ? "UNKNOWN" : str4, (i11 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? "UNKNOWN" : str5, (i11 & 1024) != 0 ? "UNKNOWN" : str6, (i11 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? "UNKNOWN" : str7, (i11 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? -1.0f : f10, (i11 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? false : z2, (i11 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? -1 : i6, (i11 & AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM) == 0 ? i10 : -1, (i11 & AppTransitionParams.TransitionParams.FLAG_WIDGET) != 0 ? -1L : j13);
    }
}
