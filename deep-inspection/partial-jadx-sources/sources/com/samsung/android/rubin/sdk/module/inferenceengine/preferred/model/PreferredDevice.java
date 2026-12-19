package com.samsung.android.rubin.sdk.module.inferenceengine.preferred.model;

import android.support.v4.media.e;
import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.lib.episode.EternalContract;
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
public final class PreferredDevice {

    @ContractKey(key = "confidence")
    private final float confidence;

    @ContractKey(key = "device_connected_count")
    private final int connectedCount;

    @ContractKey(key = "device_address")
    private final String deviceAddress;

    @ContractKey(key = "main_category")
    private final int deviceMainCategory;

    @ContractKey(key = "device_meta")
    private final String deviceMeta;

    @ContractKey(key = "device_name")
    private final String deviceName;

    @ContractKey(key = "sub_category")
    private final int deviceSubCategory;

    @ContractKey(key = "device_type")
    @ContractMapper(DeviceTypeMapper.class)
    private final DeviceType deviceType;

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

    @ContractKey(key = "updated_time")
    private final long updatedTime;

    @ContractKey(key = "week_type")
    @ContractMapper(WeekTypeMapper.class)
    private final WeekType weekType;

    public PreferredDevice() {
        this(0L, 0L, null, null, 0L, null, null, null, 0, 0, null, 0, 0.0f, false, 0, 0, 0L, 131071, null);
    }

    public final long component1() {
        return this.startTime;
    }

    public final int component10() {
        return this.deviceSubCategory;
    }

    public final DeviceType component11() {
        return this.deviceType;
    }

    public final int component12() {
        return this.connectedCount;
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
        return this.deviceAddress;
    }

    public final String component7() {
        return this.deviceName;
    }

    public final String component8() {
        return this.deviceMeta;
    }

    public final int component9() {
        return this.deviceMainCategory;
    }

