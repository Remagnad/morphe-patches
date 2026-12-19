package com.samsung.android.rubin.sdk.module.inferenceengine.tpocontext.model;

import com.samsung.android.rubin.sdk.common.ContractKey;
import com.samsung.android.rubin.sdk.common.ContractMapper;
import com.samsung.android.rubin.sdk.common.IntToBooleanMapper;
import com.samsung.android.rubin.sdk.common.Tpo;
import com.samsung.android.rubin.sdk.common.TpoContext;
import com.samsung.android.rubin.sdk.common.TpoContextMapper;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class TpoContextCondition {

    @ContractKey(key = "is_confident")
    @ContractMapper(IntToBooleanMapper.class)
    private final boolean isConfident;

    @ContractKey(key = "is_enough_sampling")
    @ContractMapper(IntToBooleanMapper.class)
    private final boolean isEnoughSampling;

    @ContractKey(key = "tpo_context")
    @ContractMapper(TpoContextMapper.class)
    private final TpoContext tpoContext;

    public TpoContextCondition() {
        this(null, false, false, 7, null);
    }

    public static /* synthetic */ TpoContextCondition copy$default(TpoContextCondition tpoContextCondition, TpoContext tpoContext, boolean z2, boolean z3, int i6, Object obj) {
        if ((i6 & 1) != 0) {
            tpoContext = tpoContextCondition.tpoContext;
        }
        if ((i6 & 2) != 0) {
            z2 = tpoContextCondition.isConfident;
        }
        if ((i6 & 4) != 0) {
            z3 = tpoContextCondition.isEnoughSampling;
        }
        return tpoContextCondition.copy(tpoContext, z2, z3);
    }

    public final TpoContext component1() {
        return this.tpoContext;
    }

    public final boolean component2() {
        return this.isConfident;
    }

    public final boolean component3() {
        return this.isEnoughSampling;
    }

    public final TpoContextCondition copy(TpoContext tpoContext, boolean z2, boolean z3) {
        k.m(tpoContext, "tpoContext");
        return new TpoContextCondition(tpoContext, z2, z3);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof TpoContextCondition)) {
            return false;
        }
        TpoContextCondition tpoContextCondition = (TpoContextCondition) obj;
        return k.d(this.tpoContext, tpoContextCondition.tpoContext) && this.isConfident == tpoContextCondition.isConfident && this.isEnoughSampling == tpoContextCondition.isEnoughSampling;
    }

    public final TpoContext getTpoContext() {
        return this.tpoContext;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v3, types: [int] */
    /* JADX WARN: Type inference failed for: r0v5, types: [int] */
    /* JADX WARN: Type inference failed for: r1v1, types: [int] */
    /* JADX WARN: Type inference failed for: r1v2 */
    /* JADX WARN: Type inference failed for: r1v3 */
    /* JADX WARN: Type inference failed for: r2v0 */
    /* JADX WARN: Type inference failed for: r2v1, types: [int] */
    /* JADX WARN: Type inference failed for: r2v2 */
    public int hashCode() {
        int iHashCode = this.tpoContext.hashCode() * 31;
        boolean z2 = this.isConfident;
        ?? r10 = z2;
        if (z2) {
            r10 = 1;
        }
        int i6 = (iHashCode + r10) * 31;
        boolean z3 = this.isEnoughSampling;
        return i6 + (z3 ? 1 : z3);
    }

    public final boolean isConfident() {
        return this.isConfident;
    }

    public final boolean isEnoughSampling() {
        return this.isEnoughSampling;
    }

    public String toString() {
        return "TpoContextCondition(tpoContext=" + this.tpoContext + ", isConfident=" + this.isConfident + ", isEnoughSampling=" + this.isEnoughSampling + ')';
    }

    public TpoContextCondition(TpoContext tpoContext, boolean z2, boolean z3) {
        k.m(tpoContext, "tpoContext");
        this.tpoContext = tpoContext;
        this.isConfident = z2;
        this.isEnoughSampling = z3;
    }

    public /* synthetic */ TpoContextCondition(TpoContext tpoContext, boolean z2, boolean z3, int i6, f fVar) {
        this((i6 & 1) != 0 ? Tpo.Unknown.UNKNOWN : tpoContext, (i6 & 2) != 0 ? false : z2, (i6 & 4) != 0 ? false : z3);
    }
}
