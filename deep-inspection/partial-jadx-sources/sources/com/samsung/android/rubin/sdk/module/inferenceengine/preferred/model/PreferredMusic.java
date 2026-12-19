package com.samsung.android.rubin.sdk.module.inferenceengine.preferred.model;

import android.support.v4.media.e;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.search.plugin.honeyboard.PluginHoneyBoardConstants;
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
public final class PreferredMusic {

    @ContractKey(key = PluginHoneyBoardConstants.Melon.CONTENTS_CATEGORY_ALBUM)
    private final String album;

    @ContractKey(key = "confidence")
    private final float confidence;

    @ContractKey(key = "end_time")
    private final long endTime;

    @ContractKey(key = "hit_count")
    private final int hitCount;

    @ContractKey(key = "is_confident")
    @ContractMapper(IntToBooleanMapper.class)
    private final boolean isConfident;

    @ContractKey(key = "start_time")
    private final long startTime;

    @ContractKey(key = "total_count")
    private final int totalCount;

    @ContractKey(key = "tpo_context")
    @ContractMapper(TpoContextMapper.class)
    private final TpoContext tpoContext;

    @ContractKey(key = "tpo_reference_id")
    private final long tpoReferenceId;

    @ContractKey(key = "track")
    private final String track;

    @ContractKey(key = "updated_time")
    private final long updatedTime;

    @ContractKey(key = "week_type")
    @ContractMapper(WeekTypeMapper.class)
    private final WeekType weekType;

    public PreferredMusic() {
        this(0L, 0L, null, null, 0L, 0.0f, false, 0, 0, 0L, null, null, 4095, null);
    }

    public final long component1() {
        return this.startTime;
    }

    public final long component10() {
        return this.updatedTime;
    }

    public final String component11() {
        return this.track;
    }

    public final String component12() {
        return this.album;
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

    public final float component6() {
        return this.confidence;
    }

    public final boolean component7() {
        return this.isConfident;
    }

    public final int component8() {
        return this.hitCount;
    }

    public final int component9() {
        return this.totalCount;
    }

    public final PreferredMusic copy(long j10, long j11, WeekType weekType, TpoContext tpoContext, long j12, float f10, boolean z2, int i6, int i10, long j13, String str, String str2) {
        k.m(weekType, "weekType");
        k.m(tpoContext, "tpoContext");
        k.m(str, "track");
        k.m(str2, PluginHoneyBoardConstants.Melon.CONTENTS_CATEGORY_ALBUM);
        return new PreferredMusic(j10, j11, weekType, tpoContext, j12, f10, z2, i6, i10, j13, str, str2);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof PreferredMusic)) {
            return false;
        }
        PreferredMusic preferredMusic = (PreferredMusic) obj;
        return this.startTime == preferredMusic.startTime && this.endTime == preferredMusic.endTime && this.weekType == preferredMusic.weekType && k.d(this.tpoContext, preferredMusic.tpoContext) && this.tpoReferenceId == preferredMusic.tpoReferenceId && Float.compare(this.confidence, preferredMusic.confidence) == 0 && this.isConfident == preferredMusic.isConfident && this.hitCount == preferredMusic.hitCount && this.totalCount == preferredMusic.totalCount && this.updatedTime == preferredMusic.updatedTime && k.d(this.track, preferredMusic.track) && k.d(this.album, preferredMusic.album);
    }

    public final String getAlbum() {
        return this.album;
    }

    public final float getConfidence() {
        return this.confidence;
    }

    public final long getEndTime() {
        return this.endTime;
    }

    public final int getHitCount() {
        return this.hitCount;
    }

    public final long getStartTime() {
        return this.startTime;
    }

    public final int getTotalCount() {
        return this.totalCount;
    }

    public final TpoContext getTpoContext() {
        return this.tpoContext;
    }

    public final long getTpoReferenceId() {
        return this.tpoReferenceId;
    }

    public final String getTrack() {
        return this.track;
    }

    public final long getUpdatedTime() {
        return this.updatedTime;
    }

    public final WeekType getWeekType() {
        return this.weekType;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v10, types: [int] */
    /* JADX WARN: Type inference failed for: r1v13 */
    /* JADX WARN: Type inference failed for: r1v14 */
    /* JADX WARN: Type inference failed for: r1v8, types: [int] */
    public int hashCode() {
        int iG = e.g(this.confidence, e.h(this.tpoReferenceId, (this.tpoContext.hashCode() + ((this.weekType.hashCode() + e.h(this.endTime, Long.hashCode(this.startTime) * 31, 31)) * 31)) * 31, 31), 31);
        boolean z2 = this.isConfident;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return this.album.hashCode() + i4.e.f(this.track, e.h(this.updatedTime, i4.e.e(this.totalCount, i4.e.e(this.hitCount, (iG + r10) * 31, 31), 31), 31), 31);
    }

    public final boolean isConfident() {
        return this.isConfident;
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("PreferredMusic(startTime=");
        sb2.append(this.startTime);
        sb2.append(", endTime=");
        sb2.append(this.endTime);
        sb2.append(", weekType=");
        sb2.append(this.weekType);
        sb2.append(", tpoContext=");
        sb2.append(this.tpoContext);
        sb2.append(", tpoReferenceId=");
        sb2.append(this.tpoReferenceId);
        sb2.append(", confidence=");
        sb2.append(this.confidence);
        sb2.append(", isConfident=");
        sb2.append(this.isConfident);
        sb2.append(", hitCount=");
        sb2.append(this.hitCount);
        sb2.append(", totalCount=");
        sb2.append(this.totalCount);
        sb2.append(", updatedTime=");
        sb2.append(this.updatedTime);
        sb2.append(", track=");
        sb2.append(this.track);
        sb2.append(", album=");
        return i4.e.k(sb2, this.album, ')');
    }

    public PreferredMusic(long j10, long j11, WeekType weekType, TpoContext tpoContext, long j12, float f10, boolean z2, int i6, int i10, long j13, String str, String str2) {
        k.m(weekType, "weekType");
        k.m(tpoContext, "tpoContext");
        k.m(str, "track");
        k.m(str2, PluginHoneyBoardConstants.Melon.CONTENTS_CATEGORY_ALBUM);
        this.startTime = j10;
        this.endTime = j11;
        this.weekType = weekType;
        this.tpoContext = tpoContext;
        this.tpoReferenceId = j12;
        this.confidence = f10;
        this.isConfident = z2;
        this.hitCount = i6;
        this.totalCount = i10;
        this.updatedTime = j13;
        this.track = str;
        this.album = str2;
    }

    public /* synthetic */ PreferredMusic(long j10, long j11, WeekType weekType, TpoContext tpoContext, long j12, float f10, boolean z2, int i6, int i10, long j13, String str, String str2, int i11, f fVar) {
        this((i11 & 1) != 0 ? -1L : j10, (i11 & 2) != 0 ? -1L : j11, (i11 & 4) != 0 ? WeekType.UNKNOWN : weekType, (i11 & 8) != 0 ? Tpo.Unknown.UNKNOWN : tpoContext, (i11 & 16) != 0 ? -1L : j12, (i11 & 32) != 0 ? -1.0f : f10, (i11 & 64) != 0 ? false : z2, (i11 & 128) != 0 ? -1 : i6, (i11 & 256) == 0 ? i10 : -1, (i11 & AppTransitionParams.TransitionParams.FLAG_ALPHA) == 0 ? j13 : -1L, (i11 & 1024) != 0 ? "UNKNOWN" : str, (i11 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) == 0 ? str2 : "UNKNOWN");
    }
}
