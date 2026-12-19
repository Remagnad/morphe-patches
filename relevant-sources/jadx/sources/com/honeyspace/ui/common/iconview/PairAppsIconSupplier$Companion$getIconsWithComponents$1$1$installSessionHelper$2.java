package com.honeyspace.ui.common.iconview;

import android.content.Context;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.ui.common.InstallSessionHelper;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class PairAppsIconSupplier$Companion$getIconsWithComponents$1$1$installSessionHelper$2 extends k implements um.a {
    final /* synthetic */ Context $context;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public PairAppsIconSupplier$Companion$getIconsWithComponents$1$1$installSessionHelper$2(Context context) {
        super(0);
        this.$context = context;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final InstallSessionHelper mo181invoke() {
        return ((InstallSessionHelper.InstallSessionHelperEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.$context), InstallSessionHelper.InstallSessionHelperEntryPoint.class)).getInstallSessionHelper();
    }
}
