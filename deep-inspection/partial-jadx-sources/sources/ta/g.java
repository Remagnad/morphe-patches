package ta;

import android.content.Context;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.postposition.ApplistPostPositionOperator;
import com.honeyspace.common.reflection.UserManagerReflection;
import com.honeyspace.common.ui.taskbar.TaskbarController;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.SupportedGridStyle;
import com.honeyspace.core.repository.k0;
import com.honeyspace.data.db.SpaceDB;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.SpaceDataExtractor;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.AppTimerDataSource;
import com.honeyspace.sdk.source.BadgeDataSource;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.ExternalMethodEventSource;
import com.honeyspace.sdk.source.GamePackageSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.RecentTaskDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.dump.GoogleApprovalDump;
import com.honeyspace.ui.common.model.AppItemCreator;
import com.honeyspace.ui.common.model.ChangeDialer;
import com.honeyspace.ui.common.model.ChangeMessage;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.honeyspace.ui.common.model.PackageEventOperator;
import com.honeyspace.ui.common.model.SpaceDataInjector;
import com.honeyspace.ui.common.model.StatusLoggingHelper;
import com.honeyspace.ui.common.model.StkOperator;
import com.honeyspace.ui.common.parser.DataParser;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostHolder;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistSharedViewModel;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.AppscreenViewModel;
import com.honeyspace.ui.honeypots.history.viewmodel.HistoryViewModel;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomeGridViewModel;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import com.samsung.app.honeyspace.edge.appsedge.ui.setting.viewmodel.AvailableListViewModel;
import dagger.internal.Factory;
import dagger.internal.Preconditions;
import dj.y;
import f3.b0;
import kotlinx.coroutines.CoroutineDispatcher;

/* JADX INFO: loaded from: classes2.dex */
public abstract class g implements Factory {
    public static k0 a() {
        return new k0();
    }

    public static ApplistSharedViewModel b() {
        return new ApplistSharedViewModel();
    }

    public static ApplistViewModel c(Context context, ia.a aVar, PackageEventOperator packageEventOperator, PreferenceDataSource preferenceDataSource, IconItemDataCreator iconItemDataCreator, HoneyDataSource honeyDataSource, HoneySharedData honeySharedData, HoneyScreenManager honeyScreenManager, ApplistPostPositionOperator applistPostPositionOperator, DeviceStatusSource deviceStatusSource, HoneySpacePackageSource honeySpacePackageSource, CoverSyncHelper coverSyncHelper, HoneySpaceInfo honeySpaceInfo, GlobalSettingsDataSource globalSettingsDataSource, StatusLoggingHelper statusLoggingHelper, GamePackageSource gamePackageSource, HoneySystemController honeySystemController, HoneySystemSource honeySystemSource) {
        return new ApplistViewModel(context, aVar, packageEventOperator, preferenceDataSource, iconItemDataCreator, honeyDataSource, honeySharedData, honeyScreenManager, applistPostPositionOperator, deviceStatusSource, honeySpacePackageSource, coverSyncHelper, honeySpaceInfo, globalSettingsDataSource, statusLoggingHelper, gamePackageSource, honeySystemController, honeySystemSource);
    }

    public static AppscreenViewModel d(Context context, HoneyScreenManager honeyScreenManager, HoneySharedData honeySharedData) {
        return new AppscreenViewModel(context, honeyScreenManager, honeySharedData);
    }

    public static HistoryViewModel e(Context context, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, HoneySharedData honeySharedData, mb.a aVar, GlobalSettingsDataSource globalSettingsDataSource, HoneyActionController honeyActionController, PackageEventOperator packageEventOperator, PreferenceDataSource preferenceDataSource, TaskbarController taskbarController, RecentTaskDataSource recentTaskDataSource) {
        return new HistoryViewModel(context, coroutineDispatcher, coroutineDispatcher2, honeySharedData, aVar, globalSettingsDataSource, honeyActionController, packageEventOperator, preferenceDataSource, taskbarController, recentTaskDataSource);
    }

    public static HomeGridViewModel f(Context context, HoneySharedData honeySharedData, PreferenceDataSource preferenceDataSource, HoneyScreenManager honeyScreenManager, SupportedGridStyle supportedGridStyle, SALogging sALogging) {
        return new HomeGridViewModel(context, honeySharedData, preferenceDataSource, honeyScreenManager, supportedGridStyle, sALogging);
    }

