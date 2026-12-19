package com.honeyspace.sdk.source.entity;

import android.content.ComponentName;
import android.os.UserHandle;
import com.honeyspace.common.constants.ParserConstants;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public interface WidgetItem extends BaseItem, SpannableItem {

    public static final class DefaultImpls {
        public static boolean equals(WidgetItem widgetItem, String str, UserHandle userHandle) {
            k.m(str, ParserConstants.ATTR_PACKAGE_NAME);
            k.m(userHandle, "user");
            ComponentName componentNameUnflattenFromString = ComponentName.unflattenFromString(widgetItem.getComponent());
            return k.d(componentNameUnflattenFromString != null ? componentNameUnflattenFromString.getPackageName() : null, str) && k.d(widgetItem.getUser(), userHandle);
        }
    }

    boolean equals(String str, UserHandle userHandle);

    int getAppWidgetId();

    String getComponent();

    int getRestored();

    UserHandle getUser();
}
