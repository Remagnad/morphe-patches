package com.honeyspace.ui.common.accessibility;

import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class HoneyAccessibilityDelegate$commonDataSource$2 extends k implements a {
    final /* synthetic */ HoneyAccessibilityDelegate this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public HoneyAccessibilityDelegate$commonDataSource$2(HoneyAccessibilityDelegate honeyAccessibilityDelegate) {
        super(0);
        this.this$0 = honeyAccessibilityDelegate;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final CommonSettingsDataSource mo181invoke() {
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.this$0.getContext()), SingletonEntryPoint.class)).getCommonSettingsDataSource();
    }
}
