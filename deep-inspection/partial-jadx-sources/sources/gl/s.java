package gl;

import android.content.Context;
import com.google.api.client.http.HttpStatusCodes;
import com.honeyspace.common.boost.CustomFrequencyManager;
import com.honeyspace.common.boost.DvfsManager;
import com.honeyspace.common.boost.DvfsManager_Factory;
import com.honeyspace.common.boost.DvfsManager_MembersInjector;
import com.honeyspace.common.boost.TaskBooster;
import com.honeyspace.common.di.ApplicationScopeModule_ProvideApplicationScopeFactory;
import com.honeyspace.common.di.ApplicationScopeModule_ProvideApplicationSingleDispatcherFactory;
import com.honeyspace.common.di.ConcurrencyModule_ProvideHomeAppContextFactory;
import com.honeyspace.common.di.CoroutineModule;
import com.honeyspace.common.di.CoroutineModule_ProvideDefaultDispatcherFactory;
import com.honeyspace.common.di.CoroutineModule_ProvideIoDispatcherFactory;
import com.honeyspace.common.di.CoroutineModule_ProvideMainDispatcherFactory;
import com.honeyspace.common.di.CoroutineModule_ProvideMainImmediateDispatcherFactory;
import com.honeyspace.common.di.CoroutineModule_ProvideTransitionDispatcherFactory;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.log.SALogging_Factory;
import com.honeyspace.common.log.SALogging_MembersInjector;
import com.honeyspace.common.omc.OMCConfigOperator;
import com.honeyspace.common.performance.BinderChecker;
import com.honeyspace.common.performance.DeJankUtils;
import com.honeyspace.common.performance.FrameChecker;
import com.honeyspace.common.performance.FrameChecker_Factory;
import com.honeyspace.common.performance.FrameChecker_MembersInjector;
import com.honeyspace.common.performance.PerformanceManager;
import com.honeyspace.common.performance.PerformancePolicy;
import com.honeyspace.common.plugin.HPlugInAutoBackup;
import com.honeyspace.common.postposition.ApplistPostPositionOperator;
import com.honeyspace.common.postposition.ApplistPostPositionOperator_Factory;
import com.honeyspace.common.postposition.ApplistPostPositionOperator_MembersInjector;
import com.honeyspace.common.postposition.WorkspacePostPositionOperator;
import com.honeyspace.common.postposition.WorkspacePostPositionOperator_Factory;
import com.honeyspace.common.postposition.WorkspacePostPositionOperator_MembersInjector;
import com.honeyspace.common.reflection.UserManagerReflection;
import com.honeyspace.common.ui.window.WindowContextModule_ProvideDesktopDisplayContextFactory;
import com.honeyspace.common.ui.window.WindowContextModule_ProvideDesktopWindowContextFactory;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.ClassicDexModeHelper;
import com.honeyspace.common.utils.DisplayHelper;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.common.utils.NavStarSource;
import com.honeyspace.common.utils.NavigationSizeSource;
import com.honeyspace.common.utils.TaskChangerSource;
import com.honeyspace.core.repository.PredictionDataSourceImpl;
import com.honeyspace.core.repository.d1;
import com.honeyspace.core.repository.e1;
import com.honeyspace.core.repository.f2;
import com.honeyspace.core.repository.h1;
import com.honeyspace.core.repository.o2;
import com.honeyspace.core.repository.q1;
import com.honeyspace.core.repository.s0;
import com.honeyspace.core.repository.t0;
import com.honeyspace.core.repository.t2;
import com.honeyspace.core.repository.w0;
import com.honeyspace.data.db.IconDB;
import com.honeyspace.data.db.PostPositionDB;
import com.honeyspace.data.db.SpaceListDB;
import com.honeyspace.gesture.datasource.DisplaySource;
import com.honeyspace.gesture.datasource.ExtraDisplaySource;
import com.honeyspace.gesture.datasource.LauncherStateSource;
import com.honeyspace.gesture.datasource.NavigationSettingsSource;
import com.honeyspace.gesture.datasource.PipSource;
import com.honeyspace.gesture.datasource.RecentsStateSource;
import com.honeyspace.gesture.datasource.TaskStackSource;
import com.honeyspace.gesture.datasource.TopTaskSource;
import com.honeyspace.gesture.hint.GestureHintHelper;
import com.honeyspace.gesture.hint.GestureHintHelper_Factory;
import com.honeyspace.gesture.hint.GestureHintHelper_MembersInjector;
import com.honeyspace.gesture.inputconsumer.InputConsumerProxy;
import com.honeyspace.gesture.inputconsumer.InputConsumerProxy_Factory;
import com.honeyspace.gesture.inputconsumer.InputConsumerProxy_MembersInjector;
import com.honeyspace.gesture.keyinject.KeyInjectorImpl;
import com.honeyspace.gesture.motiondetector.GestureMotionDetector;
import com.honeyspace.gesture.overlaywindow.LeashOverlayWindowImpl;
import com.honeyspace.gesture.recentinteraction.RecentInteraction;
import com.honeyspace.gesture.recentinteraction.TaskViewInteraction;
import com.honeyspace.gesture.region.RegionManagerImpl;
import com.honeyspace.gesture.repository.display.DisplayRepository;
import com.honeyspace.gesture.repository.navigation.NavigationRepository;
import com.honeyspace.gesture.repository.settings.SettingsRepository;
import com.honeyspace.gesture.repository.systemui.SystemUiRepository;
import com.honeyspace.gesture.repository.task.TaskStackRepository;
import com.honeyspace.gesture.repository.task.TopTaskRepository;
import com.honeyspace.gesture.repository.taskbar.TaskbarRepository;
import com.honeyspace.gesture.repository.taskchanger.TaskChangerRepository;
import com.honeyspace.gesture.usecase.DisplayRotationUseCase;
import com.honeyspace.gesture.usecase.SystemGestureUseCase;
import com.honeyspace.gesture.usecase.TaskChangerUseCase;
import com.honeyspace.gesture.usecase.TopTaskUseCase;
import com.honeyspace.gesture.utils.LaunchTaskHelper;
import com.honeyspace.gesture.utils.RoleComponentObserver;
import com.honeyspace.recents.OverviewEventHandler;
import com.honeyspace.recents.data.DisplayInfo;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.IconStyleCreator;
import com.honeyspace.sdk.NavigationModeSource;
import com.honeyspace.sdk.database.PostPositionDataSource;
import com.honeyspace.sdk.source.BadgeDataSource;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.ExternalMethodEventSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.sdk.source.OverviewEventSource;
import com.honeyspace.sdk.source.RecentTaskDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.systemui.SystemUiProxy;
import com.honeyspace.sdk.transition.ShellTransitions;
import com.honeyspace.search.datamodel.repository.SuggestionDatabase;
import com.honeyspace.transition.anim.ContentsAnimator;
import com.honeyspace.transition.anim.WallpaperAnimator;
import com.honeyspace.transition.anim.WallpaperAnimator_Factory;
import com.honeyspace.transition.anim.WallpaperAnimator_MembersInjector;
import com.honeyspace.transition.datasource.RefreshRateSource;
import com.honeyspace.ui.common.InstallSessionHelper;
import com.honeyspace.ui.common.InstallSessionHelper_Factory;
import com.honeyspace.ui.common.InstallSessionHelper_MembersInjector;
import com.honeyspace.ui.common.gesture.GestureTouchEventTrackerImpl;
import com.honeyspace.ui.common.iconview.style.IconStyleCreatorImpl;
import com.honeyspace.ui.common.iconview.style.IconStyleCreatorImpl_Factory;
import com.honeyspace.ui.common.iconview.style.IconStyleCreatorImpl_MembersInjector;
import com.honeyspace.ui.common.minusonepage.MinusOnePageAppDataParser;
import com.honeyspace.ui.common.minusonepage.MinusOnePageUtils;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.honeyspace.ui.common.model.WorkProfileStringCache;
import com.honeyspace.ui.common.preference.CommonSettingsDataSourceImpl;
import com.honeyspace.ui.common.quickoption.NotificationManager;
import com.honeyspace.ui.common.quickoption.QuickOptionColorUtils;
import com.honeyspace.ui.common.taskChangerLayout.DisplayStyleRepository;
import com.honeyspace.ui.common.taskChangerLayout.GridStyle;
import com.honeyspace.ui.common.taskChangerLayout.LayoutStyle;
import com.honeyspace.ui.common.taskChangerLayout.ListStyle;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.taskChangerLayout.SlimStyle;
import com.honeyspace.ui.common.taskChangerLayout.StackStyle;
import com.honeyspace.ui.common.taskChangerLayout.VerticalStyle;
import com.honeyspace.ui.common.taskScene.data.repository.AppLockRepositoryImpl;
import com.honeyspace.ui.common.tss.TrueSingleSkuOperator;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import com.honeyspace.ui.honeypots.tasklist.data.db.TaskLockDB;
import com.samsung.app.honeyspace.edge.appsedge.data.db.AppsEdgeDatabase;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.ItemFactory;
import com.samsung.app.honeyspace.edge.fromrecent.database.MostUsedAppsDatabase;
import dagger.hilt.android.internal.modules.ApplicationContextModule_ProvideContextFactory;
import dagger.internal.Preconditions;
import f9.b2;
import f9.c2;
import f9.e2;
import f9.k2;
import f9.p1;
import f9.r1;
import f9.u0;
import f9.u1;
import f9.v0;
import h8.j2;
import h8.j3;
import h8.l2;
import h8.m2;
import h8.n1;
import h8.y2;
import java.util.Arrays;
import java.util.HashSet;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.ExecutorCoroutineDispatcher;

