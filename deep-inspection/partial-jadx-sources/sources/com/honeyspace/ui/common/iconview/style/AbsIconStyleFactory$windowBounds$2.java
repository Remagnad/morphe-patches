package com.honeyspace.ui.common.iconview.style;

import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ContextExtensionKt;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class AbsIconStyleFactory$windowBounds$2 extends k implements a {
    final /* synthetic */ AbsIconStyleFactory this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AbsIconStyleFactory$windowBounds$2(AbsIconStyleFactory absIconStyleFactory) {
        super(0);
        this.this$0 = absIconStyleFactory;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final WindowBounds mo181invoke() {
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.this$0.context), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(ContextExtensionKt.getHomeContext(this.this$0.context));
    }
}
