package com.samsung.android.gtscell.data;

import gi.k;
import java.util.ArrayList;
import java.util.List;
import um.a;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class GtsItemSupplierGroupBuilderKt {
    /* JADX WARN: Multi-variable type inference failed */
    public static final void group(List<GtsItemSupplierGroup> list, a aVar) {
        k.n(list, "$this$group");
        k.n(aVar, "action");
        list.add(aVar.mo181invoke());
    }

    public static final void groupNotNull(List<GtsItemSupplierGroup> list, a aVar) {
        k.n(list, "$this$groupNotNull");
        k.n(aVar, "action");
        GtsItemSupplierGroup gtsItemSupplierGroup = (GtsItemSupplierGroup) aVar.mo181invoke();
        if (gtsItemSupplierGroup != null) {
            list.add(gtsItemSupplierGroup);
        }
    }

    public static final GtsItemSupplierGroup gtsItemSupplierGroup(String str, c cVar) {
        k.n(str, "groupName");
        k.n(cVar, "action");
        GtsItemSupplierGroupBuilder gtsItemSupplierGroupBuilder = new GtsItemSupplierGroupBuilder(str);
        cVar.invoke(gtsItemSupplierGroupBuilder);
        return gtsItemSupplierGroupBuilder.build();
    }

    public static final List<GtsItemSupplierGroup> gtsItemSupplierGroups(c cVar) {
        k.n(cVar, "action");
        ArrayList arrayList = new ArrayList();
        cVar.invoke(arrayList);
        return arrayList;
    }

    public static final void item(GtsItemSupplierGroupBuilder gtsItemSupplierGroupBuilder, a aVar) {
        k.n(gtsItemSupplierGroupBuilder, "$this$item");
        k.n(aVar, "action");
        gtsItemSupplierGroupBuilder.add(aVar.mo181invoke());
    }

    public static final boolean group(List<GtsItemSupplierGroup> list, String str, c cVar) {
        k.n(list, "$this$group");
        k.n(str, "groupName");
        k.n(cVar, "action");
        GtsItemSupplierGroupBuilder gtsItemSupplierGroupBuilder = new GtsItemSupplierGroupBuilder(str);
        cVar.invoke(gtsItemSupplierGroupBuilder);
        return list.add(gtsItemSupplierGroupBuilder.build());
    }
}
