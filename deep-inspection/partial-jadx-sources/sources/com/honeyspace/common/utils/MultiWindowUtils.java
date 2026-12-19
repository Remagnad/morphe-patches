package com.honeyspace.common.utils;

import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.os.Bundle;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.reflection.MultiWindowManagerReflection;
import com.honeyspace.common.reflection.MultiWindowUtilsReflection;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.samsung.android.app.SemMultiWindowManager;
import gi.k;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class MultiWindowUtils implements LogTag {
    private static final int MULTIWINDOW_MODE_FREEFORM = 1;
    private static final int MULTIWINDOW_MODE_SPLIT_SCREEN = 2;
    private static final String MULTI_INSTANCE_META_DATA = "com.samsung.android.multiwindow.activity.alias.targetactivity";
    private static MultiWindowUtilsReflection multiWindowUtils;
    public static final MultiWindowUtils INSTANCE = new MultiWindowUtils();
    private static final String tag = "MultiWindowUtils";

    private MultiWindowUtils() {
    }

    private final MultiWindowUtilsReflection getMultiWindowUtils() {
        if (multiWindowUtils == null) {
            multiWindowUtils = new MultiWindowUtilsReflection();
        }
        return multiWindowUtils;
    }

    private final ResolveInfo getResolveInfo(Context context, String str, int i6) {
        Intent intent = new Intent("android.intent.action.MAIN");
        intent.setPackage(str);
        intent.addCategory("android.intent.category.LAUNCHER");
        ResolveInfo resolveInfo = getResolveInfo(context, intent, i6);
        if (resolveInfo != null) {
            return resolveInfo;
        }
        intent.removeCategory("android.intent.category.LAUNCHER");
        intent.addCategory("android.intent.category.INFO");
        ResolveInfo resolveInfo2 = getResolveInfo(context, intent, i6);
        if (resolveInfo2 != null) {
            return resolveInfo2;
        }
        intent.removeCategory("android.intent.category.INFO");
        return getResolveInfo(context, intent, i6);
    }

    @Override // com.honeyspace.common.log.LogTag
    public String getTag() {
        return tag;
    }

    public final boolean isMultiInstanceComponent(Context context, ComponentName componentName) {
        k.m(context, "context");
        if (componentName == null) {
            return false;
        }
        try {
            ActivityInfo activityInfo = context.getPackageManager().getActivityInfo(componentName, 128);
            k.l(activityInfo, "pm.getActivityInfo(name,…ageManager.GET_META_DATA)");
            Bundle bundle = activityInfo.metaData;
            if (bundle == null) {
                return false;
            }
            if (bundle.getString(MULTI_INSTANCE_META_DATA) != null) {
                return true;
            }
        } catch (PackageManager.NameNotFoundException e3) {
            LogTagBuildersKt.errorInfo(this, "isMultiInstanceComponent() " + e3.getMessage());
        }
        MultiWindowUtilsReflection multiWindowUtils2 = getMultiWindowUtils();
        if (!(multiWindowUtils2 != null && multiWindowUtils2.isSingleInstancePerTask(context, componentName.getPackageName()))) {
            return false;
        }
        LogTagBuildersKt.info(this, "isMultiInstanceComponent() isSingleInstancePerTask = true");
        return true;
    }

    public final boolean isSplitShowing() {
        return (new SemMultiWindowManager().getMode() & 2) != 0;
    }

    public final boolean isSupportMultiSplit() {
        if (Rune.Companion.getSUPPORT_THREE_SPLIT_MODE()) {
            return new MultiWindowManagerReflection().supportMultiSplitAppMinimumSize();
        }
        return false;
    }

    public final boolean isSupportMultiWindow(Context context, ComponentKey componentKey) {
        k.m(context, "context");
        k.m(componentKey, "componentKey");
        return isSupportMultiWindow(context, componentKey.getPackageName(), componentKey.getUserId());
    }

    public final boolean isSupportMultiWindow(Context context, String str, int i6) {
        k.m(context, "context");
        k.m(str, "pkg");
        return isSupportMultiWindow(getResolveInfo(context, str, i6));
    }

    public final boolean isSupportMultiWindow(ResolveInfo resolveInfo) {
        if (resolveInfo == null) {
            return false;
        }
        int supportedModes = new SemMultiWindowManager().getSupportedModes(resolveInfo);
        return ((supportedModes & 2) == 0 || (supportedModes & 1) == 0) ? false : true;
    }

    private final ResolveInfo getResolveInfo(Context context, Intent intent, int i6) {
        SemWrapper semWrapper = SemWrapper.INSTANCE;
        PackageManager packageManager = context.getPackageManager();
        k.l(packageManager, "context.packageManager");
        List<ResolveInfo> listSemQueryIntentActivitiesAsUser = semWrapper.semQueryIntentActivitiesAsUser(packageManager, intent, 786560, i6);
        if (!listSemQueryIntentActivitiesAsUser.isEmpty()) {
            return listSemQueryIntentActivitiesAsUser.get(0);
        }
        return null;
    }
}
