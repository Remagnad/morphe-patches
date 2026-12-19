package com.samsung.android.rubin.sdk.common.condition;

import android.os.SemSystemProperties;
import gi.k;
import java.util.Locale;

/* JADX INFO: loaded from: classes2.dex */
public final class CscChinaRepository implements ChinaConditionRepository {
    @Override // com.samsung.android.rubin.sdk.common.condition.ChinaConditionRepository
    public boolean isChinaDevice() {
        String countryCode = SemSystemProperties.getCountryCode();
        k.l(countryCode, "getCountryCode()");
        Locale locale = Locale.getDefault();
        k.l(locale, "getDefault()");
        String upperCase = countryCode.toUpperCase(locale);
        k.l(upperCase, "this as java.lang.String).toUpperCase(locale)");
        return k.d(upperCase, "CHINA");
    }
}
