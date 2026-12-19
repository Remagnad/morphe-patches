package com.honeyspace.core.repository;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.res.Resources;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.provider.Settings;
import android.text.TextUtils;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.sdk.source.entity.ThemeItem;
import dagger.hilt.android.qualifiers.ApplicationContext;
import javax.inject.Inject;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.SharedFlow;
import kotlinx.coroutines.flow.SharingStarted;

/* JADX INFO: loaded from: classes.dex */
public final class d1 implements OpenThemeDataSource, LogTag {

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final Uri f5881t = Settings.System.getUriFor("current_sec_active_themepackage");

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final Uri f5882u = Settings.System.getUriFor("current_sec_appicon_theme_package");

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final String f5883v = "/data/overlays/main_packages/";
    public static final String w = ".apk";

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public static final String[] f5884x = {"", "current_sec_home_theme_package", "current_sec_appicon_theme_package", "current_sec_eventhome_theme_package", "current_sec_active_themepackage"};

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Context f5885e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CoroutineScope f5886h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final String f5887i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final mm.j f5888j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final String[] f5889k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Integer f5890l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Integer f5891m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Integer f5892n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Integer f5893o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Integer f5894p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Drawable f5895q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public Drawable f5896r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final SharedFlow f5897s;

    @Inject
    public d1(@ApplicationContext Context context, CoroutineScope coroutineScope) {
        gi.k.m(context, "context");
        gi.k.m(coroutineScope, "scope");
        this.f5885e = context;
        this.f5886h = coroutineScope;
        this.f5887i = "OpenThemeDataSourceImpl";
        int i6 = 0;
        this.f5888j = gi.k.G(new y0(this, i6));
        String[] strArr = {"", "", "", "", ""};
        this.f5889k = strArr;
        this.f5897s = FlowKt.shareIn(FlowKt.callbackFlow(new c1(this, null)), coroutineScope, SharingStarted.Companion.getEagerly(), 0);
        for (int i10 = 1; i10 < 5; i10++) {
            try {
                String string = Settings.System.getString(this.f5885e.getContentResolver(), f5884x[i10]);
                string = string == null ? "" : string;
                strArr[i10] = string;
                if (i10 == 4 && !TextUtils.isEmpty(string)) {
                    strArr[i10] = strArr[i10] + ".common";
                }
            } catch (SecurityException unused) {
                LogTagBuildersKt.errorInfo(this, "SecurityException when loading theme package names");
            }
        }
        while (i6 < 5) {
            if (TextUtils.isEmpty(strArr[i6])) {
                String str = (String) this.f5888j.getValue();
                gi.k.l(str, "launcherPackageName");
                strArr[i6] = str;
            }
            LogTagBuildersKt.info(this, "load theme package name, index: " + i6 + " - " + strArr[i6]);
            i6++;
        }
        if (isDefaultTheme()) {
            return;
        }
        this.f5890l = Integer.valueOf(f(ThemeItem.HOME_TITLE_COLOR));
        this.f5891m = Integer.valueOf(f(ThemeItem.BADGE_BG_COLOR));
        this.f5892n = Integer.valueOf(f(ThemeItem.BADGE_TEXT_COLOR));
        Boolean boolLoadBoolean = loadBoolean(ThemeItem.ENABLE_TEXT_SHADOW);
        this.f5893o = gi.k.d(boolLoadBoolean, Boolean.TRUE) ? Integer.valueOf(f(ThemeItem.TEXT_SHADOW_COLOR)) : 33554431;
        this.f5894p = Integer.valueOf(f(ThemeItem.EXTERNAL_APPS_INPUT_PRIMARY_COLOR));
        this.f5895q = g(ThemeItem.TITLE_BACKGROUND);
        this.f5896r = g(ThemeItem.COUNTER_BUBBLE);
        LogTagBuildersKt.infoToFile$default(this, this.f5885e, this.f5886h, "Preload result - homeTitleColor: " + this.f5890l + ", badgeBackgroundColor: " + this.f5891m + ", badgeTextColor: " + this.f5892n + ", titleBackground: " + this.f5895q + ", isShadowEnabled: " + boolLoadBoolean + ", textShadowColor: " + this.f5893o, null, 8, null);
    }

    public final int b(Resources resources, String str, String str2, String str3) {
        try {
            return resources.getIdentifier(str, str2, str3);
        } catch (RuntimeException unused) {
            LogTagBuildersKt.errorInfo(this, "RuntimeException in getIdentifier, " + str);
            return 0;
        }
    }

    public final Resources c(String str) {
        boolean zIsEmpty = TextUtils.isEmpty(str);
        Context context = this.f5885e;
        if (zIsEmpty) {
            Resources resources = context.getResources();
            gi.k.l(resources, "context.resources");
            return resources;
        }
        try {
            String str2 = f5883v + str + w;
            PackageInfo packageArchiveInfo = context.getPackageManager().getPackageArchiveInfo(str2, 0);
            if (packageArchiveInfo != null) {
                packageArchiveInfo.applicationInfo.publicSourceDir = str2;
                Resources resourcesForApplication = context.getPackageManager().getResourcesForApplication(packageArchiveInfo.applicationInfo);
                gi.k.l(resourcesForApplication, "context.packageManager.g…(archive.applicationInfo)");
                return resourcesForApplication;
            }
        } catch (PackageManager.NameNotFoundException unused) {
            LogTagBuildersKt.errorInfo(this, "NameNotFoundException when finding resources");
        }
        Resources resources2 = context.getResources();
        gi.k.l(resources2, "context.resources");
        return resources2;
    }

