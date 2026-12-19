package com.samsung.android.gtscell.data;

import gi.k;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class GtsSupplierKt {
    public static final <T, R> GtsSupplier<T, R> gtsSupplier(final c cVar) {
        k.n(cVar, "action");
        return new GtsSupplier<T, R>() { // from class: com.samsung.android.gtscell.data.GtsSupplierKt.gtsSupplier.1
            @Override // com.samsung.android.gtscell.data.GtsSupplier
            public R get(T t10) {
                return (R) cVar.invoke(t10);
            }
        };
    }
}
