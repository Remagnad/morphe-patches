package com.honeyspace.ui.common.quickoption;

import android.content.Context;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.HoneySpaceUtility;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class QuickOptionBlurBackground$windowBounds$2 extends k implements um.a {
    final /* synthetic */ QuickOptionBlurBackground this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public QuickOptionBlurBackground$windowBounds$2(QuickOptionBlurBackground quickOptionBlurBackground) {
        super(0);
        this.this$0 = quickOptionBlurBackground;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final WindowBounds mo181invoke() {
        Context context = this.this$0.context;
        if (context == null) {
            gi.k.Z("context");
            throw null;
        }
        HoneySpaceUtility honeySpaceUtility = ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(context), SingletonEntryPoint.class)).getHoneySpaceUtility();
        Context context2 = this.this$0.context;
        if (context2 != null) {
            return honeySpaceUtility.getWindowBound(context2);
        }
        gi.k.Z("context");
        throw null;
    }
}
