package com.honeyspace.ui.common.quickoption;

import android.content.Context;
import android.view.Display;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostHolder;
import dagger.hilt.EntryPoints;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class StackedWidgetSetting$honeyAppWidgetHostHolder$2 extends k implements um.a {
    final /* synthetic */ Context $context;
    final /* synthetic */ StackedWidgetSetting this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public StackedWidgetSetting$honeyAppWidgetHostHolder$2(StackedWidgetSetting stackedWidgetSetting, Context context) {
        super(0);
        this.this$0 = stackedWidgetSetting;
        this.$context = context;
    }

    @Override // um.a
    /* JADX INFO: renamed from: invoke */
    public final HoneyAppWidgetHostHolder mo181invoke() {
        HoneyGeneratedComponentManager honeyGeneratedComponentManager = this.this$0.generatedComponentManager;
        Display display = this.$context.getDisplay();
        return ((WidgetSettingEntryPoint) EntryPoints.get(honeyGeneratedComponentManager.generatedComponent(display != null ? display.getDisplayId() : 0), WidgetSettingEntryPoint.class)).getHoneyAppWidgetHostHolder();
    }
}
