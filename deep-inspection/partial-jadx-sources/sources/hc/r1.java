package hc;

import android.content.Context;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.ui.taskbar.TaskbarController;
import com.honeyspace.common.utils.whitebg.WhiteBgColorUpdater;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.taskbar.HotseatAndTaskbarSALoggingHelper;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.common.util.VibratorUtil;
import dagger.internal.Factory;

/* JADX INFO: loaded from: classes2.dex */
public abstract class r1 implements Factory {
    public static q1 a(Context context, HoneySharedData honeySharedData, QuickOptionUtil quickOptionUtil, HoneySystemSource honeySystemSource, ShortcutDataSource shortcutDataSource, HoneyActionController honeyActionController, CombinedDexInfo combinedDexInfo, WhiteBgColorUpdater whiteBgColorUpdater, DeviceStatusSource deviceStatusSource, cc.f fVar, VibratorUtil vibratorUtil, HotseatAndTaskbarSALoggingHelper hotseatAndTaskbarSALoggingHelper, SALogging sALogging, TaskbarController taskbarController, TaskbarUtil taskbarUtil) {
        return new q1(context, honeySharedData, quickOptionUtil, honeySystemSource, shortcutDataSource, honeyActionController, combinedDexInfo, whiteBgColorUpdater, deviceStatusSource, fVar, vibratorUtil, hotseatAndTaskbarSALoggingHelper, sALogging, taskbarController, taskbarUtil);
    }
}
