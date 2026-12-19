package com.honeyspace.ui.common;

import android.content.Context;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.HoneySpaceUtility;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class FastRecyclerView$coverSyncHelper$2 extends k implements um.a {
    final /* synthetic */ Context $context;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public FastRecyclerView$coverSyncHelper$2(Context context) {
        super(0);
        this.$context = context;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final CoverSyncHelper mo181invoke() {
        return HoneySpaceUtility.DefaultImpls.getCoverSyncHelper$default(((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.$context), SingletonEntryPoint.class)).getHoneySpaceUtility(), null, 1, null);
    }
}
