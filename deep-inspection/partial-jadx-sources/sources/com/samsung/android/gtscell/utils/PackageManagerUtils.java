package com.samsung.android.gtscell.utils;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class PackageManagerUtils {
    public static final PackageManagerUtils INSTANCE = new PackageManagerUtils();

    private PackageManagerUtils() {
    }

    public static /* synthetic */ PackageInfo getPackageInfo$default(PackageManagerUtils packageManagerUtils, Context context, CharSequence charSequence, int i6, int i10, Object obj) {
        if ((i10 & 4) != 0) {
            i6 = 0;
        }
        return packageManagerUtils.getPackageInfo(context, charSequence, i6);
    }

    public static /* synthetic */ boolean hasPackage$default(PackageManagerUtils packageManagerUtils, Context context, String str, int i6, int i10, Object obj) {
        if ((i10 & 4) != 0) {
            i6 = 0;
        }
        return packageManagerUtils.hasPackage(context, str, i6);
    }

    public final ApplicationInfo getApplicationInfo(Context context, CharSequence charSequence, int i6) {
        k.n(context, "context");
        k.n(charSequence, "pkgName");
        try {
            return context.getPackageManager().getApplicationInfo(charSequence.toString(), i6);
        } catch (PackageManager.NameNotFoundException unused) {
            return null;
        }
    }

    public final PackageInfo getPackageInfo(Context context, CharSequence charSequence, int i6) {
        k.n(context, "context");
        if (charSequence == null) {
            return null;
        }
        try {
            return context.getPackageManager().getPackageInfo(charSequence.toString(), i6);
        } catch (PackageManager.NameNotFoundException unused) {
            return null;
        }
    }

    public final long getVersionCode(Context context, CharSequence charSequence) {
        k.n(context, "context");
        k.n(charSequence, "pkgName");
        CharSequence charSequence2 = charSequence.length() > 0 ? charSequence : null;
        if (charSequence2 != null) {
            PackageInfo packageInfo$default = getPackageInfo$default(INSTANCE, context, charSequence2, 0, 4, null);
            Long lValueOf = packageInfo$default != null ? Long.valueOf(packageInfo$default.getLongVersionCode()) : null;
            if (lValueOf != null) {
                return lValueOf.longValue();
            }
        }
        return -1L;
    }

    public final String getVersionName(Context context, CharSequence charSequence) {
        String str;
        k.n(context, "context");
        k.n(charSequence, "pkgName");
        PackageInfo packageInfo$default = getPackageInfo$default(this, context, charSequence, 0, 4, null);
        return (packageInfo$default == null || (str = packageInfo$default.versionName) == null) ? "" : str;
    }

    public final boolean hasPackage(Context context, String str, int i6) {
        k.n(context, "context");
        return getPackageInfo(context, str, i6) != null;
    }
}
