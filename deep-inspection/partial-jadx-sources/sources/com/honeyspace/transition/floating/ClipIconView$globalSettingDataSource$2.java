package com.honeyspace.transition.floating;

import android.content.Context;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes.dex */
public final class ClipIconView$globalSettingDataSource$2 extends k implements um.a {
    final /* synthetic */ Context $context;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ClipIconView$globalSettingDataSource$2(Context context) {
        super(0);
        this.$context = context;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final GlobalSettingsDataSource mo181invoke() {
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.$context), SingletonEntryPoint.class)).getGlobalSettingsDataSource();
    }
}
