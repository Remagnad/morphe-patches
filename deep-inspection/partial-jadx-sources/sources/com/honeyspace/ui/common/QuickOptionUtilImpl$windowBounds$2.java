package com.honeyspace.ui.common;

import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ContextExtensionKt;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class QuickOptionUtilImpl$windowBounds$2 extends k implements um.a {
    final /* synthetic */ QuickOptionUtilImpl this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public QuickOptionUtilImpl$windowBounds$2(QuickOptionUtilImpl quickOptionUtilImpl) {
        super(0);
        this.this$0 = quickOptionUtilImpl;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final WindowBounds mo181invoke() {
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.this$0.context), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(this.this$0.context);
    }
}
