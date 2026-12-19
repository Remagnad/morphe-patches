package com.samsung.android.rubin.sdk.module.inferenceengine.apppreference.model;

import com.android.systemui.shared.system.PeopleProviderUtils;
import com.honeyspace.common.constants.ParserConstants;
import com.samsung.android.rubin.sdk.common.ContractKey;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class CountryApp {

    @ContractKey(key = "count")
    private final int count;

    @ContractKey(key = PeopleProviderUtils.EXTRAS_KEY_PACKAGE_NAME)
    private final String packageName;

    /* JADX WARN: Multi-variable type inference failed */
    public CountryApp() {
        this(null, 0, 3, 0 == true ? 1 : 0);
    }

    public static /* synthetic */ CountryApp copy$default(CountryApp countryApp, String str, int i6, int i10, Object obj) {
        if ((i10 & 1) != 0) {
            str = countryApp.packageName;
        }
        if ((i10 & 2) != 0) {
            i6 = countryApp.count;
        }
        return countryApp.copy(str, i6);
    }

    public final String component1() {
        return this.packageName;
    }

    public final int component2() {
        return this.count;
    }

    public final CountryApp copy(String str, int i6) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        return new CountryApp(str, i6);
    }

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof CountryApp)) {
            return false;
        }
        CountryApp countryApp = (CountryApp) obj;
        return k.d(this.packageName, countryApp.packageName) && this.count == countryApp.count;
    }

    public final int getCount() {
        return this.count;
    }

    public final String getPackageName() {
        return this.packageName;
    }

    public int hashCode() {
        return Integer.hashCode(this.count) + (this.packageName.hashCode() * 31);
    }

    public String toString() {
        return "CountryApp(packageName=" + this.packageName + ", count=" + this.count + ')';
    }

    public CountryApp(String str, int i6) {
        k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
        this.packageName = str;
        this.count = i6;
    }

    public /* synthetic */ CountryApp(String str, int i6, int i10, f fVar) {
        this((i10 & 1) != 0 ? "" : str, (i10 & 2) != 0 ? -1 : i6);
    }
}