    public static HotseatViewModel g(Context context, HoneySystemSource honeySystemSource, ChangeMessage changeMessage, PackageEventOperator packageEventOperator, gc.a aVar, HoneyDataSource honeyDataSource, IconItemDataCreator iconItemDataCreator, HoneyActionController honeyActionController, HoneySpaceInfo honeySpaceInfo, gc.b bVar, ChangeDialer changeDialer, GlobalSettingsDataSource globalSettingsDataSource, CommonSettingsDataSource commonSettingsDataSource, BroadcastDispatcher broadcastDispatcher, PreferenceDataSource preferenceDataSource, HoneySharedData honeySharedData, HoneyScreenManager honeyScreenManager, cc.f fVar, CombinedDexInfo combinedDexInfo, ExternalMethodEventSource externalMethodEventSource, DeviceStatusSource deviceStatusSource, StkOperator stkOperator, AppItemCreator appItemCreator, SALogging sALogging, HoneySystemController honeySystemController, cc.c cVar, ShortcutDataSource shortcutDataSource, HoneySpacePackageSource honeySpacePackageSource, CoroutineDispatcher coroutineDispatcher, TaskbarController taskbarController, AppTimerDataSource appTimerDataSource) {
        return new HotseatViewModel(context, honeySystemSource, changeMessage, packageEventOperator, aVar, honeyDataSource, iconItemDataCreator, honeyActionController, honeySpaceInfo, bVar, changeDialer, globalSettingsDataSource, commonSettingsDataSource, broadcastDispatcher, preferenceDataSource, honeySharedData, honeyScreenManager, fVar, combinedDexInfo, externalMethodEventSource, deviceStatusSource, stkOperator, appItemCreator, sALogging, honeySystemController, cVar, shortcutDataSource, honeySpacePackageSource, coroutineDispatcher, taskbarController, appTimerDataSource);
    }

    public static RunningTaskViewModel h(Context context, gc.b bVar, gc.a aVar, HoneyActionController honeyActionController, HoneySharedData honeySharedData, BadgeDataSource badgeDataSource, cc.f fVar, GlobalSettingsDataSource globalSettingsDataSource, CombinedDexInfo combinedDexInfo, SALogging sALogging, cc.c cVar, QuickOptionUtil quickOptionUtil, PackageEventOperator packageEventOperator, UserManagerReflection userManagerReflection) {
        return new RunningTaskViewModel(context, bVar, aVar, honeyActionController, honeySharedData, badgeDataSource, fVar, globalSettingsDataSource, combinedDexInfo, sALogging, cVar, quickOptionUtil, packageEventOperator, userManagerReflection);
    }

    public static AppsEdgeViewModel i(Context context, y yVar, GlobalSettingsDataSource globalSettingsDataSource, wi.a aVar, gi.m mVar, gi.b bVar, gi.a aVar2, HoneySharedData honeySharedData, li.a aVar3, pi.k kVar, PackageEventOperator packageEventOperator, HoneySystemSource honeySystemSource, CoroutineDispatcher coroutineDispatcher, CoroutineDispatcher coroutineDispatcher2, BroadcastDispatcher broadcastDispatcher) {
        return new AppsEdgeViewModel(context, yVar, globalSettingsDataSource, aVar, mVar, bVar, aVar2, honeySharedData, aVar3, kVar, packageEventOperator, honeySystemSource, coroutineDispatcher, coroutineDispatcher2, broadcastDispatcher);
    }

    public static AvailableListViewModel j(Context context, lj.a aVar, HoneySharedData honeySharedData, GlobalSettingsDataSource globalSettingsDataSource, IconItemDataCreator iconItemDataCreator) {
        return new AvailableListViewModel(context, aVar, honeySharedData, globalSettingsDataSource, iconItemDataCreator);
    }

    public static dc.r k(Context context, IconItemDataCreator iconItemDataCreator, HoneyDataSource honeyDataSource, UserManagerReflection userManagerReflection) {
        return new dc.r(context, iconItemDataCreator, honeyDataSource, userManagerReflection);
    }

    public static vf.f l(DataParser dataParser, SpaceDataInjector spaceDataInjector, SpaceDataExtractor spaceDataExtractor, GoogleApprovalDump googleApprovalDump, HoneyAppWidgetHostHolder honeyAppWidgetHostHolder) {
        return new vf.f(dataParser, spaceDataInjector, spaceDataExtractor, googleApprovalDump, honeyAppWidgetHostHolder);
    }

    public static wf.f m(DataParser dataParser, SpaceDataInjector spaceDataInjector, SpaceDataExtractor spaceDataExtractor, GoogleApprovalDump googleApprovalDump, HoneyAppWidgetHostHolder honeyAppWidgetHostHolder) {
        return new wf.f(dataParser, spaceDataInjector, spaceDataExtractor, googleApprovalDump, honeyAppWidgetHostHolder);
    }

    public static xf.p n(DataParser dataParser, SpaceDataInjector spaceDataInjector, SpaceDataExtractor spaceDataExtractor, GoogleApprovalDump googleApprovalDump, HoneyAppWidgetHostHolder honeyAppWidgetHostHolder) {
        return new xf.p(dataParser, spaceDataInjector, spaceDataExtractor, googleApprovalDump, honeyAppWidgetHostHolder);
    }

    public static SpaceDB o(oc.a aVar, Context context, HoneySpaceInfo honeySpaceInfo) {
        aVar.getClass();
        gi.k.m(context, "context");
        gi.k.m(honeySpaceInfo, "spaceInfo");
        b0 b0VarR = k9.c.r(context, SpaceDB.class, honeySpaceInfo.getName() + ".db");
        b0VarR.b();
        return (SpaceDB) Preconditions.checkNotNullFromProvides((SpaceDB) b0VarR.a());
    }
}
