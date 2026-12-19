package com.samsung.android.rubin.sdk.common;

import gi.k;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class TpoContextMapper implements ContractMapperInterface<String, TpoContext> {
    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public boolean isEnableToBundle() {
        return ContractMapperInterface.DefaultImpls.isEnableToBundle(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public TpoContext map(String str) {
        Object next;
        k.m(str, "from");
        Iterator<T> it = TpoKt.getAllTpo().iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!k.d(((TpoContext) next).getContractTpoContext().toString(), str));
        TpoContext tpoContext = (TpoContext) next;
        return tpoContext == null ? Tpo.Unknown.UNKNOWN : tpoContext;
    }
}
