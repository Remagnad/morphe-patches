package com.honeyspace.ui.common.quickoption;

import android.content.Context;
import android.view.Display;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.ui.common.widget.ResizableFrameHolder;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class RemoveFromHome$resizableFrameHolder$2 extends k implements um.a {
    final /* synthetic */ Context $context;
    final /* synthetic */ RemoveFromHome this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public RemoveFromHome$resizableFrameHolder$2(RemoveFromHome removeFromHome, Context context) {
        super(0);
        this.this$0 = removeFromHome;
        this.$context = context;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final ResizableFrameHolder mo181invoke() {
        HoneyGeneratedComponentManager honeyGeneratedComponentManager = this.this$0.generatedComponentManager;
        Display display = this.$context.getDisplay();
        return ((RemoveFromHomeEntryPoint) EntryPoints.get(honeyGeneratedComponentManager.generatedComponent(display != null ? display.getDisplayId() : 0), RemoveFromHomeEntryPoint.class)).getResizableFrameHolder();
    }
}
