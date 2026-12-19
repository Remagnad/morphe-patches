package com.honeyspace.ui.common.dump;

import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceInfo;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class SettingsDumpHelper$spaceInfo$2 extends k implements a {
    final /* synthetic */ SettingsDumpHelper this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public SettingsDumpHelper$spaceInfo$2(SettingsDumpHelper settingsDumpHelper) {
        super(0);
        this.this$0 = settingsDumpHelper;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final HoneySpaceInfo mo181invoke() {
        return ((HoneySpaceInfoEntryPoint) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(this.this$0.getGeneratedComponentManager(), 0, 1, null), HoneySpaceInfoEntryPoint.class)).getHoneySpaceInfo();
    }
}
