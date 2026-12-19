package hc;

import android.content.Context;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.BadgeDataSource;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.taskbar.DockedTaskbarAnimationHelper;
import com.honeyspace.ui.common.util.VibratorUtil;
import dagger.internal.Factory;

/* JADX INFO: loaded from: classes2.dex */
public abstract class l3 implements Factory {
    public static k3 a(Context context, QuickOptionUtil quickOptionUtil, HoneySharedData honeySharedData, BadgeDataSource badgeDataSource, VibratorUtil vibratorUtil, HoneySystemSource honeySystemSource, DockedTaskbarAnimationHelper dockedTaskbarAnimationHelper, CombinedDexInfo combinedDexInfo, CommonSettingsDataSource commonSettingsDataSource, HoneySpacePackageSource honeySpacePackageSource) {
        return new k3(context, quickOptionUtil, honeySharedData, badgeDataSource, vibratorUtil, honeySystemSource, dockedTaskbarAnimationHelper, combinedDexInfo, commonSettingsDataSource, honeySpacePackageSource);
    }
}
