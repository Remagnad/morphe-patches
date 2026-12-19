package com.honeyspace.ui.common.dex;

import android.content.ComponentName;
import android.util.Log;
import com.honeyspace.sdk.source.ExternalMethodEvent;
import com.honeyspace.ui.common.minusonepage.MinusOnePageUtils;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import gi.k;
import java.util.Iterator;
import java.util.List;
import uh.a;

/* JADX INFO: loaded from: classes2.dex */
public final class ExclusiveTasksKt {
    private static final String TAG = "ExclusiveTasks";
    private static final List<String> exclusiveTasks = a.P(WidgetSearchProvider.LAUNCHER_PACKAGE, MinusOnePageUtils.BIXBYHOME_PACKAGE_NAME, "com.sec.android.app.desktoplauncher", "com.google.android.packageinstaller");

    public static final boolean checkExclusiveTask(ComponentName componentName) {
        Object next;
        k.m(componentName, ExternalMethodEvent.COMPONENT_NAME);
        Iterator<T> it = exclusiveTasks.iterator();
        do {
            if (!it.hasNext()) {
                next = null;
                break;
            }
            next = it.next();
        } while (!k.d((String) next, componentName.getPackageName()));
        String str = (String) next;
        if (str == null) {
            return false;
        }
        Log.i(TAG, "exclusive task for taskbar - ".concat(str));
        return true;
    }

    public static final boolean checkFlags(int i6, int i10) {
        return (i6 & i10) == i10;
    }
}
