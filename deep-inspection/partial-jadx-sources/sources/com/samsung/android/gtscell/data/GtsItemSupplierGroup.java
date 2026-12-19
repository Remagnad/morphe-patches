package com.samsung.android.gtscell.data;

import com.android.systemui.flags.FlagManager;
import gi.k;
import java.util.ArrayList;
import java.util.List;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class GtsItemSupplierGroup {
    private final String name;
    private final List<GtsItemSupplier> suppliers;

    public GtsItemSupplierGroup(String str, List<GtsItemSupplier> list) {
        k.n(str, FlagManager.EXTRA_NAME);
        k.n(list, "suppliers");
        this.name = str;
        this.suppliers = list;
    }

    public final List<GtsExpressionRaw> filterDetailExpressions(int i6, c cVar) {
        GtsExpressionRaw gtsExpressionRaw;
        k.n(cVar, "predicate");
        List<GtsItemSupplier> suppliers = getSuppliers();
        ArrayList arrayList = new ArrayList();
        for (GtsItemSupplier gtsItemSupplier : suppliers) {
            GtsExpressionRaw gtsExpressionRaw2 = null;
            if (gtsItemSupplier.getOverrideExpression() != null && ((Boolean) cVar.invoke(gtsItemSupplier)).booleanValue() && (gtsExpressionRaw = gtsItemSupplier.getOverrideExpression().get(new GtsExpressionBuilder(gtsItemSupplier.getItemKey()).setActionType(i6))) != null) {
                verify(gtsItemSupplier, gtsExpressionRaw.getItemKey());
                gtsExpressionRaw2 = gtsExpressionRaw;
            }
            if (gtsExpressionRaw2 != null) {
                arrayList.add(gtsExpressionRaw2);
            }
        }
        return arrayList;
    }

    public final List<GtsExpressionRaw> filterExpressions(int i6, c cVar) {
        GtsExpressionRaw gtsExpressionRaw;
        k.n(cVar, "predicate");
        List<GtsItemSupplier> suppliers = getSuppliers();
        ArrayList arrayList = new ArrayList();
        for (GtsItemSupplier gtsItemSupplier : suppliers) {
            GtsExpressionRaw gtsExpressionRaw2 = null;
            if (((Boolean) cVar.invoke(gtsItemSupplier)).booleanValue() && (gtsExpressionRaw = gtsItemSupplier.getExpression().get(new GtsExpressionBuilder(gtsItemSupplier.getItemKey()).setActionType(i6))) != null) {
                verify(gtsItemSupplier, gtsExpressionRaw.getItemKey());
                gtsExpressionRaw2 = gtsExpressionRaw;
            }
            if (gtsExpressionRaw2 != null) {
                arrayList.add(gtsExpressionRaw2);
            }
        }
        return arrayList;
    }

    public final List<GtsItem> filterItems(int i6, c cVar) {
        GtsItem gtsItem;
        k.n(cVar, "predicate");
        List<GtsItemSupplier> suppliers = getSuppliers();
        ArrayList arrayList = new ArrayList();
        for (GtsItemSupplier gtsItemSupplier : suppliers) {
            GtsItem gtsItem2 = null;
            if (((Boolean) cVar.invoke(gtsItemSupplier)).booleanValue() && (gtsItem = gtsItemSupplier.getItem().get(new GtsItemBuilder(gtsItemSupplier.getItemKey()).setActionType(i6))) != null) {
                verify(gtsItemSupplier, gtsItem.getKey());
                gtsItem2 = gtsItem;
            }
            if (gtsItem2 != null) {
                arrayList.add(gtsItem2);
            }
        }
        return arrayList;
    }

    public final String getName() {
        return this.name;
    }

    public final List<GtsItemSupplier> getSuppliers() {
        return this.suppliers;
    }

    public final void verify(GtsItemSupplier gtsItemSupplier, String str) {
        k.n(gtsItemSupplier, "$this$verify");
        k.n(str, "key");
        if (!k.d(str, gtsItemSupplier.getItemKey())) {
            throw new IllegalArgumentException("expected key(" + gtsItemSupplier.getItemKey() + ") but key(" + str + ')');
        }
    }
}
