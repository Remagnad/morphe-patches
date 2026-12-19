package com.samsung.android.rubin.sdk.module.inferenceengine.apppreference.model;

import com.android.systemui.shared.system.PeopleProviderUtils;
import com.honeyspace.common.constants.ParserConstants;
import com.samsung.android.rubin.sdk.common.ContractKey;
import gi.k;
import i4.e;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class RankGap {

    @ContractKey(key = PeopleProviderUtils.EXTRAS_KEY_PACKAGE_NAME)
    private final String packageName;

    @ContractKey(key = "rank_gap")
    private final long rankGap;

    public RankGap() {
        this(null, 0L, 3, null);
    }

    public static /* synthetic */ RankGap copy$default(RankGap rankGap, String str, long j10, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            str = rankGap.packageName;
        }
        if ((i6 & 2) != 0) {
            j10 = rankGap.rankGap;
        }
        return rankGap.copy(str, j10);
    }

    public final String component1() {
        return this.packageName;
    }

    public final long component2() {
        return this.rankGap;
    }

    public final RankGap copy(String str, long j10) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        return new RankGap(str, j10);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof RankGap)) {
            return false;
        }
        RankGap rankGap = (RankGap) obj;
        return k.d(this.packageName, rankGap.packageName) && this.rankGap == rankGap.rankGap;
    }

    public final String getPackageName() {
        return this.packageName;
    }

    public final long getRankGap() {
        return this.rankGap;
    }

    public int hashCode() {
        return Long.hashCode(this.rankGap) + (this.packageName.hashCode() * 31);
    }

    public String toString() {
        StringBuilder sb2 = new StringBuilder("RankGap(packageName=");
        sb2.append(this.packageName);
        sb2.append(", rankGap=");
        return e.j(sb2, this.rankGap, ')');
    }

    public RankGap(String str, long j10) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        this.packageName = str;
        this.rankGap = j10;
    }

    public /* synthetic */ RankGap(String str, long j10, int i6, f fVar) {
        this((i6 & 1) != 0 ? "" : str, (i6 & 2) != 0 ? -1L : j10);
    }
}
