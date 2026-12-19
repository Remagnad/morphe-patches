package com.honeyspace.ui.common.widget;

import android.content.ComponentName;
import android.content.pm.LauncherActivityInfo;
import android.os.UserHandle;
import com.honeyspace.ui.common.data.SharedDataConstants;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class ShortcutData extends BaseData {
    private final LauncherActivityInfo activityInfo;

    public /* synthetic */ ShortcutData(LauncherActivityInfo launcherActivityInfo, CharSequence charSequence, CharSequence charSequence2, int i6, f fVar) {
        this(launcherActivityInfo, charSequence, (i6 & 4) != 0 ? BaseData.SHORTCUT_DEFAULT_SPAN : charSequence2);
    }

    public final LauncherActivityInfo getActivityInfo() {
        return this.activityInfo;
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public ShortcutData(LauncherActivityInfo launcherActivityInfo, CharSequence charSequence, CharSequence charSequence2) {
        k.m(launcherActivityInfo, "activityInfo");
        k.m(charSequence, SharedDataConstants.STACKED_WIDGET_LABEL_KEY);
        k.m(charSequence2, "span");
        ComponentName componentName = launcherActivityInfo.getComponentName();
        k.l(componentName, "activityInfo.componentName");
        UserHandle user = launcherActivityInfo.getUser();
        k.l(user, "activityInfo.user");
        super(charSequence, charSequence2, null, null, componentName, user, 12, null);
        this.activityInfo = launcherActivityInfo;
    }
}
