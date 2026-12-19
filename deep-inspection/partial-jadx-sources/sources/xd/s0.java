package xd;

import android.content.Context;
import com.honeyspace.common.ui.taskbar.TaskbarController;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.ui.common.taskbar.DockedTaskbarAnimationHelper;
import com.honeyspace.ui.common.taskbar.TaskbarInsetController;
import com.honeyspace.ui.common.taskbar.TaskbarVisibilityController;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.common.util.VibratorUtil;
import dagger.internal.Factory;

/* JADX INFO: loaded from: classes2.dex */
public abstract class s0 implements Factory {
    public static r0 a(Context context, Context context2, HoneySharedData honeySharedData, VibratorUtil vibratorUtil, m mVar, QuickOptionUtil quickOptionUtil, td.b bVar, TaskbarController taskbarController, x0 x0Var, f1 f1Var, HoneyDataSource honeyDataSource, GlobalSettingsDataSource globalSettingsDataSource, CoverSyncHelper coverSyncHelper, OpenThemeDataSource openThemeDataSource, TaskbarInsetController taskbarInsetController, HoneySystemSource honeySystemSource, TaskbarVisibilityController taskbarVisibilityController, DockedTaskbarAnimationHelper dockedTaskbarAnimationHelper, BroadcastDispatcher broadcastDispatcher, n8.e eVar, TaskbarUtil taskbarUtil, td.a aVar) {
        return new r0(context, context2, honeySharedData, vibratorUtil, mVar, quickOptionUtil, bVar, taskbarController, x0Var, f1Var, honeyDataSource, globalSettingsDataSource, coverSyncHelper, openThemeDataSource, taskbarInsetController, honeySystemSource, taskbarVisibilityController, dockedTaskbarAnimationHelper, broadcastDispatcher, eVar, taskbarUtil, aVar);
    }
}
