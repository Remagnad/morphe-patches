package com.samsung.android.rubin.sdk.module.inferenceengine.trip.model;

import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import dn.n;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class TripCategoriesMapper implements ContractMapperInterface<String, List<? extends TripCategory>> {
    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public boolean isEnableToBundle() {
        return ContractMapperInterface.DefaultImpls.isEnableToBundle(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public List<TripCategory> map(String str) {
        k.m(str, "from");
        List listD0 = n.D0(str, new String[]{","});
        ArrayList arrayList = new ArrayList(cn.n.u0(listD0, 10));
        Iterator it = listD0.iterator();
        while (it.hasNext()) {
            String string = n.K0((String) it.next()).toString();
            TripCategory tripCategoryValueOf = TripCategory.UNKNOWN;
            try {
                tripCategoryValueOf = TripCategory.valueOf(string);
            } catch (IllegalArgumentException | NullPointerException unused) {
            }
            arrayList.add(tripCategoryValueOf);
        }
        return arrayList;
    }
}
