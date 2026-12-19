package com.honeyspace.ui.common;

import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.source.DeviceStatusSource;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class FastRecyclerViewModel$updateCoverSetting$2 extends k implements um.a {
    final /* synthetic */ CoverSyncHelper $coverSyncHelper;
    final /* synthetic */ DeviceStatusSource $deviceStatusSource;
    final /* synthetic */ FastRecyclerViewModel this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FastRecyclerViewModel$updateCoverSetting$2(DeviceStatusSource deviceStatusSource, FastRecyclerViewModel fastRecyclerViewModel, CoverSyncHelper coverSyncHelper) {
        super(0);
        this.$deviceStatusSource = deviceStatusSource;
        this.this$0 = fastRecyclerViewModel;
        this.$coverSyncHelper = coverSyncHelper;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final Boolean mo181invoke() {
        return Boolean.valueOf(this.$deviceStatusSource.isCoverState(this.this$0.isPreview().getValue().booleanValue()) || this.$coverSyncHelper.isCoverSyncedDisplay(this.this$0.isPreview().getValue().booleanValue()));
    }
}
