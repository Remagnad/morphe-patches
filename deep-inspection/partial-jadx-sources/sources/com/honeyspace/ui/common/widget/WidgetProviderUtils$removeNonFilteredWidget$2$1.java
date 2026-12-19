package com.honeyspace.ui.common.widget;

import dn.n;
import java.util.Locale;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class WidgetProviderUtils$removeNonFilteredWidget$2$1 extends k implements um.c {
    final /* synthetic */ String $query;
    final /* synthetic */ WidgetProviderUtils this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public WidgetProviderUtils$removeNonFilteredWidget$2$1(WidgetProviderUtils widgetProviderUtils, String str) {
        super(1);
        this.this$0 = widgetProviderUtils;
        this.$query = str;
    }

    @Override // um.c
    public final Boolean invoke(WidgetData widgetData) {
        gi.k.m(widgetData, WidgetConstant.BOOT_CACHE_WIDGET_FOLDER_NAME);
        if (widgetData.getLabel().length() == 0) {
            String strLoadLabel = widgetData.getProviderInfo().loadLabel(this.this$0.context.getPackageManager());
            gi.k.l(strLoadLabel, "widget.providerInfo.load…l(context.packageManager)");
            widgetData.setLabel(strLoadLabel);
        }
        String string = widgetData.getLabel().toString();
        Locale locale = Locale.ROOT;
        String lowerCase = string.toLowerCase(locale);
        gi.k.l(lowerCase, "this as java.lang.String).toLowerCase(Locale.ROOT)");
        String lowerCase2 = this.$query.toLowerCase(locale);
        gi.k.l(lowerCase2, "this as java.lang.String).toLowerCase(Locale.ROOT)");
        return Boolean.valueOf(!n.h0(lowerCase, lowerCase2, false));
    }
}
