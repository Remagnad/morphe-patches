package com.samsung.android.gtscell.utils;

import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.content.pm.ResolveInfo;
import android.net.Uri;
import com.honeyspace.common.omc.OpenMarketCustomizationOperator;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.android.gtscell.GtsCellProvider;
import com.samsung.android.gtscell.log.GLogger;
import gi.k;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class GtsCellUtils {
    private static final String CATEGORY_GTS_CREATE = "com.samsung.android.gts.category.CREATE";
    public static final GtsCellUtils INSTANCE = new GtsCellUtils();

    private GtsCellUtils() {
    }

    private final Intent getIntent(Context context) {
        Intent intent = new Intent("android.intent.action.VIEW");
        intent.addCategory(CATEGORY_GTS_CREATE);
        intent.setData(Uri.fromParts(OpenMarketCustomizationOperator.OMC_COLS_PACKAGE, context.getPackageName(), null));
        return intent;
    }

    public static final boolean isGtsAvailable(Context context) {
        k.n(context, "context");
        List<ResolveInfo> listQueryIntentActivities = context.getPackageManager().queryIntentActivities(INSTANCE.getIntent(context), 0);
        k.i(listQueryIntentActivities, "context.packageManager.q…es(getIntent(context), 0)");
        return !listQueryIntentActivities.isEmpty();
    }

    public static final void launchGtsFromApp(Context context) {
        k.n(context, "context");
        try {
            Intent intent = INSTANCE.getIntent(context);
            intent.addFlags(AppTransitionParams.TransitionParams.FLAG_DY);
            context.startActivity(intent);
        } catch (ActivityNotFoundException e3) {
            GLogger.Companion.getGlobal().warning("launchGtsFromApp", e3.getMessage());
        }
    }

    public static final void launchGtsFromApp(Context context, String str) {
        k.n(context, "context");
        k.n(str, "category");
        try {
            Intent intent = INSTANCE.getIntent(context);
            intent.addFlags(AppTransitionParams.TransitionParams.FLAG_DY);
            intent.putExtra(GtsCellProvider.EXTRA_TARGET_CATEGORY, str);
            context.startActivity(intent);
        } catch (ActivityNotFoundException e3) {
            GLogger.Companion.getGlobal().warning("launchGtsFromApp", e3.getMessage());
        }
    }
}
