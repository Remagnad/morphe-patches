package com.honeyspace.ui.common.quickoption;

import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class GlobalOption$commonDataSource$2 extends k implements um.a {
    final /* synthetic */ GlobalOption this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public GlobalOption$commonDataSource$2(GlobalOption globalOption) {
        super(0);
        this.this$0 = globalOption;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final CommonSettingsDataSource mo181invoke() {
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.this$0.getContext()), SingletonEntryPoint.class)).getCommonSettingsDataSource();
    }
}
