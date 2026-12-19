package com.honeyspace.ui.common.iconview;

import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class PairAppsIconSupplier$openThemeDataSource$2 extends k implements um.a {
    final /* synthetic */ PairAppsIconSupplier this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public PairAppsIconSupplier$openThemeDataSource$2(PairAppsIconSupplier pairAppsIconSupplier) {
        super(0);
        this.this$0 = pairAppsIconSupplier;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final OpenThemeDataSource mo181invoke() {
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.this$0.context), SingletonEntryPoint.class)).getOpenThemeDataSource();
    }
}