/* JADX INFO: loaded from: classes2.dex */
public final class s implements Provider {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final t f12451a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f12452b;

    public s(t tVar, int i6) {
        this.f12451a = tVar;
        this.f12452b = i6;
    }

    public final Object a() {
        t tVar = this.f12451a;
        int i6 = this.f12452b;
        switch (i6) {
            case 100:
                i8.o oVar = new i8.o(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) tVar.f12498l.get(), (GlobalSettingsDataSource) tVar.f12522r.get());
                oVar.deviceStatusSource = (DeviceStatusSource) tVar.w.get();
                oVar.backgroundUtils = (BackgroundUtils) tVar.f12454a0.get();
                return oVar;
            case 101:
                return new h8.g0();
            case 102:
                return new n1();
            case 103:
                return new x8.d();
            case 104:
                return new gi.c();
            case 105:
                return new gi.e();
            case 106:
                return new gi.d();
            case 107:
                return new gi.g();
            case 108:
                return new gi.f();
            case 109:
                return new m2();
            case 110:
                return new j2();
            case 111:
                return new l2();
            case 112:
                return new s8.q();
            case 113:
                return new s8.p((CoroutineScope) tVar.f12498l.get());
            case 114:
                return new ContentsAnimator();
            case 115:
                WallpaperAnimator wallpaperAnimatorNewInstance = WallpaperAnimator_Factory.newInstance((CoroutineScope) tVar.f12498l.get(), CoroutineModule_ProvideMainImmediateDispatcherFactory.provideMainImmediateDispatcher(tVar.f12461c));
                WallpaperAnimator_MembersInjector.injectRefreshRate(wallpaperAnimatorNewInstance, (RefreshRateSource) tVar.f12541w1.get());
                return wallpaperAnimatorNewInstance;
            case 116:
                return new RefreshRateSource(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) tVar.f12498l.get());
            case 117:
                return new s8.l();
            case 118:
                return ConcurrencyModule_ProvideHomeAppContextFactory.provideHomeAppContext(tVar.f12482h, ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
            case 119:
                return new TrueSingleSkuOperator((InstallSessionHelper) tVar.A0.get(), ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (HoneySystemSource) tVar.E.get(), CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(tVar.f12461c));
            case 120:
                WorkspacePostPositionOperator workspacePostPositionOperatorNewInstance = WorkspacePostPositionOperator_Factory.newInstance(new OMCConfigOperator());
                WorkspacePostPositionOperator_MembersInjector.injectContext(workspacePostPositionOperatorNewInstance, ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
                WorkspacePostPositionOperator_MembersInjector.injectIoDispatcher(workspacePostPositionOperatorNewInstance, CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(tVar.f12461c));
                WorkspacePostPositionOperator_MembersInjector.injectHoneySystemSource(workspacePostPositionOperatorNewInstance, (HoneySystemSource) tVar.E.get());
                return workspacePostPositionOperatorNewInstance;
            case 121:
                ApplistPostPositionOperator applistPostPositionOperatorNewInstance = ApplistPostPositionOperator_Factory.newInstance();
                ApplistPostPositionOperator_MembersInjector.injectContext(applistPostPositionOperatorNewInstance, ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
                ApplistPostPositionOperator_MembersInjector.injectIoDispatcher(applistPostPositionOperatorNewInstance, CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(tVar.f12461c));
                ApplistPostPositionOperator_MembersInjector.injectHoneySystemSource(applistPostPositionOperatorNewInstance, (HoneySystemSource) tVar.E.get());
                return applistPostPositionOperatorNewInstance;
            case 122:
                oc.a aVar = tVar.f12486i;
                Context contextProvideContext = ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a);
                aVar.getClass();
                gi.k.m(contextProvideContext, "context");
                f3.b0 b0VarR = k9.c.r(contextProvideContext, SpaceListDB.class, "spaceList.db");
                b0VarR.f10155d.add(new w8.d0(aVar, contextProvideContext));
                b0VarR.b();
                return (SpaceListDB) Preconditions.checkNotNullFromProvides((SpaceListDB) b0VarR.a());
            case 123:
                return new NotificationManager();
            case 124:
                return new com.honeyspace.core.repository.y(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) tVar.f12498l.get());
            case 125:
                return new com.honeyspace.core.repository.c(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) tVar.f12498l.get());
            case 126:
                return new PredictionDataSourceImpl(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
            case 127:
                return new s8.r();
            case 128:
                return new w0((CoroutineScope) tVar.f12498l.get(), ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
            case 129:
                return new NavigationSizeSource((CoroutineScope) tVar.f12498l.get(), ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (GlobalSettingsDataSource) tVar.f12522r.get(), (TaskChangerSource) tVar.K1.get());
            case 130:
                return new TaskChangerSource((CoroutineScope) tVar.f12498l.get(), ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (GlobalSettingsDataSource) tVar.f12522r.get(), tVar.q0());
            case 131:
                vi.b bVar = tVar.f12477g;
                AppsEdgeDatabase appsEdgeDatabase = (AppsEdgeDatabase) tVar.T0.get();
                bVar.getClass();
                gi.k.m(appsEdgeDatabase, "database");
                return (ui.b) Preconditions.checkNotNullFromProvides(appsEdgeDatabase.r());
            case 132:
                return new li.a(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (mi.e) tVar.N1.get(), (gi.a) tVar.Q1.get());
            case 133:
                return new mi.e();
            case 134:
                return new gi.a(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (li.b) tVar.O1.get(), (mi.e) tVar.N1.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), (li.c) tVar.P1.get(), (gi.l) tVar.V0.get(), (pi.k) tVar.X0.get(), new gi.b());
            case 135:
                return new li.b(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
            case 136:
                return new li.c(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (mi.e) tVar.N1.get());
            case 137:
                return new gi.m(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
            case 138:
                return new f9.s(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) tVar.f12498l.get());
            case 139:
                return new o9.q((u0) tVar.U1.get());
            case 140:
                return new u0(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
            case 141:
                qh.a aVar2 = tVar.f12490j;
                MostUsedAppsDatabase mostUsedAppsDatabase = (MostUsedAppsDatabase) tVar.W1.get();
                aVar2.getClass();
                gi.k.m(mostUsedAppsDatabase, "database");
                return (mk.a) Preconditions.checkNotNullFromProvides(mostUsedAppsDatabase.r());
            case 142:
                qh.a aVar3 = tVar.f12490j;
                Context contextProvideContext2 = ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a);
                aVar3.getClass();
                gi.k.m(contextProvideContext2, "context");
                return (MostUsedAppsDatabase) Preconditions.checkNotNullFromProvides((MostUsedAppsDatabase) k9.c.r(contextProvideContext2, MostUsedAppsDatabase.class, "fromrecent.db").a());
            case 143:
                return new UserManagerReflection(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
            case 144:
                return new cc.f(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (RecentTaskDataSource) tVar.S.get());
            case 145:
                return new o9.k(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
            case 146:
                return new OverviewEventHandler(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) tVar.f12498l.get(), (OverviewEventSource) tVar.T.get(), (n1) tVar.f12492j1.get(), (h8.g0) tVar.f12488i1.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c), (DisplayInfo) tVar.f12460b2.get(), (TopTaskUseCase) tVar.f12480g2.get());
            case 147:
                return new DisplayInfo(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
            case 148:
                return new TopTaskUseCase((CoroutineScope) tVar.f12498l.get(), (TopTaskRepository) tVar.f12475f2.get());
            case 149:
                return new TopTaskRepository((CoroutineScope) tVar.f12498l.get(), (TopTaskSource) tVar.f12472e2.get());
            case 150:
                return new TopTaskSource((CoroutineScope) tVar.f12498l.get(), (RecentsStateSource) tVar.f12464c2.get(), (LauncherStateSource) tVar.f12468d2.get());
            case 151:
                return new RecentsStateSource(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) tVar.f12498l.get(), tVar.q0());
            case 152:
                return new LauncherStateSource(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) tVar.f12498l.get(), tVar.q0());
            case 153:
                return new sf.f();
            case 154:
                return new sf.a();
            case 155:
                CoroutineScope coroutineScope = (CoroutineScope) tVar.f12498l.get();
                CoroutineModule coroutineModule = tVar.f12461c;
                return new ue.o(coroutineScope, CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(coroutineModule), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(coroutineModule), (fe.b) tVar.f12497k2.get(), ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
            case 156:
                return new ce.b((TaskLockDB) tVar.Q0.get());
            case 157:
                CoroutineScope coroutineScope2 = (CoroutineScope) tVar.f12498l.get();
                CoroutineModule coroutineModule2 = tVar.f12461c;
                return new ue.i(coroutineScope2, CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(coroutineModule2), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(coroutineModule2), ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
            case 158:
                return new ce.a(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
            case 159:
                return new WorkProfileStringCache(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) tVar.f12498l.get(), (BroadcastDispatcher) tVar.A.get());
            case 160:
                return new e9.d();
            case 161:
                return new GestureTouchEventTrackerImpl((CoroutineScope) tVar.f12498l.get(), CoroutineModule_ProvideMainImmediateDispatcherFactory.provideMainImmediateDispatcher(tVar.f12461c));
            case 162:
                return new sf.d();
            case 163:
                return new xd.k((HoneySystemSource) tVar.E.get(), (ExecutorCoroutineDispatcher) tVar.f12529s2.get(), (CoroutineScope) tVar.f12498l.get());
            case 164:
                return ApplicationScopeModule_ProvideApplicationSingleDispatcherFactory.provideApplicationSingleDispatcher(tVar.f12457b);
            case 165:
                return new DeJankUtils();
            case 166:
                return new QuickOptionColorUtils((Context) tVar.f12550z1.get());
            case 167:
                return new vb.h(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (SALogging) tVar.f12462c0.get());
            case 168:
                return new x8.h((DisplayHelper) tVar.f12518q.get(), (ClassicDexModeHelper) tVar.f12487i0.get(), ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) tVar.f12498l.get(), CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar.f12461c), tVar.y2, (x8.d) tVar.f12496k1.get(), tVar.x2);
            case 169:
                return new x8.a(WindowContextModule_ProvideDesktopWindowContextFactory.provideDesktopWindowContext(WindowContextModule_ProvideDesktopDisplayContextFactory.provideDesktopDisplayContext(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (DisplayHelper) tVar.f12518q.get())), (y8.a) tVar.x2.get());
            case 170:
                return new y8.a((HoneyGeneratedComponentManager) tVar.f12537v.get(), (DisplayHelper) tVar.f12518q.get());
            case 171:
                return new vl.b((HoneySystemSource) tVar.E.get(), (CoroutineScope) tVar.f12498l.get(), CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar.f12461c), (GlobalSettingsDataSource) tVar.f12522r.get(), (DisplayHelper) tVar.f12518q.get(), (HoneyGeneratedComponentManager) tVar.f12537v.get(), ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (ClassicDexModeHelper) tVar.f12487i0.get());
            case 172:
                return new ol.c((CoroutineScope) tVar.f12498l.get(), CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar.f12461c), new y8.b((HoneyGeneratedComponentManager) tVar.f12537v.get()), (x8.d) tVar.f12496k1.get(), (GlobalSettingsDataSource) tVar.f12522r.get());
            case 173:
                return new ql.c((CoroutineScope) tVar.f12498l.get(), CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar.f12461c), (x8.d) tVar.f12496k1.get(), new y8.b((HoneyGeneratedComponentManager) tVar.f12537v.get()), (GlobalSettingsDataSource) tVar.f12522r.get());
            case 174:
                return new PerformanceManager((PerformancePolicy) tVar.D2.get(), (BinderChecker) tVar.E2.get(), (FrameChecker) tVar.F2.get(), (CoroutineScope) tVar.f12498l.get(), CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar.f12461c));
            case 175:
                return new PerformancePolicy((GlobalSettingsDataSource) tVar.f12522r.get());
            case 176:
                return new BinderChecker(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
            case 177:
                FrameChecker frameCheckerNewInstance = FrameChecker_Factory.newInstance();
                FrameChecker_MembersInjector.injectGlobalSettingsDataSource(frameCheckerNewInstance, (GlobalSettingsDataSource) tVar.f12522r.get());
                return frameCheckerNewInstance;
            case 178:
                return new q4.k0(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) tVar.f12498l.get(), (CommonSettingsDataSource) tVar.f12542x.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), (SALogging) tVar.f12462c0.get(), (HoneyGeneratedComponentManager) tVar.f12537v.get());
            case 179:
                return new ca.m(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
            case GestureMotionDetector.DEGREE_180 /* 180 */:
                t8.u uVar = new t8.u((CoroutineScope) tVar.f12498l.get(), (ExecutorCoroutineDispatcher) tVar.f12529s2.get(), (SystemUiProxy) tVar.I1.get(), (s8.d) tVar.J2.get(), (s8.p) tVar.u1.get(), (s8.b) tVar.K2.get(), (ShellTransitions) tVar.f12547y1.get(), (s8.q) tVar.f12532t1.get(), (s8.s) tVar.L2.get(), (s8.k) tVar.R.get(), (s8.a) tVar.M2.get());
                uVar.tracker = (e1) tVar.T.get();
                uVar.taskbarTracker = (t2) tVar.U.get();
                return uVar;
            case 181:
                return new s8.d();
            case 182:
                return new s8.b();
            case 183:
                return new s8.s();
            case 184:
                return new s8.a();
            case 185:
                return new NavigationRepository((CoroutineScope) tVar.f12498l.get(), (NavigationModeSource) tVar.f12483h0.get(), (NavigationSizeSource) tVar.L1.get(), (NavStarSource) tVar.O2.get());
            case 186:
                return new NavStarSource((GlobalSettingsDataSource) tVar.f12522r.get());
            case 187:
                return new DisplaySource(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
            case 188:
                return new TaskChangerRepository((TaskChangerSource) tVar.K1.get());
            case 189:
                return new RegionManagerImpl((CoroutineScope) tVar.f12498l.get(), ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (SystemGestureUseCase) tVar.V2.get(), (OverviewEventSource) tVar.T.get(), (NavigationSizeSource) tVar.L1.get(), (NavigationRepository) tVar.P2.get(), (TaskChangerUseCase) tVar.W2.get());
            case 190:
                return new SystemGestureUseCase((SystemUiRepository) tVar.S2.get(), new SettingsRepository((GlobalSettingsDataSource) tVar.f12522r.get()), new TaskStackRepository((CoroutineScope) tVar.f12498l.get(), (TaskStackSource) tVar.T2.get()), (NavigationRepository) tVar.P2.get(), (TaskbarRepository) tVar.U2.get(), (TaskChangerRepository) tVar.R2.get());
            case 191:
                return new SystemUiRepository((CoroutineScope) tVar.f12498l.get(), (OverviewEventSource) tVar.T.get());
            case 192:
                return new TaskStackSource((CoroutineScope) tVar.f12498l.get());
            case 193:
                return new TaskbarRepository((CoroutineScope) tVar.f12498l.get(), (ExecutorCoroutineDispatcher) tVar.f12529s2.get(), (OverviewEventSource) tVar.T.get());
            case 194:
                return new TaskChangerUseCase((TaskChangerRepository) tVar.R2.get());
            case 195:
                return new RoleComponentObserver(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) tVar.f12498l.get(), (BroadcastDispatcher) tVar.A.get(), (SystemGestureUseCase) tVar.V2.get(), tVar.q0());
            case 196:
                return new NavigationSettingsSource((CoroutineScope) tVar.f12498l.get(), (GlobalSettingsDataSource) tVar.f12522r.get());
            case 197:
                InputConsumerProxy inputConsumerProxyNewInstance = InputConsumerProxy_Factory.newInstance((CoroutineScope) tVar.f12498l.get(), CoroutineModule_ProvideMainImmediateDispatcherFactory.provideMainImmediateDispatcher(tVar.f12461c), (GestureTouchEventTrackerImpl) tVar.f12521q2.get(), (DisplayRotationUseCase) tVar.a3.get());
                InputConsumerProxy_MembersInjector.injectRoleComponentObserverProvider(inputConsumerProxyNewInstance, tVar.Y2);
                return inputConsumerProxyNewInstance;
            case 198:
                return new DisplayRotationUseCase(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) tVar.f12498l.get(), tVar.q0(), new DisplayRepository((DisplaySource) tVar.Q2.get(), new ExtraDisplaySource(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a))));
            case 199:
                return new TaskBooster((CoroutineScope) tVar.f12498l.get(), CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar.f12461c));
            default:
                throw new AssertionError(i6);
        }
    }

    @Override // javax.inject.Provider
    public final Object get() {
        SuggestionDatabase suggestionDatabase;
        Object obj;
        Object obj2;
        Object pipSource;
        int i6 = this.f12452b;
        int i10 = i6 / 100;
        if (i10 != 0) {
            if (i10 == 1) {
                return a();
            }
            if (i10 != 2) {
                throw new AssertionError(this.f12452b);
            }
            t tVar = this.f12451a;
            switch (i6) {
                case 200:
                    pipSource = new PipSource((CoroutineScope) tVar.f12498l.get(), CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar.f12461c), (com.android.wm.shell.pip.d) tVar.J2.get());
                    break;
                case HttpStatusCodes.STATUS_CODE_CREATED /* 201 */:
                    pipSource = new RecentInteraction(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) tVar.f12498l.get(), CoroutineModule_ProvideMainImmediateDispatcherFactory.provideMainImmediateDispatcher(tVar.f12461c), tVar.q0());
                    break;
                case HttpStatusCodes.STATUS_CODE_ACCEPTED /* 202 */:
                    pipSource = new TaskViewInteraction(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) tVar.f12498l.get(), CoroutineModule_ProvideMainImmediateDispatcherFactory.provideMainImmediateDispatcher(tVar.f12461c), new LeashOverlayWindowImpl(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), new LaunchTaskHelper(CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar.f12461c), (CoroutineDispatcher) tVar.f12466d0.get(), tVar.P), (TopTaskUseCase) tVar.f12480g2.get()), (GlobalSettingsDataSource) tVar.f12522r.get());
                    break;
                case 203:
                    GestureHintHelper gestureHintHelperNewInstance = GestureHintHelper_Factory.newInstance(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) tVar.f12498l.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c), tVar.q0());
                    GestureHintHelper_MembersInjector.injectSystemUiProxy(gestureHintHelperNewInstance, (SystemUiProxy) tVar.I1.get());
                    pipSource = gestureHintHelperNewInstance;
                    break;
                case HttpStatusCodes.STATUS_CODE_NO_CONTENT /* 204 */:
                    return new KeyInjectorImpl();
                default:
                    throw new AssertionError(i6);
            }
            return pipSource;
        }
        switch (i6) {
            case 0:
                return new uf.c(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (CoroutineScope) this.f12451a.f12498l.get());
            case 1:
                t tVar2 = this.f12451a;
                return ApplicationScopeModule_ProvideApplicationScopeFactory.provideApplicationScope(tVar2.f12457b, CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar2.f12461c));
            case 2:
                return new vf.d(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (CoroutineScope) this.f12451a.f12498l.get());
            case 3:
                return new wf.d(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (CoroutineScope) this.f12451a.f12498l.get());
            case 4:
                return new xf.d(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (CoroutineScope) this.f12451a.f12498l.get());
            case 5:
                CoroutineScope coroutineScope = (CoroutineScope) this.f12451a.f12498l.get();
                q8.k kVar = (q8.k) this.f12451a.f12530t.get();
                t tVar3 = this.f12451a;
                return new q8.g(coroutineScope, kVar, tVar3.f12534u, tVar3.l0());
            case 6:
                return new q8.k(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (CoroutineScope) this.f12451a.f12498l.get(), (DisplayHelper) this.f12451a.f12518q.get(), (q8.c) this.f12451a.f12526s.get());
            case 7:
                return new DisplayHelper(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a));
            case 8:
                return new q8.c(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (CoroutineScope) this.f12451a.f12498l.get(), (GlobalSettingsDataSource) this.f12451a.f12522r.get());
            case 9:
                return new com.honeyspace.core.repository.g0(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (CoroutineScope) this.f12451a.f12498l.get());
            case 10:
                return new p(this.f12451a);
            case 11:
                return new com.honeyspace.core.repository.p();
            case 12:
                t tVar4 = this.f12451a;
                u4.n nVar = new u4.n(ApplicationContextModule_ProvideContextFactory.provideContext(tVar4.f12453a), (CoroutineScope) this.f12451a.f12498l.get(), (q8.g) this.f12451a.f12537v.get());
                nVar.generatedComponentManager = (HoneyGeneratedComponentManager) tVar4.f12537v.get();
                nVar.deviceStatusSource = (DeviceStatusSource) tVar4.w.get();
                nVar.commonSettingsSource = (CommonSettingsDataSource) tVar4.f12542x.get();
                nVar.globalSettingsDataSource = (GlobalSettingsDataSource) tVar4.f12522r.get();
                nVar.honeySystemSource = (HoneySystemSource) tVar4.E.get();
                nVar.postPositionDataSource = (PostPositionDataSource) tVar4.W.get();
                nVar.eventSource = (ExternalMethodEventSource) tVar4.X.get();
                obj2 = nVar;
                return obj2;
            case 13:
                return new CommonSettingsDataSourceImpl(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (CoroutineScope) this.f12451a.f12498l.get());
            case 14:
                return new s0((t0) this.f12451a.C.get(), (q1) this.f12451a.Q.get(), new PredictionDataSourceImpl(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a)), (RecentTaskDataSource) this.f12451a.S.get(), (e1) this.f12451a.T.get(), (t2) this.f12451a.U.get());
            case 15:
                return new t0((v8.i0) this.f12451a.B.get());
            case 16:
                return new v8.i0(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (IconDB) this.f12451a.f12545y.get(), (CoroutineScope) this.f12451a.f12498l.get(), CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(this.f12451a.f12461c), CoroutineModule_ProvideMainImmediateDispatcherFactory.provideMainImmediateDispatcher(this.f12451a.f12461c), (GlobalSettingsDataSource) this.f12451a.f12522r.get(), (OpenThemeDataSource) this.f12451a.f12548z.get(), (BroadcastDispatcher) this.f12451a.A.get());
            case 17:
                t tVar5 = this.f12451a;
                oc.a aVar = tVar5.f12465d;
                Context contextProvideContext = ApplicationContextModule_ProvideContextFactory.provideContext(tVar5.f12453a);
                aVar.getClass();
                gi.k.m(contextProvideContext, "context");
                f3.b0 b0VarR = k9.c.r(contextProvideContext, IconDB.class, "Icon.db");
                b0VarR.b();
                b0VarR.f10160i = true;
                return (IconDB) Preconditions.checkNotNullFromProvides((IconDB) b0VarR.a());
            case 18:
                return new d1(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (CoroutineScope) this.f12451a.f12498l.get());
            case 19:
                return new BroadcastDispatcher(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (CoroutineScope) this.f12451a.f12498l.get(), CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(this.f12451a.f12461c));
            case 20:
                t tVar6 = this.f12451a;
                CoroutineScope coroutineScope2 = (CoroutineScope) tVar6.f12498l.get();
                t tVar7 = this.f12451a;
                q1 q1Var = new q1(coroutineScope2, new h1(ApplicationContextModule_ProvideContextFactory.provideContext(tVar7.f12453a), CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar7.f12461c)), ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (v8.i0) this.f12451a.B.get(), (ShortcutDataSource) this.f12451a.D.get(), (BroadcastDispatcher) this.f12451a.A.get(), (q8.g) this.f12451a.f12537v.get());
                q1Var.spaceUtilityProvider = tVar6.P;
                return q1Var;
            case 21:
                return new o2(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (CoroutineScope) this.f12451a.f12498l.get());
            case 22:
                return new y2((HoneySystemSource) this.f12451a.E.get(), (HoneyGeneratedComponentManager) this.f12451a.f12537v.get(), ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (CoroutineScope) this.f12451a.f12498l.get(), CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(this.f12451a.f12461c), CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(this.f12451a.f12461c), (o8.b) this.f12451a.N.get(), (q8.k) this.f12451a.f12530t.get(), (j3) this.f12451a.O.get());
            case 23:
                t tVar8 = this.f12451a;
                o8.b bVar = new o8.b();
                bVar.coroutineScope = (CoroutineScope) tVar8.f12498l.get();
                bVar.homescreenController = (p8.u0) tVar8.F.get();
                bVar.appscreenController = (p8.c) tVar8.G.get();
                bVar.folderController = (p8.i0) tVar8.H.get();
                bVar.commonController = (p8.w) tVar8.K.get();
                bVar.hPluginManagerImpl = (o8.d) tVar8.M.get();
                return bVar;
            case 24:
                t tVar9 = this.f12451a;
                p8.u0 u0Var = new p8.u0((HoneyGeneratedComponentManager) tVar9.f12537v.get(), ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a));
                u0Var.defaultDispatcher = CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar9.f12461c);
                u0Var.applicationScope = (CoroutineScope) tVar9.f12498l.get();
                u0Var.deviceStatusSource = (DeviceStatusSource) tVar9.w.get();
                u0Var.commonSettingsDataSource = (CommonSettingsDataSource) tVar9.f12542x.get();
                return u0Var;
            case 25:
                t tVar10 = this.f12451a;
                p8.c cVar = new p8.c((HoneyGeneratedComponentManager) tVar10.f12537v.get());
                cVar.defaultDispatcher = CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar10.f12461c);
                cVar.applicationScope = (CoroutineScope) tVar10.f12498l.get();
                return cVar;
            case 26:
                t tVar11 = this.f12451a;
                p8.i0 i0Var = new p8.i0((HoneyGeneratedComponentManager) tVar11.f12537v.get());
                i0Var.defaultDispatcher = CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar11.f12461c);
                i0Var.applicationScope = (CoroutineScope) tVar11.f12498l.get();
                i0Var.commonSettingsDataSource = (CommonSettingsDataSource) tVar11.f12542x.get();
                return i0Var;
            case 27:
                t tVar12 = this.f12451a;
                p8.w wVar = new p8.w(ApplicationContextModule_ProvideContextFactory.provideContext(tVar12.f12453a), (HoneyGeneratedComponentManager) this.f12451a.f12537v.get(), (HPlugInAutoBackup) this.f12451a.I.get(), (IconStyleCreator) this.f12451a.J.get());
                wVar.defaultDispatcher = CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar12.f12461c);
                wVar.applicationScope = (CoroutineScope) tVar12.f12498l.get();
                wVar.honeySpaceComponentManager = (q8.g) tVar12.f12537v.get();
                obj = wVar;
                return obj;
            case 28:
                return new HPlugInAutoBackup(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a));
            case 29:
                t tVar13 = this.f12451a;
                IconStyleCreatorImpl iconStyleCreatorImplNewInstance = IconStyleCreatorImpl_Factory.newInstance(ApplicationContextModule_ProvideContextFactory.provideContext(tVar13.f12453a));
                IconStyleCreatorImpl_MembersInjector.injectGeneratedComponentManager(iconStyleCreatorImplNewInstance, (HoneyGeneratedComponentManager) tVar13.f12537v.get());
                return iconStyleCreatorImplNewInstance;
            case 30:
                return new o8.d(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (o8.c) this.f12451a.L.get());
            case 31:
                return new o8.c();
            case 32:
                return new j3((CoroutineScope) this.f12451a.f12498l.get(), (GlobalSettingsDataSource) this.f12451a.f12522r.get(), CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(this.f12451a.f12461c));
            case 33:
                return new com.honeyspace.core.repository.l2(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (CoroutineScope) this.f12451a.f12498l.get(), CoroutineModule_ProvideMainImmediateDispatcherFactory.provideMainImmediateDispatcher(this.f12451a.f12461c), (g5.d) this.f12451a.R.get());
            case 34:
                return new s8.k((CoroutineScope) this.f12451a.f12498l.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(this.f12451a.f12461c));
            case 35:
                return new e1();
            case 36:
                return new t2();
            case 37:
                t tVar14 = this.f12451a;
                f2 f2Var = new f2((CoroutineScope) tVar14.f12498l.get(), CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(this.f12451a.f12461c));
                f2Var.database = (PostPositionDB) tVar14.V.get();
                return f2Var;
            case 38:
                t tVar15 = this.f12451a;
                oc.a aVar2 = tVar15.f12469e;
                Context contextProvideContext2 = ApplicationContextModule_ProvideContextFactory.provideContext(tVar15.f12453a);
                aVar2.getClass();
                gi.k.m(contextProvideContext2, "context");
                f3.b0 b0VarR2 = k9.c.r(contextProvideContext2, PostPositionDB.class, "postposition.db");
                b0VarR2.b();
                return (PostPositionDB) Preconditions.checkNotNullFromProvides((PostPositionDB) b0VarR2.a());
            case 39:
                return new com.honeyspace.core.repository.q();
            case 40:
                return new v4.b(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a));
            case 41:
                t tVar16 = this.f12451a;
                i8.i iVar = new i8.i(ApplicationContextModule_ProvideContextFactory.provideContext(tVar16.f12453a));
                iVar.globalSettingsDataSource = (GlobalSettingsDataSource) tVar16.f12522r.get();
                return iVar;
            case 42:
                return new com.honeyspace.core.repository.o((IconDB) this.f12451a.f12545y.get(), (CoroutineScope) this.f12451a.f12498l.get(), CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(this.f12451a.f12461c), ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a));
            case 43:
                t tVar17 = this.f12451a;
                SALogging sALoggingNewInstance = SALogging_Factory.newInstance(ApplicationContextModule_ProvideContextFactory.provideContext(tVar17.f12453a), (DeviceStatusSource) this.f12451a.w.get(), (CoroutineScope) this.f12451a.f12498l.get(), CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(this.f12451a.f12461c), (HPlugInAutoBackup) this.f12451a.I.get());
                SALogging_MembersInjector.injectGeneratedComponentManager(sALoggingNewInstance, (HoneyGeneratedComponentManager) tVar17.f12537v.get());
                return sALoggingNewInstance;
            case 44:
                t tVar18 = this.f12451a;
                DvfsManager dvfsManagerNewInstance = DvfsManager_Factory.newInstance(ApplicationContextModule_ProvideContextFactory.provideContext(tVar18.f12453a), (CoroutineScope) this.f12451a.f12498l.get(), (CoroutineDispatcher) this.f12451a.f12466d0.get());
                DvfsManager_MembersInjector.injectCustomFrequencyManager(dvfsManagerNewInstance, (CustomFrequencyManager) tVar18.f12470e0.get());
                return dvfsManagerNewInstance;
            case 45:
                return CoroutineModule_ProvideTransitionDispatcherFactory.provideTransitionDispatcher(this.f12451a.f12461c);
            case 46:
                return new CustomFrequencyManager(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a));
            case 47:
                return new AccessibilityUtils(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a));
            case 48:
                return new n8.e((CoroutineScope) this.f12451a.f12498l.get(), ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a));
            case 49:
                t tVar19 = this.f12451a;
                k2 k2Var = new k2(ApplicationContextModule_ProvideContextFactory.provideContext(tVar19.f12453a));
                k2Var.dexModeHelper = (ClassicDexModeHelper) tVar19.f12487i0.get();
                return k2Var;
            case 50:
                return new ClassicDexModeHelper(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (CoroutineScope) this.f12451a.f12498l.get(), (DisplayHelper) this.f12451a.f12518q.get());
            case 51:
                return new f9.t0(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a));
            case 52:
                return new f9.y(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a));
            case 53:
                return new e2((f9.j) this.f12451a.f12503m0.get());
            case 54:
                return new f9.j(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a));
            case 55:
                return new u1(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (SuggestionDatabase) this.f12451a.f12511o0.get());
            case 56:
                Context contextProvideContext3 = ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a);
                gi.k.m(contextProvideContext3, "context");
                synchronized (SuggestionDatabase.f6296m) {
                    Context applicationContext = contextProvideContext3.getApplicationContext();
                    gi.k.l(applicationContext, "context.applicationContext");
                    f3.b0 b0VarR3 = k9.c.r(applicationContext, SuggestionDatabase.class, "suggestion.db");
                    b0VarR3.f10162k = true;
                    b0VarR3.f10163l = true;
                    suggestionDatabase = (SuggestionDatabase) b0VarR3.a();
                }
                return (SuggestionDatabase) Preconditions.checkNotNullFromProvides(suggestionDatabase);
            case 57:
                return new v0(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a));
            case 58:
                return new f9.l0(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a));
            case 59:
                return new c2(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a));
            case 60:
                return new g9.c((p1) this.f12451a.f12535u0.get(), (f9.l0) this.f12451a.f12523r0.get(), (b2) this.f12451a.f12538v0.get(), (ShortcutDataSource) this.f12451a.D.get());
            case 61:
                return new p1(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (HoneySystemSource) this.f12451a.E.get(), new f9.q1(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a)), (h9.b) this.f12451a.f12531t0.get());
            case 62:
                return new h9.b();
            case 63:
                return new b2(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a));
            case 64:
                return new f9.m0(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a));
            case 65:
                return new f9.f0();
            case 66:
                return new r1();
            case 67:
                t tVar20 = this.f12451a;
                InstallSessionHelper installSessionHelperNewInstance = InstallSessionHelper_Factory.newInstance(ApplicationContextModule_ProvideContextFactory.provideContext(tVar20.f12453a));
                InstallSessionHelper_MembersInjector.injectHoneySystemSource(installSessionHelperNewInstance, (HoneySystemSource) tVar20.E.get());
                return installSessionHelperNewInstance;
            case 68:
                return new DisableCandidateAppCache(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (CoroutineScope) this.f12451a.f12498l.get(), CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(this.f12451a.f12461c), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(this.f12451a.f12461c));
            case 69:
                return new RecentStyler((LayoutStyle) this.f12451a.C0.get(), (LayoutStyle) this.f12451a.D0.get(), (LayoutStyle) this.f12451a.E0.get(), (LayoutStyle) this.f12451a.F0.get(), (LayoutStyle) this.f12451a.G0.get(), (HoneySpaceUtility) this.f12451a.P.get(), (GlobalSettingsDataSource) this.f12451a.f12522r.get(), CoroutineModule_ProvideMainImmediateDispatcherFactory.provideMainImmediateDispatcher(this.f12451a.f12461c), (com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository) this.f12451a.I0.get(), (DisplayStyleRepository) this.f12451a.J0.get(), (CoroutineScope) this.f12451a.f12498l.get());
            case 70:
                return new ListStyle();
            case 71:
                return new GridStyle();
            case 72:
                return new StackStyle();
            case 73:
                return new VerticalStyle();
            case 74:
                return new SlimStyle();
            case 75:
                return new com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository((GlobalSettingsDataSource) this.f12451a.f12522r.get(), (sf.e) this.f12451a.H0.get(), ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (CoroutineScope) this.f12451a.f12498l.get(), CoroutineModule_ProvideMainImmediateDispatcherFactory.provideMainImmediateDispatcher(this.f12451a.f12461c));
            case 76:
                return new sf.e();
            case 77:
                return new DisplayStyleRepository(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a));
            case 78:
                return new AppLockRepositoryImpl(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (CoroutineScope) this.f12451a.f12498l.get());
            case 79:
                return new MinusOnePageUtils(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (CoroutineScope) this.f12451a.f12498l.get(), (MinusOnePageAppDataParser) this.f12451a.M0.get(), (CommonSettingsDataSource) this.f12451a.f12542x.get(), (HoneySystemSource) this.f12451a.E.get());
            case 80:
                return new MinusOnePageAppDataParser(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a));
            case 81:
                return new IconItemDataCreator((HoneySystemSource) this.f12451a.E.get(), (BadgeDataSource) this.f12451a.O0.get(), ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a));
            case 82:
                return new com.honeyspace.core.repository.e(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a), (CoroutineScope) this.f12451a.f12498l.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(this.f12451a.f12461c));
            case 83:
                t tVar21 = this.f12451a;
                qh.a aVar3 = tVar21.f12473f;
                Context contextProvideContext4 = ApplicationContextModule_ProvideContextFactory.provideContext(tVar21.f12453a);
                aVar3.getClass();
                gi.k.m(contextProvideContext4, "context");
                f3.b0 b0VarR4 = k9.c.r(contextProvideContext4, TaskLockDB.class, "tasklock.db");
                b0VarR4.f10155d.add(new be.d());
                return (TaskLockDB) Preconditions.checkNotNullFromProvides((TaskLockDB) b0VarR4.a());
            case 84:
                return new sf.b();
            case 85:
                return new sf.g();
            case 86:
                t tVar22 = this.f12451a;
                vi.b bVar2 = tVar22.f12477g;
                AppsEdgeDatabase appsEdgeDatabase = (AppsEdgeDatabase) tVar22.T0.get();
                ItemFactory itemFactory = new ItemFactory();
                bVar2.getClass();
                gi.k.m(appsEdgeDatabase, "database");
                return (ti.w) Preconditions.checkNotNullFromProvides(new ti.w(appsEdgeDatabase.r(), itemFactory, appsEdgeDatabase));
            case 87:
                t tVar23 = this.f12451a;
                vi.b bVar3 = tVar23.f12477g;
                Context contextProvideContext5 = ApplicationContextModule_ProvideContextFactory.provideContext(tVar23.f12453a);
                bVar3.getClass();
                gi.k.m(contextProvideContext5, "context");
                f3.b0 b0VarR5 = k9.c.r(contextProvideContext5, AppsEdgeDatabase.class, "appsedge.db");
                vi.a[] aVarArr = {bVar3.f24572a};
                if (b0VarR5.f10167p == null) {
                    b0VarR5.f10167p = new HashSet();
                }
                vi.a aVar4 = aVarArr[0];
                HashSet hashSet = b0VarR5.f10167p;
                gi.k.j(hashSet);
                aVar4.getClass();
                hashSet.add(1);
                HashSet hashSet2 = b0VarR5.f10167p;
                gi.k.j(hashSet2);
                hashSet2.add(2);
                b0VarR5.f10165n.t((vi.a[]) Arrays.copyOf(aVarArr, 1));
                b0VarR5.f10162k = true;
                b0VarR5.f10163l = true;
                b0VarR5.f10160i = true;
                return (AppsEdgeDatabase) Preconditions.checkNotNullFromProvides((AppsEdgeDatabase) b0VarR5.a());
            case 88:
                return new gi.l(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12451a.f12453a));
            case 89:
                this.f12451a.f12477g.getClass();
                return (wi.a) Preconditions.checkNotNullFromProvides(new wi.a());
            case 90:
                return new pi.k((GlobalSettingsDataSource) this.f12451a.f12522r.get());
            case 91:
                return new di.g((ti.w) this.f12451a.U0.get(), (GlobalSettingsDataSource) this.f12451a.f12522r.get(), CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(this.f12451a.f12461c));
            case 92:
                t tVar24 = this.f12451a;
                di.l lVar = new di.l((ti.w) tVar24.U0.get(), (di.m) this.f12451a.Z0.get(), (GlobalSettingsDataSource) this.f12451a.f12522r.get(), CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(this.f12451a.f12461c), (gi.l) this.f12451a.V0.get());
                lVar.legacyRestoreHelper = (di.j) tVar24.f12455a1.get();
                return lVar;
            case 93:
                return new di.m();
            case 94:
                return new di.j((ti.w) this.f12451a.U0.get(), (GlobalSettingsDataSource) this.f12451a.f12522r.get(), CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(this.f12451a.f12461c), (gi.l) this.f12451a.V0.get());
            case 95:
                return new di.o();
            case 96:
                t tVar25 = this.f12451a;
                ml.o oVar = new ml.o(ApplicationContextModule_ProvideContextFactory.provideContext(tVar25.f12453a), (CoroutineScope) this.f12451a.f12498l.get());
                oVar.generatedComponentManager = (HoneyGeneratedComponentManager) tVar25.f12537v.get();
                return oVar;
            case 97:
                t tVar26 = this.f12451a;
                nl.m mVar = new nl.m(ApplicationContextModule_ProvideContextFactory.provideContext(tVar26.f12453a), CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(this.f12451a.f12461c), (CoroutineScope) this.f12451a.f12498l.get(), (y2) this.f12451a.P.get());
                mVar.viewFileUtils = (nl.p) tVar26.f12471e1.get();
                mVar.deviceStatusSource = (DeviceStatusSource) tVar26.w.get();
                obj = mVar;
                return obj;
            case 98:
                t tVar27 = this.f12451a;
                nl.p pVar = new nl.p(ApplicationContextModule_ProvideContextFactory.provideContext(tVar27.f12453a), CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(this.f12451a.f12461c), (GlobalSettingsDataSource) this.f12451a.f12522r.get());
                pVar.deviceStatusSource = (DeviceStatusSource) tVar27.w.get();
                obj2 = pVar;
                return obj2;
            case 99:
                t tVar28 = this.f12451a;
                i8.g gVar = new i8.g(ApplicationContextModule_ProvideContextFactory.provideContext(tVar28.f12453a), (CoroutineScope) this.f12451a.f12498l.get());
                gVar.backgroundUtils = (BackgroundUtils) tVar28.f12454a0.get();
                gVar.capturedBlurViewModel = tVar28.f12479g1;
                gVar.generatedComponentManager = (HoneyGeneratedComponentManager) tVar28.f12537v.get();
                return gVar;
            default:
                throw new AssertionError(this.f12452b);
        }
    }
}