    public final mm.f d(ThemeItem themeItem, String str) {
        String strE = e(themeItem.getPackageType());
        Resources resourcesC = c(strE);
        int iB = b(resourcesC, themeItem.getKey(), str, strE);
        if (iB != 0) {
            return new mm.f(resourcesC, Integer.valueOf(iB));
        }
        Context context = this.f5885e;
        Resources resources = context.getResources();
        gi.k.l(resources, "context.resources");
        return new mm.f(context.getResources(), Integer.valueOf(b(resources, themeItem.getKey(), str, this.f5889k[0])));
    }

    public final String e(int i6) {
        if (i6 >= 0) {
            String[] strArr = this.f5889k;
            if (i6 < strArr.length) {
                return strArr[i6];
            }
        }
        return "";
    }

    public final int f(ThemeItem themeItem) {
        mm.f fVarD = d(themeItem, ParserConstants.ATTR_COLOR);
        Resources resources = (Resources) fVarD.f17966e;
        int iIntValue = ((Number) fVarD.f17967h).intValue();
        if (iIntValue == 0) {
            return 33554431;
        }
        try {
            return resources.getColor(iIntValue, null);
        } catch (Resources.NotFoundException unused) {
            LogTagBuildersKt.errorInfo(this, "NotFoundException when loading color: " + themeItem.getKey());
            return 33554431;
        }
    }

    public final Drawable g(ThemeItem themeItem) {
        mm.f fVarD = d(themeItem, "drawable");
        Resources resources = (Resources) fVarD.f17966e;
        int iIntValue = ((Number) fVarD.f17967h).intValue();
        if (iIntValue == 0) {
            return null;
        }
        try {
            return resources.getDrawable(iIntValue, null);
        } catch (Resources.NotFoundException unused) {
            LogTagBuildersKt.errorInfo(this, "NotFoundException when loading drawable: " + themeItem.getKey());
            return null;
        }
    }

    @Override // com.honeyspace.sdk.source.OpenThemeDataSource
    public final String getIconPackage() {
        return com.honeyspace.ui.common.parser.a.k(e(1), "|", e(2));
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f5887i;
    }

    @Override // com.honeyspace.sdk.source.OpenThemeDataSource
    public final Flow getThemeUpdateEvent() {
        return this.f5897s;
    }

    @Override // com.honeyspace.sdk.source.OpenThemeDataSource
    public final boolean isDefaultIconTheme() {
        return gi.k.d((String) this.f5888j.getValue(), e(2));
    }

    @Override // com.honeyspace.sdk.source.OpenThemeDataSource
    public final boolean isDefaultTheme() {
        return gi.k.d((String) this.f5888j.getValue(), e(1));
    }

    @Override // com.honeyspace.sdk.source.OpenThemeDataSource
    public final boolean isFromThemeResources(ThemeItem themeItem, String str) {
        gi.k.m(themeItem, "themeItem");
        gi.k.m(str, "defType");
        String strE = e(themeItem.getPackageType());
        return b(c(strE), themeItem.getKey(), str, strE) != 0;
    }

    @Override // com.honeyspace.sdk.source.OpenThemeDataSource
    public final Boolean loadBoolean(ThemeItem themeItem) {
        gi.k.m(themeItem, "themeItem");
        mm.f fVarD = d(themeItem, "bool");
        Resources resources = (Resources) fVarD.f17966e;
        int iIntValue = ((Number) fVarD.f17967h).intValue();
        if (iIntValue == 0) {
            return null;
        }
        try {
            return Boolean.valueOf(resources.getBoolean(iIntValue));
        } catch (Resources.NotFoundException unused) {
            LogTagBuildersKt.errorInfo(this, "NotFoundException when loading integer: " + themeItem.getKey());
            return null;
        }
    }

    @Override // com.honeyspace.sdk.source.OpenThemeDataSource
    public final int loadColor(ThemeItem themeItem) {
        Integer num;
        gi.k.m(themeItem, "themeItem");
        int i6 = x0.f6176a[themeItem.ordinal()];
        if (i6 == 1) {
            num = this.f5890l;
        } else if (i6 == 2) {
            num = this.f5891m;
        } else if (i6 == 3) {
            num = this.f5892n;
        } else if (i6 != 4) {
            num = i6 != 5 ? null : this.f5894p;
        } else {
            num = this.f5893o;
        }
        return num != null ? num.intValue() : f(themeItem);
    }

    @Override // com.honeyspace.sdk.source.OpenThemeDataSource
    public final Drawable loadDrawable(ThemeItem themeItem) {
        gi.k.m(themeItem, "themeItem");
        int i6 = x0.f6176a[themeItem.ordinal()];
        if (i6 != 6) {
            return i6 != 7 ? g(themeItem) : this.f5896r;
        }
        return this.f5895q;
    }

    @Override // com.honeyspace.sdk.source.OpenThemeDataSource
    public final int loadInteger(ThemeItem themeItem) {
        gi.k.m(themeItem, "themeItem");
        mm.f fVarD = d(themeItem, "integer");
        Resources resources = (Resources) fVarD.f17966e;
        int iIntValue = ((Number) fVarD.f17967h).intValue();
        if (iIntValue == 0) {
            return -1;
        }
        try {
            return resources.getInteger(iIntValue);
        } catch (Resources.NotFoundException unused) {
            LogTagBuildersKt.errorInfo(this, "NotFoundException when loading integer: " + themeItem.getKey());
            return -1;
        }
    }
}
