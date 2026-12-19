package com.honeyspace.ui.common.widget;

import android.appwidget.AppWidgetProviderInfo;
import android.content.ComponentName;
import android.os.UserHandle;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class WidgetData extends BaseData {
    private final boolean hasPreviewLayout;
    private final AppWidgetProviderInfo providerInfo;

    /* JADX WARN: Illegal instructions before constructor call */
    public WidgetData(AppWidgetProviderInfo appWidgetProviderInfo) {
        k.m(appWidgetProviderInfo, "providerInfo");
        ComponentName componentName = appWidgetProviderInfo.provider;
        k.l(componentName, "providerInfo.provider");
        UserHandle profile = appWidgetProviderInfo.getProfile();
        k.l(profile, "providerInfo.profile");
        super(null, null, null, null, componentName, profile, 15, null);
        this.providerInfo = appWidgetProviderInfo;
        this.hasPreviewLayout = appWidgetProviderInfo.previewLayout != 0;
    }

    public final boolean getHasPreviewLayout() {
        return this.hasPreviewLayout;
    }

    public final AppWidgetProviderInfo getProviderInfo() {
        return this.providerInfo;
    }
}
