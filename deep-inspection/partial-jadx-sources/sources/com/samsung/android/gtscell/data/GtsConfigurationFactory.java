package com.samsung.android.gtscell.data;

import android.content.Context;
import android.os.Build;
import android.os.SemSystemProperties;
import com.honeyspace.common.constants.ParserConstants;
import com.samsung.android.gtscell.utils.Config;
import com.samsung.android.gtscell.utils.PackageManagerUtils;
import gi.k;
import mm.h;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
public final class GtsConfigurationFactory {
    public static final GtsConfigurationFactory INSTANCE = new GtsConfigurationFactory();
    private static final String RO_BUILD_CHARACTERISTICS = "ro.build.characteristics";
    private static final String RO_CSC_COUNTRY_CODE = "ro.csc.country_code";
    private static final String RO_CSC_SALES_CODE = "ro.csc.sales_code";
    private static final String RO_DEVICE_NAME = "ro.product.vendor.device";
    private static final String RO_PRODUCT_NAME = "ro.product.name";

    public static final class GtsAndroidConfiguration {
        public static final GtsAndroidConfiguration INSTANCE = new GtsAndroidConfiguration();

        private GtsAndroidConfiguration() {
        }

        public final GtsConfiguration make(Context context) {
            k.n(context, "context");
            String packageName = context.getPackageName();
            PackageManagerUtils packageManagerUtils = PackageManagerUtils.INSTANCE;
            k.i(packageName, ParserConstants.ATTR_PACKAGE_NAME);
            return new GtsConfiguration(packageName, packageManagerUtils.getVersionCode(context, packageName), packageManagerUtils.getVersionName(context, packageName), "", "", "", "", "", Build.VERSION.SDK_INT, -1, null, 1024, null);
        }
    }

    public static final class GtsSepConfiguration {
        public static final GtsSepConfiguration INSTANCE = new GtsSepConfiguration();

        private GtsSepConfiguration() {
        }

        public final GtsConfiguration make(Context context) {
            k.n(context, "context");
            String packageName = context.getPackageName();
            PackageManagerUtils packageManagerUtils = PackageManagerUtils.INSTANCE;
            k.i(packageName, ParserConstants.ATTR_PACKAGE_NAME);
            long versionCode = packageManagerUtils.getVersionCode(context, packageName);
            String versionName = packageManagerUtils.getVersionName(context, packageName);
            String str = SemSystemProperties.get(GtsConfigurationFactory.RO_PRODUCT_NAME);
            String str2 = str != null ? str : "";
            String str3 = SemSystemProperties.get(GtsConfigurationFactory.RO_DEVICE_NAME);
            String str4 = str3 != null ? str3 : "";
            String str5 = SemSystemProperties.get(GtsConfigurationFactory.RO_CSC_COUNTRY_CODE);
            String str6 = str5 != null ? str5 : "";
            String str7 = SemSystemProperties.get(GtsConfigurationFactory.RO_CSC_SALES_CODE);
            String str8 = str7 != null ? str7 : "";
            String str9 = SemSystemProperties.get(GtsConfigurationFactory.RO_BUILD_CHARACTERISTICS, "");
            k.i(str9, "SemSystemProperties.get(…UILD_CHARACTERISTICS, \"\")");
            return new GtsConfiguration(packageName, versionCode, versionName, str2, str4, str6, str8, str9, Build.VERSION.SDK_INT, Build.VERSION.SEM_PLATFORM_INT, null, 1024, null);
        }
    }

    private GtsConfigurationFactory() {
    }

    public final GtsConfiguration make(Context context) {
        Object objN;
        k.n(context, "context");
        try {
            objN = Config.INSTANCE.isSamsungDevice() ? GtsSepConfiguration.INSTANCE.make(context) : GtsAndroidConfiguration.INSTANCE.make(context);
        } catch (Throwable th2) {
            objN = a.n(th2);
        }
        if (h.a(objN) != null) {
            objN = GtsAndroidConfiguration.INSTANCE.make(context);
        }
        return (GtsConfiguration) objN;
    }
}
