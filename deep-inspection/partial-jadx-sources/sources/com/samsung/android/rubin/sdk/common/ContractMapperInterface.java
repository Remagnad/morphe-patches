package com.samsung.android.rubin.sdk.common;

/* JADX INFO: loaded from: classes2.dex */
public interface ContractMapperInterface<From, To> {

    public static final class DefaultImpls {
        public static <From, To> boolean isEnableToBundle(ContractMapperInterface<From, To> contractMapperInterface) {
            return true;
        }
    }

    boolean isEnableToBundle();

    To map(From from);
}