    public final PreferredDevice copy(long j10, long j11, WeekType weekType, TpoContext tpoContext, long j12, String str, String str2, String str3, int i6, int i10, DeviceType deviceType, int i11, float f10, boolean z2, int i12, int i13, long j13) {
        k.m(weekType, "weekType");
        k.m(tpoContext, "tpoContext");
        k.m(str, "deviceAddress");
        k.m(str2, "deviceName");
        k.m(str3, "deviceMeta");
        k.m(deviceType, EternalContract.EXTRA_DEVICE_TYPE);
        return new PreferredDevice(j10, j11, weekType, tpoContext, j12, str, str2, str3, i6, i10, deviceType, i11, f10, z2, i12, i13, j13);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof PreferredDevice)) {
            return false;
        }
        PreferredDevice preferredDevice = (PreferredDevice) obj;
        return this.startTime == preferredDevice.startTime && this.endTime == preferredDevice.endTime && this.weekType == preferredDevice.weekType && k.d(this.tpoContext, preferredDevice.tpoContext) && this.tpoReferenceId == preferredDevice.tpoReferenceId && k.d(this.deviceAddress, preferredDevice.deviceAddress) && k.d(this.deviceName, preferredDevice.deviceName) && k.d(this.deviceMeta, preferredDevice.deviceMeta) && this.deviceMainCategory == preferredDevice.deviceMainCategory && this.deviceSubCategory == preferredDevice.deviceSubCategory && this.deviceType == preferredDevice.deviceType && this.connectedCount == preferredDevice.connectedCount && Float.compare(this.confidence, preferredDevice.confidence) == 0 && this.isConfident == preferredDevice.isConfident && this.hitCount == preferredDevice.hitCount && this.totalCount == preferredDevice.totalCount && this.updatedTime == preferredDevice.updatedTime;
    }

    public final float getConfidence() {
        return this.confidence;
    }

    public final int getConnectedCount() {
        return this.connectedCount;
    }

    public final String getDeviceAddress() {
        return this.deviceAddress;
    }

    public final int getDeviceMainCategory() {
        return this.deviceMainCategory;
    }

    public final String getDeviceMeta() {
        return this.deviceMeta;
    }

    public final String getDeviceName() {
        return this.deviceName;
    }

    public final int getDeviceSubCategory() {
        return this.deviceSubCategory;
    }

    public final DeviceType getDeviceType() {
        return this.deviceType;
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

    public final long getUpdatedTime() {
        return this.updatedTime;
    }

    public final WeekType getWeekType() {
        return this.weekType;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v17, types: [int] */
    /* JADX WARN: Type inference failed for: r1v17, types: [int] */
    /* JADX WARN: Type inference failed for: r1v21 */
    /* JADX WARN: Type inference failed for: r1v22 */
    public int hashCode() {
        int iG = e.g(this.confidence, i4.e.e(this.connectedCount, (this.deviceType.hashCode() + i4.e.e(this.deviceSubCategory, i4.e.e(this.deviceMainCategory, i4.e.f(this.deviceMeta, i4.e.f(this.deviceName, i4.e.f(this.deviceAddress, e.h(this.tpoReferenceId, (this.tpoContext.hashCode() + ((this.weekType.hashCode() + e.h(this.endTime, Long.hashCode(this.startTime) * 31, 31)) * 31)) * 31, 31), 31), 31), 31), 31), 31)) * 31, 31), 31);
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
        StringBuilder sb2 = new StringBuilder("PreferredDevice(startTime=");
        sb2.append(this.startTime);
        sb2.append(", endTime=");
        sb2.append(this.endTime);
        sb2.append(", weekType=");
        sb2.append(this.weekType);
        sb2.append(", tpoContext=");
        sb2.append(this.tpoContext);
        sb2.append(", tpoReferenceId=");
        sb2.append(this.tpoReferenceId);
        sb2.append(", deviceAddress=");
        sb2.append(this.deviceAddress);
        sb2.append(", deviceName=");
        sb2.append(this.deviceName);
        sb2.append(", deviceMeta=");
        sb2.append(this.deviceMeta);
        sb2.append(", deviceMainCategory=");
        sb2.append(this.deviceMainCategory);
        sb2.append(", deviceSubCategory=");
        sb2.append(this.deviceSubCategory);
        sb2.append(", deviceType=");
        sb2.append(this.deviceType);
        sb2.append(", connectedCount=");
        sb2.append(this.connectedCount);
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

    public PreferredDevice(long j10, long j11, WeekType weekType, TpoContext tpoContext, long j12, String str, String str2, String str3, int i6, int i10, DeviceType deviceType, int i11, float f10, boolean z2, int i12, int i13, long j13) {
        k.m(weekType, "weekType");
        k.m(tpoContext, "tpoContext");
        k.m(str, "deviceAddress");
        k.m(str2, "deviceName");
        k.m(str3, "deviceMeta");
        k.m(deviceType, EternalContract.EXTRA_DEVICE_TYPE);
        this.startTime = j10;
        this.endTime = j11;
        this.weekType = weekType;
        this.tpoContext = tpoContext;
        this.tpoReferenceId = j12;
        this.deviceAddress = str;
        this.deviceName = str2;
        this.deviceMeta = str3;
        this.deviceMainCategory = i6;
        this.deviceSubCategory = i10;
        this.deviceType = deviceType;
        this.connectedCount = i11;
        this.confidence = f10;
        this.isConfident = z2;
        this.hitCount = i12;
        this.totalCount = i13;
        this.updatedTime = j13;
    }

    public /* synthetic */ PreferredDevice(long j10, long j11, WeekType weekType, TpoContext tpoContext, long j12, String str, String str2, String str3, int i6, int i10, DeviceType deviceType, int i11, float f10, boolean z2, int i12, int i13, long j13, int i14, f fVar) {
        this((i14 & 1) != 0 ? -1L : j10, (i14 & 2) != 0 ? -1L : j11, (i14 & 4) != 0 ? WeekType.UNKNOWN : weekType, (i14 & 8) != 0 ? Tpo.Unknown.UNKNOWN : tpoContext, (i14 & 16) != 0 ? -1L : j12, (i14 & 32) != 0 ? "UNKNOWN" : str, (i14 & 64) != 0 ? "UNKNOWN" : str2, (i14 & 128) == 0 ? str3 : "UNKNOWN", (i14 & 256) != 0 ? -1 : i6, (i14 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? -1 : i10, (i14 & 1024) != 0 ? DeviceType.UNKNOWN : deviceType, (i14 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? -1 : i11, (i14 & AppTransitionParams.TransitionParams.FLAG_SCALE) != 0 ? -1.0f : f10, (i14 & AppTransitionParams.TransitionParams.FLAG_CROP) != 0 ? false : z2, (i14 & AppTransitionParams.TransitionParams.FLAG_WITHOUT_ICON) != 0 ? -1 : i12, (i14 & AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM) != 0 ? -1 : i13, (i14 & AppTransitionParams.TransitionParams.FLAG_WIDGET) != 0 ? -1L : j13);
    }
}
