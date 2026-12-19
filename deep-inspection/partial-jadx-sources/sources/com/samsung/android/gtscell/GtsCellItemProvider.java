package com.samsung.android.gtscell;

import com.samsung.android.gtscell.data.GtsConfiguration;
import com.samsung.android.gtscell.data.GtsItem;
import com.samsung.android.gtscell.data.GtsItemSupplierGroup;
import gi.k;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public interface GtsCellItemProvider {

    public static final class DefaultImpls {
        public static String getPrivateCategory(GtsCellItemProvider gtsCellItemProvider, String str) {
            k.n(str, "category");
            return null;
        }
    }

    List<GtsItemSupplierGroup> getGtsItemGroups(String str);

    String getPrivateCategory(String str);

    void setGtsItem(String str, GtsItem gtsItem, GtsConfiguration gtsConfiguration, ResultCallback resultCallback);
}
