package com.honeyspace.ui.common.dump;

import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.sdk.source.PreferenceDataSource;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class SettingsDumpHelper$preference$2 extends k implements a {
    final /* synthetic */ SettingsDumpHelper this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public SettingsDumpHelper$preference$2(SettingsDumpHelper settingsDumpHelper) {
        super(0);
        this.this$0 = settingsDumpHelper;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final PreferenceDataSource mo181invoke() {
        return ((SettingsDataSourceEntryPoint) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(this.this$0.getGeneratedComponentManager(), 0, 1, null), SettingsDataSourceEntryPoint.class)).getSettingsDataSource();
    }
}
