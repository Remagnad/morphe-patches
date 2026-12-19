package com.samsung.android.rubin.sdk.common.condition;

import android.app.ActivityManager;
import android.content.Context;
import android.os.Build;
import com.honeyspace.transition.data.AppTransitionParams;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public final class RunestoneLiteConditionKt {
    private static final int MIN_RAM_SIZE_MB = 3072;
    private static final int VERSION_CODE_UPSIDE_CAKE = 34;

    public static final boolean isDeviceInitialVersionAboveUpsideCakeOS() {
        return Build.VERSION.SEM_FIRST_SDK_INT >= 34;
    }

    public static final boolean isTotalMemoryBelow3GB(Context context) {
        k.m(context, "ctx");
        Object systemService = context.getApplicationContext().getSystemService("activity");
        k.k(systemService, "null cannot be cast to non-null type android.app.ActivityManager");
        ActivityManager.MemoryInfo memoryInfo = new ActivityManager.MemoryInfo();
        ((ActivityManager) systemService).getMemoryInfo(memoryInfo);
        return memoryInfo.totalMem / ((long) AppTransitionParams.TransitionParams.FLAG_WIDTH) <= 3072;
    }
}
