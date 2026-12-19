package com.samsung.android.gtscell.data;

import gi.k;
import nm.m;

/* JADX INFO: loaded from: classes2.dex */
public final class GtsItemSupplierGroupBuilder extends GtsListBuilder<GtsItemSupplier, GtsItemSupplierGroup> {
    private final String groupName;

    public GtsItemSupplierGroupBuilder(String str) {
        k.n(str, "groupName");
        this.groupName = str;
    }

    /* JADX WARN: Can't rename method to resolve collision */
    @Override // com.samsung.android.gtscell.data.GtsListBuilder
    public GtsItemSupplierGroup build() {
        return new GtsItemSupplierGroup(this.groupName, m.W0(this));
    }
}
