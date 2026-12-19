package com.honeyspace.ui.common.quickoption;

import com.honeyspace.sdk.source.PreferenceDataSource;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class RemoveFromHome$preferenceDataSource$2 extends k implements um.a {
    final /* synthetic */ RemoveFromHome this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RemoveFromHome$preferenceDataSource$2(RemoveFromHome removeFromHome) {
        super(0);
        this.this$0 = removeFromHome;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final PreferenceDataSource mo181invoke() {
        return this.this$0.honeySpaceComponentEntryPoint.getPreferenceDataSource();
    }
}
