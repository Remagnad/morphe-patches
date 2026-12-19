package com.samsung.android.rubin.sdk.common;

import ug.a;
import ug.b;
import ug.c;

/* JADX INFO: loaded from: classes2.dex */
public interface TpoContext {

    public static final class DefaultImpls {
        public static TpoCategory getCategory(TpoContext tpoContext) {
            TpoCategory.Companion companion = TpoCategory.Companion;
            a aVar = tpoContext.getContractTpoContext().f24086e;
            if (aVar == null) {
                aVar = a.UNKNOWN;
            }
            return companion.fromContractCategory(aVar);
        }

        public static TpoSubCategory getSubCategory(TpoContext tpoContext) {
            TpoSubCategory.Companion companion = TpoSubCategory.Companion;
            b bVar = tpoContext.getContractTpoContext().f24087h;
            if (bVar == null) {
                bVar = b.UNKNOWN;
            }
            return companion.fromContractCategory(bVar);
        }
    }

    TpoCategory getCategory();

    c getContractTpoContext();

    TpoSubCategory getSubCategory();
}
