package com.honeyspace.ui.common.model;

import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ContextExtensionKt;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class LayoutStyle$windowBounds$2 extends k implements um.a {
    final /* synthetic */ LayoutStyle this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public LayoutStyle$windowBounds$2(LayoutStyle layoutStyle) {
        super(0);
        this.this$0 = layoutStyle;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final WindowBounds mo181invoke() {
        return ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.this$0.getContext()), SingletonEntryPoint.class)).getHoneySpaceUtility().getWindowBound(ContextExtensionKt.getHomeContext(this.this$0.getContext()));
    }
}
