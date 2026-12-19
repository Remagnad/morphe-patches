package com.honeyspace.ui.common.model;

import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class FolderStyle$globalSettingsDataSource$2 extends k implements um.a {
    final /* synthetic */ FolderStyle this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FolderStyle$globalSettingsDataSource$2(FolderStyle folderStyle) {
        super(0);
        this.this$0 = folderStyle;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final GlobalSettingsDataSource mo181invoke() {
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.this$0.context), SingletonEntryPoint.class)).getGlobalSettingsDataSource();
    }
}
