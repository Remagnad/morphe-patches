package com.samsung.android.rubin.sdk.module.inferenceengine.calendar.model;

import com.samsung.android.rubin.sdk.common.ContractMapperInterface;
import gi.k;
import java.util.Locale;

/* JADX INFO: loaded from: classes2.dex */
public final class CalendarCategoryMapper implements ContractMapperInterface<String, CalendarCategory> {
    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public boolean isEnableToBundle() {
        return ContractMapperInterface.DefaultImpls.isEnableToBundle(this);
    }

    @Override // com.samsung.android.rubin.sdk.common.ContractMapperInterface
    public CalendarCategory map(String str) {
        k.m(str, "from");
        String upperCase = str.toUpperCase(Locale.ROOT);
        k.l(upperCase, "this as java.lang.String).toUpperCase(Locale.ROOT)");
        CalendarCategory calendarCategory = CalendarCategory.NONE;
        try {
            return CalendarCategory.valueOf(upperCase);
        } catch (IllegalArgumentException | NullPointerException unused) {
            return calendarCategory;
        }
    }
}
