package com.honeyspace.sdk.source.entity;

import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes.dex */
public final class PairAppsItem$pairAppType$2 extends k implements a {
    final /* synthetic */ PairAppsItem this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public PairAppsItem$pairAppType$2(PairAppsItem pairAppsItem) {
        super(0);
        this.this$0 = pairAppsItem;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Integer mo181invoke() {
        int orientation;
        if (this.this$0.childCount == 2) {
            orientation = this.this$0.getOrientation() == 2 ? 0 : 1;
        } else {
            orientation = this.this$0.getOrientation();
        }
        return Integer.valueOf(orientation);
    }
}
