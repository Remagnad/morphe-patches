package com.honeyspace.ui.common.widget;

import com.honeyspace.common.constants.ParserConstants;
import dn.n;
import java.util.Locale;
import kotlin.jvm.internal.k;

/* JADX INFO: loaded from: classes2.dex */
public final class WidgetProviderUtils$removeNonFilteredWidget$2$2 extends k implements um.c {
    final /* synthetic */ String $query;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public WidgetProviderUtils$removeNonFilteredWidget$2$2(String str) {
        super(1);
        this.$query = str;
    }

    @Override // um.c
    public final Boolean invoke(ShortcutData shortcutData) {
        gi.k.m(shortcutData, ParserConstants.TAG_SHORTCUT);
        String string = shortcutData.getLabel().toString();
        Locale locale = Locale.ROOT;
        String lowerCase = string.toLowerCase(locale);
        gi.k.l(lowerCase, "this as java.lang.String).toLowerCase(Locale.ROOT)");
        String lowerCase2 = this.$query.toLowerCase(locale);
        gi.k.l(lowerCase2, "this as java.lang.String).toLowerCase(Locale.ROOT)");
        return Boolean.valueOf(!n.h0(lowerCase, lowerCase2, false));
    }
}
