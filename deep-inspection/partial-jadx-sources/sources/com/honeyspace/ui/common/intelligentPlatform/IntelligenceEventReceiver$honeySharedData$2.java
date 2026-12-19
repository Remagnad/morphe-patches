package com.honeyspace.ui.common.intelligentPlatform;

import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.sdk.HoneySharedData;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class IntelligenceEventReceiver$honeySharedData$2 extends k implements a {
    final /* synthetic */ IntelligenceEventReceiver this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public IntelligenceEventReceiver$honeySharedData$2(IntelligenceEventReceiver intelligenceEventReceiver) {
        super(0);
        this.this$0 = intelligenceEventReceiver;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final HoneySharedData mo181invoke() {
        return ((HoneySpaceScopeEntryPoint) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(this.this$0.getGeneratedComponentManager(), 0, 1, null), HoneySpaceScopeEntryPoint.class)).getHoneySharedData();
    }
}
