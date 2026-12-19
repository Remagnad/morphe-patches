package com.samsung.android.rubin.sdk.module.odm;

import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.util.CursorExtendFunctionsKt;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneOdmResult {

    @ContractKey(key = OdmProviderContract.OdmResult.COLUMN_ANALYZED_TIMESTAMP)
    private final long analyzedTimestamp;

    @ContractKey(key = "data")
    private final String data;

    @ContractKey(key = OdmProviderContract.OdmResult.COLUMN_DATA_NAME)
    private final String dataName;

    @ContractKey(key = "data_version")
    private final int dataVersion;

    public RunestoneOdmResult() {
        this(null, 0L, 0, null, 15, null);
    }

    public static /* synthetic */ RunestoneOdmResult copy$default(RunestoneOdmResult runestoneOdmResult, String str, long j10, int i6, String str2, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            str = runestoneOdmResult.dataName;
        }
        if ((i10 & 2) != 0) {
            j10 = runestoneOdmResult.analyzedTimestamp;
        }
        long j11 = j10;
        if ((i10 & 4) != 0) {
            i6 = runestoneOdmResult.dataVersion;
        }
        int i11 = i6;
        if ((i10 & 8) != 0) {
            str2 = runestoneOdmResult.data;
        }
        return runestoneOdmResult.copy(str, j11, i11, str2);
    }

    public final String component1() {
        return this.dataName;
    }

    public final long component2() {
        return this.analyzedTimestamp;
    }

    public final int component3() {
        return this.dataVersion;
    }

    public final String component4() {
        return this.data;
    }

    public final RunestoneOdmResult copy(String str, long j10, int i6, String str2) {
        k.m(str, "dataName");
        k.m(str2, "data");
        return new RunestoneOdmResult(str, j10, i6, str2);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof RunestoneOdmResult)) {
            return false;
        }
        RunestoneOdmResult runestoneOdmResult = (RunestoneOdmResult) obj;
        return k.d(this.dataName, runestoneOdmResult.dataName) && this.analyzedTimestamp == runestoneOdmResult.analyzedTimestamp && this.dataVersion == runestoneOdmResult.dataVersion && k.d(this.data, runestoneOdmResult.data);
    }

    public final long getAnalyzedTimestamp() {
        return this.analyzedTimestamp;
    }

    public final String getData() {
        return this.data;
    }

    public final String getDataName() {
        return this.dataName;
    }

    public final int getDataVersion() {
        return this.dataVersion;
    }

    public int hashCode() {
        return this.data.hashCode() + e.e(this.dataVersion, android.support.v4.media.e.h(this.analyzedTimestamp, this.dataName.hashCode() * 31, 31), 31);
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("RunestoneOdmResult(dataName=");
        sb2.append(this.dataName);
        sb2.append(", analyzedTimestamp=");
        sb2.append(this.analyzedTimestamp);
        sb2.append(", dataVersion=");
        sb2.append(this.dataVersion);
        sb2.append(", data=");
        return e.k(sb2, this.data, ')');
    }

    public RunestoneOdmResult(String str, long j10, int i6, String str2) {
        k.m(str, "dataName");
        k.m(str2, "data");
        this.dataName = str;
        this.analyzedTimestamp = j10;
        this.dataVersion = i6;
        this.data = str2;
    }

    public /* synthetic */ RunestoneOdmResult(String str, long j10, int i6, String str2, int i10, f fVar) {
        this((i10 & 1) != 0 ? "UNKNOWN" : str, (i10 & 2) != 0 ? -1L : j10, (i10 & 4) != 0 ? -1 : i6, (i10 & 8) != 0 ? CursorExtendFunctionsKt.UNKNOWN_JSON_STRING : str2);
    }
}
