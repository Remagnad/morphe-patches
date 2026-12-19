package com.samsung.android.rubin.sdk.module.inferenceengine.apppreference.model;

import com.android.systemui.shared.system.PeopleProviderUtils;
import com.honeyspace.common.constants.ParserConstants;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import com.samsung.android.rubin.sdk.common.IntToBooleanMapper;
import com.samsung.android.rubin.sdk.common.Tpo;
import com.samsung.android.rubin.sdk.common.TpoContext;
import com.samsung.android.rubin.sdk.common.TpoContextMapper;
import com.samsung.android.rubin.sdk.common.WeekType;
import com.samsung.android.rubin.sdk.common.WeekTypeMapper;
import com.samsung.android.sdk.cover.ScoverState;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class App {

    @ContractKey(key = "confidence")
    private final float confidence;

    @ContractKey(key = "end_time")
    private final long endTime;

    @ContractKey(key = "is_confident")
    @ContractMapper(IntToBooleanMapper.class)
    private final boolean isConfident;

    @ContractKey(key = PeopleProviderUtils.EXTRAS_KEY_PACKAGE_NAME)
    private final String packageName;

    @ContractKey(key = "start_time")
    private final long startTime;

    @ContractKey(key = "tpo_context")
    @ContractMapper(TpoContextMapper.class)
    private final TpoContext tpoContext;

    @ContractKey(key = "tpo_reference_id")
    private final int tpoReferenceId;

    @ContractKey(key = "week_type")
    @ContractMapper(WeekTypeMapper.class)
    private final WeekType weekType;

    public App() {
        this(null, 0L, 0L, null, 0, null, false, 0.0f, ScoverState.TYPE_NFC_SMART_COVER, null);
    }

    public final WeekType component1() {
        return this.weekType;
    }

    public final long component2() {
        return this.startTime;
    }

    public final long component3() {
        return this.endTime;
    }

    public final TpoContext component4() {
        return this.tpoContext;
    }

    public final int component5() {
        return this.tpoReferenceId;
    }

    public final String component6() {
        return this.packageName;
    }

    public final boolean component7() {
        return this.isConfident;
    }

    public final float component8() {
        return this.confidence;
    }

    public final App copy(WeekType weekType, long j10, long j11, TpoContext tpoContext, int i6, String str, boolean z2, float f10) {
        k.m(weekType, "weekType");
        k.m(tpoContext, "tpoContext");
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        return new App(weekType, j10, j11, tpoContext, i6, str, z2, f10);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof App)) {
            return false;
        }
        App app = (App) obj;
        return this.weekType == app.weekType && this.startTime == app.startTime && this.endTime == app.endTime && k.d(this.tpoContext, app.tpoContext) && this.tpoReferenceId == app.tpoReferenceId && k.d(this.packageName, app.packageName) && this.isConfident == app.isConfident && Float.compare(this.confidence, app.confidence) == 0;
    }

    public final float getConfidence() {
        return this.confidence;
    }

    public final long getEndTime() {
        return this.endTime;
    }

    public final String getPackageName() {
        return this.packageName;
    }

    public final long getStartTime() {
        return this.startTime;
    }

    public final TpoContext getTpoContext() {
        return this.tpoContext;
    }

    public final int getTpoReferenceId() {
        return this.tpoReferenceId;
    }

    public final WeekType getWeekType() {
        return this.weekType;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v8, types: [int] */
    /* JADX WARN: Type inference failed for: r1v10 */
    /* JADX WARN: Type inference failed for: r1v8, types: [int] */
    /* JADX WARN: Type inference failed for: r1v9 */
    public int hashCode() {
        int iF = e.f(this.packageName, e.e(this.tpoReferenceId, (this.tpoContext.hashCode() + android.support.v4.media.e.h(this.endTime, android.support.v4.media.e.h(this.startTime, this.weekType.hashCode() * 31, 31), 31)) * 31, 31), 31);
        boolean z2 = this.isConfident;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        return Float.hashCode(this.confidence) + ((iF + r10) * 31);
    }

    public final boolean isConfident() {
        return this.isConfident;
    }

    public String toString() {
        return "App(weekType=" + this.weekType + ", startTime=" + this.startTime + ", endTime=" + this.endTime + ", tpoContext=" + this.tpoContext + ", tpoReferenceId=" + this.tpoReferenceId + ", packageName=" + this.packageName + ", isConfident=" + this.isConfident + ", confidence=" + this.confidence + ')';
    }

    public App(WeekType weekType, long j10, long j11, TpoContext tpoContext, int i6, String str, boolean z2, float f10) {
        k.m(weekType, "weekType");
        k.m(tpoContext, "tpoContext");
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        this.weekType = weekType;
        this.startTime = j10;
        this.endTime = j11;
        this.tpoContext = tpoContext;
        this.tpoReferenceId = i6;
        this.packageName = str;
        this.isConfident = z2;
        this.confidence = f10;
    }

    public /* synthetic */ App(WeekType weekType, long j10, long j11, TpoContext tpoContext, int i6, String str, boolean z2, float f10, int i10, f fVar) {
        this((i10 & 1) != 0 ? WeekType.Companion.fromString("UNKNOWN") : weekType, (i10 & 2) != 0 ? -1L : j10, (i10 & 4) == 0 ? j11 : -1L, (i10 & 8) != 0 ? Tpo.Unknown.UNKNOWN : tpoContext, (i10 & 16) != 0 ? -1 : i6, (i10 & 32) != 0 ? "" : str, (i10 & 64) != 0 ? false : z2, (i10 & 128) != 0 ? -1.0f : f10);
    }
}
