package com.samsung.android.rubin.sdk.common;

import gi.k;
import kotlin.jvm.internal.f;
import ug.a;

/* JADX INFO: loaded from: classes2.dex */
public enum TpoCategory {
    UNKNOWN(a.UNKNOWN),
    TIME(a.TIME),
    PLACE(a.PLACE),
    OCCASION(a.OCCASION);

    public static final Companion Companion = new Companion(null);
    private final a contractCategory;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        /* JADX WARN: Code duplicated, block: B:13:0x0022  */
        /* JADX WARN: Code duplicated, block: B:17:? A[RETURN, SYNTHETIC] */
        public final TpoCategory fromContractCategory(a aVar) {
            k.m(aVar, "contractCategory");
            for (TpoCategory tpoCategory : TpoCategory.values()) {
                if (tpoCategory.contractCategory == aVar) {
                    if (tpoCategory == null) {
                        return TpoCategory.UNKNOWN;
                    }
                    return tpoCategory;
                }
            }
            tpoCategory = null;
            if (tpoCategory == null) {
                return TpoCategory.UNKNOWN;
            }
            return tpoCategory;
        }
    }

    TpoCategory(a aVar) {
        this.contractCategory = aVar;
    }
}
