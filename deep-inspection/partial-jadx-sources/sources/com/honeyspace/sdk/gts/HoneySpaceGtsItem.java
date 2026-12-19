package com.honeyspace.sdk.gts;

import android.content.Context;
import com.samsung.android.gtscell.ResultCallback;
import com.samsung.android.gtscell.data.GtsConfiguration;
import com.samsung.android.gtscell.data.GtsItem;
import com.samsung.android.gtscell.data.GtsItemSupplier;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public interface HoneySpaceGtsItem {

    public static final class DefaultImpls {
        public static boolean isEnabled(HoneySpaceGtsItem honeySpaceGtsItem, Context context) {
            k.m(context, "context");
            return true;
        }
    }

    GtsItemSupplier getGtsItemSupplier(Context context);

    String getKey();

    boolean isEnabled(Context context);

    boolean onSetGtsItemFinished();

    void setGtsItem(Context context, GtsItem gtsItem, GtsConfiguration gtsConfiguration, ResultCallback resultCallback);
}
