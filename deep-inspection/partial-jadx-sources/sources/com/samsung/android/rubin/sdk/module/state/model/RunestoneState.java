package com.samsung.android.rubin.sdk.module.state.model;

import com.android.systemui.shared.launcher.ViewCompat;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneState {

    @ContractKey(isMandatory = true, key = "currentRubinState")
    @ContractMapper(RunestoneEnableConditionMapper.class)
    private final RunestoneEnableCondition currentRubinState;

    @ContractKey(key = "isCriticalUpdateNeeded")
    private final Boolean isCriticalUpdateNeeded;

    @ContractKey(key = "isDeviceRubinSupported")
    private final Boolean isDeviceRunestoneSupported;

    @ContractKey(key = "isDeviceRubinWorkable")
    private final Boolean isDeviceRunestoneWorkable;

    @ContractKey(key = "isEnabledInSupportedApps")
    private final Boolean isEnabledInSupportedApps;

    @ContractKey(key = "isIcsAcceptedInSamsungAccount")
    private final Boolean isIcsAcceptedInSA;

    @ContractKey(key = "isIcsEnabledOnDevice")
    private final Boolean isIcsEnabledOnDevice;

    @ContractKey(key = "call")
    private final Boolean isSiHistoryOfCall;

    @ContractKey(key = "location")
    private final Boolean isSiLocation;

    @ContractKey(key = "keyword")
    private final Boolean isSiSearchKeyword;

    @ContractKey(key = "url")
    private final Boolean isSiUrl;

    @ContractKey(key = "currentWatchRubinState")
    private final Boolean isWatchRunestoneEnabled;

    @ContractKey(key = "wifiOnly")
    private final Boolean isWifiOnly;

    public RunestoneState() {
        this(null, null, null, null, null, null, null, null, null, null, null, null, null, 8191, null);
    }

    public final RunestoneEnableCondition component1() {
        return this.currentRubinState;
    }

    public final Boolean component10() {
        return this.isSiUrl;
    }

    public final Boolean component11() {
        return this.isSiLocation;
    }

    public final Boolean component12() {
        return this.isWifiOnly;
    }

    public final Boolean component13() {
        return this.isWatchRunestoneEnabled;
    }

    public final Boolean component2() {
        return this.isDeviceRunestoneSupported;
    }

    public final Boolean component3() {
        return this.isDeviceRunestoneWorkable;
    }

    public final Boolean component4() {
        return this.isIcsAcceptedInSA;
    }

    public final Boolean component5() {
        return this.isIcsEnabledOnDevice;
    }

    public final Boolean component6() {
        return this.isEnabledInSupportedApps;
    }

    public final Boolean component7() {
        return this.isCriticalUpdateNeeded;
    }

    public final Boolean component8() {
        return this.isSiHistoryOfCall;
    }

    public final Boolean component9() {
        return this.isSiSearchKeyword;
    }

    public final RunestoneState copy(RunestoneEnableCondition runestoneEnableCondition, Boolean bool, Boolean bool2, Boolean bool3, Boolean bool4, Boolean bool5, Boolean bool6, Boolean bool7, Boolean bool8, Boolean bool9, Boolean bool10, Boolean bool11, Boolean bool12) {
        k.m(runestoneEnableCondition, "currentRubinState");
        return new RunestoneState(runestoneEnableCondition, bool, bool2, bool3, bool4, bool5, bool6, bool7, bool8, bool9, bool10, bool11, bool12);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof RunestoneState)) {
            return false;
        }
        RunestoneState runestoneState = (RunestoneState) obj;
        return this.currentRubinState == runestoneState.currentRubinState && k.d(this.isDeviceRunestoneSupported, runestoneState.isDeviceRunestoneSupported) && k.d(this.isDeviceRunestoneWorkable, runestoneState.isDeviceRunestoneWorkable) && k.d(this.isIcsAcceptedInSA, runestoneState.isIcsAcceptedInSA) && k.d(this.isIcsEnabledOnDevice, runestoneState.isIcsEnabledOnDevice) && k.d(this.isEnabledInSupportedApps, runestoneState.isEnabledInSupportedApps) && k.d(this.isCriticalUpdateNeeded, runestoneState.isCriticalUpdateNeeded) && k.d(this.isSiHistoryOfCall, runestoneState.isSiHistoryOfCall) && k.d(this.isSiSearchKeyword, runestoneState.isSiSearchKeyword) && k.d(this.isSiUrl, runestoneState.isSiUrl) && k.d(this.isSiLocation, runestoneState.isSiLocation) && k.d(this.isWifiOnly, runestoneState.isWifiOnly) && k.d(this.isWatchRunestoneEnabled, runestoneState.isWatchRunestoneEnabled);
    }

    public final RunestoneEnableCondition getCurrentRubinState() {
        return this.currentRubinState;
    }

    public int hashCode() {
        int iHashCode = this.currentRubinState.hashCode() * 31;
        Boolean bool = this.isDeviceRunestoneSupported;
        int iHashCode2 = (iHashCode + (bool == null ? 0 : bool.hashCode())) * 31;
        Boolean bool2 = this.isDeviceRunestoneWorkable;
        int iHashCode3 = (iHashCode2 + (bool2 == null ? 0 : bool2.hashCode())) * 31;
        Boolean bool3 = this.isIcsAcceptedInSA;
        int iHashCode4 = (iHashCode3 + (bool3 == null ? 0 : bool3.hashCode())) * 31;
        Boolean bool4 = this.isIcsEnabledOnDevice;
        int iHashCode5 = (iHashCode4 + (bool4 == null ? 0 : bool4.hashCode())) * 31;
        Boolean bool5 = this.isEnabledInSupportedApps;
        int iHashCode6 = (iHashCode5 + (bool5 == null ? 0 : bool5.hashCode())) * 31;
        Boolean bool6 = this.isCriticalUpdateNeeded;
        int iHashCode7 = (iHashCode6 + (bool6 == null ? 0 : bool6.hashCode())) * 31;
        Boolean bool7 = this.isSiHistoryOfCall;
        int iHashCode8 = (iHashCode7 + (bool7 == null ? 0 : bool7.hashCode())) * 31;
        Boolean bool8 = this.isSiSearchKeyword;
        int iHashCode9 = (iHashCode8 + (bool8 == null ? 0 : bool8.hashCode())) * 31;
        Boolean bool9 = this.isSiUrl;
        int iHashCode10 = (iHashCode9 + (bool9 == null ? 0 : bool9.hashCode())) * 31;
        Boolean bool10 = this.isSiLocation;
        int iHashCode11 = (iHashCode10 + (bool10 == null ? 0 : bool10.hashCode())) * 31;
        Boolean bool11 = this.isWifiOnly;
        int iHashCode12 = (iHashCode11 + (bool11 == null ? 0 : bool11.hashCode())) * 31;
        Boolean bool12 = this.isWatchRunestoneEnabled;
        return iHashCode12 + (bool12 != null ? bool12.hashCode() : 0);
    }

    public final Boolean isCriticalUpdateNeeded() {
        return this.isCriticalUpdateNeeded;
    }

    public final Boolean isDeviceRunestoneSupported() {
        return this.isDeviceRunestoneSupported;
    }

    public final Boolean isDeviceRunestoneWorkable() {
        return this.isDeviceRunestoneWorkable;
    }

    public final Boolean isEnabledInSupportedApps() {
        return this.isEnabledInSupportedApps;
    }

    public final Boolean isIcsAcceptedInSA() {
        return this.isIcsAcceptedInSA;
    }

    public final Boolean isIcsEnabledOnDevice() {
        return this.isIcsEnabledOnDevice;
    }

    public final Boolean isSiHistoryOfCall() {
        return this.isSiHistoryOfCall;
    }

    public final Boolean isSiLocation() {
        return this.isSiLocation;
    }

    public final Boolean isSiSearchKeyword() {
        return this.isSiSearchKeyword;
    }

    public final Boolean isSiUrl() {
        return this.isSiUrl;
    }

    public final Boolean isWatchRunestoneEnabled() {
        return this.isWatchRunestoneEnabled;
    }

    public final Boolean isWifiOnly() {
        return this.isWifiOnly;
    }

    public String toString() {
        return "RunestoneState(currentRubinState=" + this.currentRubinState + ", isDeviceRunestoneSupported=" + this.isDeviceRunestoneSupported + ", isDeviceRunestoneWorkable=" + this.isDeviceRunestoneWorkable + ", isIcsAcceptedInSA=" + this.isIcsAcceptedInSA + ", isIcsEnabledOnDevice=" + this.isIcsEnabledOnDevice + ", isEnabledInSupportedApps=" + this.isEnabledInSupportedApps + ", isCriticalUpdateNeeded=" + this.isCriticalUpdateNeeded + ", isSiHistoryOfCall=" + this.isSiHistoryOfCall + ", isSiSearchKeyword=" + this.isSiSearchKeyword + ", isSiUrl=" + this.isSiUrl + ", isSiLocation=" + this.isSiLocation + ", isWifiOnly=" + this.isWifiOnly + ", isWatchRunestoneEnabled=" + this.isWatchRunestoneEnabled + ')';
    }

    public RunestoneState(RunestoneEnableCondition runestoneEnableCondition, Boolean bool, Boolean bool2, Boolean bool3, Boolean bool4, Boolean bool5, Boolean bool6, Boolean bool7, Boolean bool8, Boolean bool9, Boolean bool10, Boolean bool11, Boolean bool12) {
        k.m(runestoneEnableCondition, "currentRubinState");
        this.currentRubinState = runestoneEnableCondition;
        this.isDeviceRunestoneSupported = bool;
        this.isDeviceRunestoneWorkable = bool2;
        this.isIcsAcceptedInSA = bool3;
        this.isIcsEnabledOnDevice = bool4;
        this.isEnabledInSupportedApps = bool5;
        this.isCriticalUpdateNeeded = bool6;
        this.isSiHistoryOfCall = bool7;
        this.isSiSearchKeyword = bool8;
        this.isSiUrl = bool9;
        this.isSiLocation = bool10;
        this.isWifiOnly = bool11;
        this.isWatchRunestoneEnabled = bool12;
    }

    public /* synthetic */ RunestoneState(RunestoneEnableCondition runestoneEnableCondition, Boolean bool, Boolean bool2, Boolean bool3, Boolean bool4, Boolean bool5, Boolean bool6, Boolean bool7, Boolean bool8, Boolean bool9, Boolean bool10, Boolean bool11, Boolean bool12, int i6, f fVar) {
        this((i6 & 1) != 0 ? RunestoneEnableCondition.UNKNOWN : runestoneEnableCondition, (i6 & 2) != 0 ? null : bool, (i6 & 4) != 0 ? null : bool2, (i6 & 8) != 0 ? null : bool3, (i6 & 16) != 0 ? null : bool4, (i6 & 32) != 0 ? null : bool5, (i6 & 64) != 0 ? null : bool6, (i6 & 128) != 0 ? null : bool7, (i6 & 256) != 0 ? null : bool8, (i6 & AppTransitionParams.TransitionParams.FLAG_ALPHA) != 0 ? null : bool9, (i6 & 1024) != 0 ? null : bool10, (i6 & ViewCompat.DRAG_FLAG_REQUEST_SURFACE_FOR_RETURN_ANIMATION) != 0 ? null : bool11, (i6 & AppTransitionParams.TransitionParams.FLAG_SCALE) == 0 ? bool12 : null);
    }
}
