package com.honeyspace.ui.common.pageindicator;

import android.content.Context;
import android.view.Display;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneyGeneratedComponentManagerEntryPoint;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceComponentEntryPoint;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.whitebg.WhiteBgColorUpdater;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;
import um.a;

/* JADX INFO: loaded from: classes2.dex */
public final class PageIndicatorMarker$whiteBgColorUpdater$2 extends k implements a {
    final /* synthetic */ Context $context;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public PageIndicatorMarker$whiteBgColorUpdater$2(Context context) {
        super(0);
        this.$context = context;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final WhiteBgColorUpdater mo181invoke() {
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeySpaceComponent = ((HoneyGeneratedComponentManagerEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(this.$context), HoneyGeneratedComponentManagerEntryPoint.class)).getHoneySpaceComponent();
        Display display = this.$context.getDisplay();
        return ((HoneySpaceComponentEntryPoint) EntryPoints.get(honeySpaceComponent.generatedComponent(display != null ? display.getDisplayId() : 0), HoneySpaceComponentEntryPoint.class)).getWhiteBgColorUpdater();
    }
}
