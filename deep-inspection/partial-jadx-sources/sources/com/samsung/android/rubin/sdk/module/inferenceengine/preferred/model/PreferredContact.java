package com.samsung.android.rubin.sdk.module.inferenceengine.preferred.model;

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
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class PreferredContact {

    @ContractKey(key = "confidence")
    private final float confidence;

    @ContractKey(key = "contacts_id")
    private final long contactId;

    @ContractKey(key = "display_name")
    private final String displayName;

    @ContractKey(key = "end_time")
    private final long endTime;

    @ContractKey(key = "hit_count")
    private final int hitCount;

    @ContractKey(key = "is_confident")
    @ContractMapper(IntToBooleanMapper.class)
    private final boolean isConfident;

    @ContractKey(key = "is_starred")
    @ContractMapper(IntToBooleanMapper.class)
    private final boolean isStarred;

    @ContractKey(key = "main_phone_number")
    private final String mainPhoneNumber;

    @ContractKey(key = "preferred_call_type")
    @ContractMapper(CallTypeMapper.class)
    private final CallType preferredCallType;

    @ContractKey(key = "start_time")
    private final long startTime;

    @ContractKey(key = "total_count")
    private final int totalCount;

    @ContractKey(key = "tpo_context")
    @ContractMapper(TpoContextMapper.class)
    private final TpoContext tpoContext;

    @ContractKey(key = "tpo_reference_id")
    private final long tpoReferenceId;

    @ContractKey(key = "updated_time")
    private final long updatedTime;

    @ContractKey(key = "week_type")
    @ContractMapper(WeekTypeMapper.class)
    private final WeekType weekType;

    public PreferredContact() {
        this(0L, 0L, null, null, 0L, 0L, null, false, null, null, 0.0f, false, 0, 0, 0L, 32767, null);
    }

    public final long component1() {
        return this.startTime;
    }

    public final String component10() {
        return this.mainPhoneNumber;
    }

    public final float component11() {
        return this.confidence;
    }

    public final boolean component12() {
        return this.isConfident;
    }

    public final int component13() {
        return this.hitCount;
    }

    public final int component14() {
        return this.totalCount;
    }

    public final long component15() {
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

    public final long component6() {
        return this.contactId;
    }

    public final String component7() {
        return this.displayName;
    }

    public final boolean component8() {
        return this.isStarred;
    }

    public final CallType component9() {
        return this.preferredCallType;
    }

    public final PreferredContact copy(long j10, long j11, WeekType weekType, TpoContext tpoContext, long j12, long j13, String str, boolean z2, CallType callType, String str2, float f10, boolean z3, int i6, int i10, long j14) {
        k.m(weekType, "weekType");
        k.m(tpoContext, "tpoContext");
        k.m(str, "displayName");
        k.m(callType, "preferredCallType");
        k.m(str2, "mainPhoneNumber");
        return new PreferredContact(j10, j11, weekType, tpoContext, j12, j13, str, z2, callType, str2, f10, z3, i6, i10, j14);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof PreferredContact)) {
            return false;
        }
        PreferredContact preferredContact = (PreferredContact) obj;
        return this.startTime == preferredContact.startTime && this.endTime == preferredContact.endTime && this.weekType == preferredContact.weekType && k.d(this.tpoContext, preferredContact.tpoContext) && this.tpoReferenceId == preferredContact.tpoReferenceId && this.contactId == preferredContact.contactId && k.d(this.displayName, preferredContact.displayName) && this.isStarred == preferredContact.isStarred && this.preferredCallType == preferredContact.preferredCallType && k.d(this.mainPhoneNumber, preferredContact.mainPhoneNumber) && Float.compare(this.confidence, preferredContact.confidence) == 0 && this.isConfident == preferredContact.isConfident && this.hitCount == preferredContact.hitCount && this.totalCount == preferredContact.totalCount && this.updatedTime == preferredContact.updatedTime;
    }

    public final float getConfidence() {
        return this.confidence;
    }

    public final long getContactId() {
        return this.contactId;
    }

    public final String getDisplayName() {
        return this.displayName;
    }

    public final long getEndTime() {
        return this.endTime;
    }

    public final int getHitCount() {
        return this.hitCount;
    }

    public final String getMainPhoneNumber() {
        return this.mainPhoneNumber;
    }

    public final CallType getPreferredCallType() {
        return this.preferredCallType;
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

    public final long getUpdatedTime() {
        return this.updatedTime;
    }

    public final WeekType getWeekType() {
        return this.weekType;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v11, types: [int] */
    /* JADX WARN: Type inference failed for: r0v16, types: [int] */
    /* JADX WARN: Type inference failed for: r1v19 */
    /* JADX WARN: Type inference failed for: r1v20 */
    /* JADX WARN: Type inference failed for: r1v9, types: [int] */
    /* JADX WARN: Type inference failed for: r2v1 */
    /* JADX WARN: Type inference failed for: r2v2, types: [int] */
    /* JADX WARN: Type inference failed for: r2v4 */
    public int hashCode() {
        int iF = e.f(this.displayName, android.support.v4.media.e.h(this.contactId, android.support.v4.media.e.h(this.tpoReferenceId, (this.tpoContext.hashCode() + ((this.weekType.hashCode() + android.support.v4.media.e.h(this.endTime, Long.hashCode(this.startTime) * 31, 31)) * 31)) * 31, 31), 31), 31);
        boolean z2 = this.isStarred;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int iG = android.support.v4.media.e.g(this.confidence, e.f(this.mainPhoneNumber, (this.preferredCallType.hashCode() + ((iF + r10) * 31)) * 31, 31), 31);
        boolean z3 = this.isConfident;
        return Long.hashCode(this.updatedTime) + e.e(this.totalCount, e.e(this.hitCount, (iG + (z3 ? 1 : z3)) * 31, 31), 31);
    }

    public final boolean isConfident() {
        return this.isConfident;
    }

    public final boolean isStarred() {
        return this.isStarred;
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("PreferredContact(startTime=");
        sb2.append(this.startTime);
        sb2.append(", endTime=");
        sb2.append(this.endTime);
        sb2.append(", weekType=");
        sb2.append(this.weekType);
        sb2.append(", tpoContext=");
        sb2.append(this.tpoContext);
        sb2.append(", tpoReferenceId=");
        sb2.append(this.tpoReferenceId);
        sb2.append(", contactId=");
        sb2.append(this.contactId);
        sb2.append(", displayName=");
        sb2.append(this.displayName);
        sb2.append(", isStarred=");
        sb2.append(this.isStarred);
        sb2.append(", preferredCallType=");
        sb2.append(this.preferredCallType);
        sb2.append(", mainPhoneNumber=");
        sb2.append(this.mainPhoneNumber);
        sb2.append(", confidence=");
        sb2.append(this.confidence);
        sb2.append(", isConfident=");
        sb2.append(this.isConfident);
        sb2.append(", hitCount=");
        sb2.append(this.hitCount);
        sb2.append(", totalCount=");
        sb2.append(this.totalCount);
        sb2.append(", updatedTime=");
        return e.j(sb2, this.updatedTime, ')');
    }

    public PreferredContact(long j10, long j11, WeekType weekType, TpoContext tpoContext, long j12, long j13, String str, boolean z2, CallType callType, String str2, float f10, boolean z3, int i6, int i10, long j14) {
        k.m(weekType, "weekType");
        k.m(tpoContext, "tpoContext");
        k.m(str, "displayName");
        k.m(callType, "preferredCallType");
        k.m(str2, "mainPhoneNumber");
        this.startTime = j10;
        this.endTime = j11;
        this.weekType = weekType;
        this.tpoContext = tpoContext;
        this.tpoReferenceId = j12;
        this.contactId = j13;
        this.displayName = str;
        this.isStarred = z2;
        this.preferredCallType = callType;
        this.mainPhoneNumber = str2;
        this.confidence = f10;
        this.isConfident = z3;
        this.hitCount = i6;
        this.totalCount = i10;
        this.updatedTime = j14;
    }

    public /* synthetic */ PreferredContact(long j10, long j11, WeekType weekType, TpoContext tpoContext, long j12, long j13, String str, boolean z2, CallType callType, String str2, float f10, boolean z3, int i6, int i10, long j14, int i11, f fVar) {
        this((i11 & 1) != 0 ? -1L : j10, (i11 & 2) != 0 ? -1L : j11, (i11 & 4) != 0 ? WeekType.UNKNOWN : weekType, (i11 & 8) != 0 ? Tpo.Unknown.UNKNOWN : tpoContext, (i11 & 16) != 0 ? -1L : j12, (i11 & 32) != 0 ? -1L : j13, (i11 & 64) != 0 ? "UNKNOWN" : str, (i11 & 128) != 0 ? false : z2, (i11 & 256) != 0 ? CallType.UNKNOWN : callType, (i11 & AppTransitionParams.TransitionParams.FLAG_ALPHA) == 0 ? str2 : "UNKNOWN", (i11 & 1024) != 0 ? -1.0f : f10, (i11 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) == 0 ? z3 : false, (i11 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? -1 : i6, (i11 & AppTransitionParams.TransitionParams.FLAG_CROP) == 0 ? i10 : -1, (i11 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? -1L : j14);
    }
}
