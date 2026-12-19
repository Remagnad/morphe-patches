package gl;

import android.content.Context;
import com.google.api.client.http.HttpStatusCodes;
import com.honeyspace.common.boost.DvfsManager;
import com.honeyspace.common.di.CoroutineModule;
import com.honeyspace.common.di.CoroutineModule_ProvideDefaultDispatcherFactory;
import com.honeyspace.common.di.CoroutineModule_ProvideIoDispatcherFactory;
import com.honeyspace.common.di.CoroutineModule_ProvideMainDispatcherFactory;
import com.honeyspace.common.di.CoroutineModule_ProvideMainImmediateDispatcherFactory;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceCoroutineModule_ProvideDBDispatcherFactory;
import com.honeyspace.common.di.HoneySpaceCoroutineModule_ProvideHoneySpaceScopeFactory;
import com.honeyspace.common.di.HoneySpaceCoroutineModule_ProvideHoneySpaceSingleDispatcherFactory;
import com.honeyspace.common.di.HoneySpaceCoroutineModule_ProvideInflateDispatcherFactory;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.omc.OMCConfigOperator;
import com.honeyspace.common.omc.OMCLayout;
import com.honeyspace.common.omc.OpenMarketCustomizationOperator;
import com.honeyspace.common.postposition.ApplistPostPositionOperator;
import com.honeyspace.common.postposition.WorkspacePostPositionOperator;
import com.honeyspace.common.reflection.UserManagerReflection;
import com.honeyspace.common.ui.taskbar.TaskbarController;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.ClassicDexModeHelper;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.DisplayHelper;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.common.utils.NavigationSizeSource;
import com.honeyspace.common.utils.SupportedGridStyle;
import com.honeyspace.common.utils.whitebg.WhiteBgColorChanger;
import com.honeyspace.common.utils.whitebg.WhiteBgColorUpdater;
import com.honeyspace.core.repository.q1;
import com.honeyspace.core.repository.r0;
import com.honeyspace.core.repository.r2;
import com.honeyspace.data.db.SpaceDB;
import com.honeyspace.gesture.datasource.PipSource;
import com.honeyspace.gesture.inputconsumer.InputConsumerProxy;
import com.honeyspace.gesture.motiondetector.GestureMotionDetector;
import com.honeyspace.gesture.recentinteraction.RecentInteraction;
import com.honeyspace.gesture.recentinteraction.TaskViewInteraction;
import com.honeyspace.gesture.recentsanimation.RecentsAnimationManager;
import com.honeyspace.gesture.recentsanimation.RecentsAnimationManager_Factory;
import com.honeyspace.gesture.recentsanimation.RecentsAnimationManager_MembersInjector;
import com.honeyspace.gesture.region.RegionManager;
import com.honeyspace.gesture.repository.navigation.NavigationRepository;
import com.honeyspace.gesture.repository.task.TaskListRepository;
import com.honeyspace.gesture.session.AnimationSession;
import com.honeyspace.gesture.session.AnimationSession_Factory;
import com.honeyspace.gesture.session.AnimationSession_MembersInjector;
import com.honeyspace.gesture.usecase.TaskListUseCase;
import com.honeyspace.gesture.usecase.TopTaskUseCase;
import com.honeyspace.recents.OverviewEventHandler;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.HoneyFactory;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.NavigationModeSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.HoneySpaceDataSource;
import com.honeyspace.sdk.database.PostPositionDataSource;
import com.honeyspace.sdk.database.SpaceDataExtractor;
import com.honeyspace.sdk.quickoption.DeepShortcut;
import com.honeyspace.sdk.quickoption.QuickOptionUtil;
import com.honeyspace.sdk.source.AppTimerDataSource;
import com.honeyspace.sdk.source.BadgeDataSource;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.ExternalMethodEventSource;
import com.honeyspace.sdk.source.GamePackageSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.HoneySpacePackageSource;
import com.honeyspace.sdk.source.InstallSessionSource;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.sdk.source.OverviewEventSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.RecentTaskDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.systemui.SystemUiProxy;
import com.honeyspace.sdk.transition.ShellTransitions;
import com.honeyspace.search.ui.honeypot.presentation.content.ContentsViewModel;
import com.honeyspace.search.ui.honeypot.presentation.input.InputViewModel;
import com.honeyspace.transition.ShellTransitionManager;
import com.honeyspace.transition.ShellTransitionManager_Factory;
import com.honeyspace.transition.ShellTransitionManager_MembersInjector;
import com.honeyspace.transition.anim.ContentsAnimator;
import com.honeyspace.transition.anim.WallpaperAnimator;
import com.honeyspace.ui.common.InstallSessionHelper;
import com.honeyspace.ui.common.LocatedAppBouncing;
import com.honeyspace.ui.common.QuickOptionUtilImpl;
import com.honeyspace.ui.common.SPayHandler;
import com.honeyspace.ui.common.data.SharedDataConstants;
import com.honeyspace.ui.common.dex.CombinedDexInfo;
import com.honeyspace.ui.common.drag.ClipDataHelper;
import com.honeyspace.ui.common.drag.PinItemRequestHolder;
import com.honeyspace.ui.common.dump.GoogleApprovalDump;
import com.honeyspace.ui.common.entity.HoneySpaceUIComponent_MembersInjector;
import com.honeyspace.ui.common.entity.HoneyViewModelFactory;
import com.honeyspace.ui.common.entity.HoneyViewModelStoreOwner;
import com.honeyspace.ui.common.entity.ViewModelOwnerHoneySpace_MembersInjector;
import com.honeyspace.ui.common.folderlock.LockOperator;
import com.honeyspace.ui.common.intelligentPlatform.IntelligentPlatformManager;
import com.honeyspace.ui.common.intelligentPlatform.SmartSuggestionsHelper;
import com.honeyspace.ui.common.minusonepage.MinusOnePageUtils;
import com.honeyspace.ui.common.model.AppItemCreator;
import com.honeyspace.ui.common.model.AppItemCreator_Factory;
import com.honeyspace.ui.common.model.ChangeMessage;
import com.honeyspace.ui.common.model.ContainerDataRetriever;
import com.honeyspace.ui.common.model.FolderStyle;
import com.honeyspace.ui.common.model.HiddenEventOperator;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.honeyspace.ui.common.model.PackageEventOperator;
import com.honeyspace.ui.common.model.StatusLoggingHelper;
import com.honeyspace.ui.common.model.WorkProfileStringCache;
import com.honeyspace.ui.common.pagereorder.PageReorder;
import com.honeyspace.ui.common.pai.AutoInstallsLayout;
import com.honeyspace.ui.common.pai.PAILayout;
import com.honeyspace.ui.common.parser.DataParser;
import com.honeyspace.ui.common.quickoption.DeepShortcutImpl;
import com.honeyspace.ui.common.quickoption.DeepShortcutImpl_Factory;
import com.honeyspace.ui.common.quickoption.NotificationManager;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository;
import com.honeyspace.ui.common.taskbar.DockedTaskbarAnimationHelper;
import com.honeyspace.ui.common.taskbar.HotseatAndTaskbarSALoggingHelper;
import com.honeyspace.ui.common.taskbar.TaskbarControllerImpl;
import com.honeyspace.ui.common.taskbar.TaskbarControllerImpl_Factory;
import com.honeyspace.ui.common.taskbar.TaskbarInsetController;
import com.honeyspace.ui.common.taskbar.TaskbarVisibilityController;
import com.honeyspace.ui.common.tips.TaskbarRecentTips;
import com.honeyspace.ui.common.tips.TaskbarStashTips;
import com.honeyspace.ui.common.tips.TaskbarTips;
import com.honeyspace.ui.common.tips.TaskbarTips_Factory;
import com.honeyspace.ui.common.tss.TrueSingleSkuOperator;
import com.honeyspace.ui.common.util.AudioManagerUtil;
import com.honeyspace.ui.common.util.BadgeInfoUpdater;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.common.util.VibratorUtil;
import com.honeyspace.ui.common.widget.BadgeIconProviderUtils;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostHolder;
import com.honeyspace.ui.common.widget.ResizableFrameHolder;
import com.honeyspace.ui.common.widget.ResizableFrameHolder_Factory;
import com.honeyspace.ui.common.widget.SamsungWidgetSupportedSpans;
import com.honeyspace.ui.common.widget.WidgetFocusOutlineHolder;
import com.honeyspace.ui.common.widget.WidgetSizeUtil;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistSharedViewModel;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.AppscreenViewModel;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.ScreenGridViewModel;
import com.honeyspace.ui.honeypots.appspicker.viewmodel.AppsPickerViewModel;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderSharedViewModel;
import com.honeyspace.ui.honeypots.folder.viewmodel.FolderViewModel;
import com.honeyspace.ui.honeypots.folder.viewmodel.SpaceSharedViewModel;
import com.honeyspace.ui.honeypots.history.viewmodel.HistoryViewModel;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomeGridViewModel;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomescreenViewModel;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatSharedViewModel;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import com.honeyspace.ui.honeypots.overlayapps.viewmodel.OverlayAppsViewModel;
import com.honeyspace.ui.honeypots.recentscreen.viewmodel.RecentscreenViewModel;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetSharedViewModel;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import com.honeyspace.ui.honeypots.suggestedapps.viewmodel.SuggestedAppsViewModel;
import com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel;
import com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel;
import com.honeyspace.ui.honeypots.taskswitcher.viewmodel.TaskSwitcherViewModel;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListSpaceViewModel;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceSharedViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceSpaceSharedViewModel;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.ItemFactory;
import com.samsung.app.honeyspace.edge.appsedge.ui.folder.viewmodel.AppsEdgeFolderViewModel;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import com.samsung.app.honeyspace.edge.appsedge.ui.setting.viewmodel.AvailableListViewModel;
import com.samsung.app.honeyspace.edge.fromrecent.viewmodel.FromRecentViewModel;
import dagger.hilt.android.internal.managers.ActivityRetainedComponentManager_LifecycleModule_ProvideActivityRetainedLifecycleFactory;
import dagger.hilt.android.internal.modules.ApplicationContextModule_ProvideContextFactory;
import dagger.hilt.internal.GeneratedComponent;
import f9.p1;
import f9.u0;
import h8.a1;
import h8.a2;
import h8.b1;
import h8.b2;
import h8.c1;
import h8.c2;
import h8.d1;
import h8.d2;
import h8.e1;
import h8.e2;
import h8.g1;
import h8.g2;
import h8.g3;
import h8.h1;
import h8.h2;
import h8.i1;
import h8.i2;
import h8.j1;
import h8.k1;
import h8.k2;
import h8.l1;
import h8.m1;
import h8.n2;
import h8.o1;
import h8.o2;
import h8.q0;
import h8.r1;
import h8.s0;
import h8.s1;
import h8.t0;
import h8.t1;
import h8.u1;
import h8.v1;
import h8.w0;
import h8.w1;
import h8.x0;
import h8.x1;
import h8.y0;
import h8.y2;
import h8.z0;
import h8.z1;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.ExecutorCoroutineDispatcher;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;
import ue.v0;
import xd.f1;

/* JADX INFO: loaded from: classes2.dex */
public final class j implements Provider {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f12287a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final t f12288b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f12289c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final GeneratedComponent f12290d;

    public /* synthetic */ j(t tVar, GeneratedComponent generatedComponent, int i6, int i10) {
        this.f12287a = i10;
        this.f12288b = tVar;
        this.f12290d = generatedComponent;
        this.f12289c = i6;
    }

    public final Object a() {
        t tVar = this.f12288b;
        GeneratedComponent generatedComponent = this.f12290d;
        int i6 = this.f12289c;
        switch (i6) {
            case 100:
                q qVar = (q) generatedComponent;
                return ta.g.o(qVar.f12345c, ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), qVar.f12337a);
            case 101:
                return HoneySpaceCoroutineModule_ProvideDBDispatcherFactory.provideDBDispatcher(((q) generatedComponent).f12341b);
            case 102:
                q qVar2 = (q) generatedComponent;
                return new OpenMarketCustomizationOperator(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) qVar2.H0.get(), (HoneySharedData) qVar2.O0.get(), (HoneySystemSource) tVar.E.get(), (BroadcastDispatcher) tVar.A.get());
            case 103:
                return new CoverSyncHelper((CommonSettingsDataSource) tVar.f12542x.get(), (DeviceStatusSource) tVar.w.get());
            case 104:
                return new HoneyViewModelStoreOwner();
            case 105:
                return new l8.a();
            case 106:
                return HoneySpaceCoroutineModule_ProvideHoneySpaceSingleDispatcherFactory.provideHoneySpaceSingleDispatcher(((q) generatedComponent).f12341b);
            case 107:
                return HoneySpaceCoroutineModule_ProvideInflateDispatcherFactory.provideInflateDispatcher(((q) generatedComponent).f12341b);
            case 108:
                q qVar3 = (q) generatedComponent;
                return new QuickOptionUtilImpl((DisableCandidateAppCache) tVar.B0.get(), (HoneySharedData) qVar3.O0.get(), (HoneyScreenManager) qVar3.P0.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), (BackgroundUtils) tVar.f12454a0.get(), (ShortcutDataSource) tVar.D.get(), (DeepShortcut) qVar3.h1.get(), (NotificationManager) tVar.E1.get(), (CoroutineScope) qVar3.H0.get(), ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CommonSettingsDataSource) tVar.f12542x.get(), (SALogging) tVar.f12462c0.get());
            case 109:
                q qVar4 = (q) generatedComponent;
                DeepShortcutImpl deepShortcutImplNewInstance = DeepShortcutImpl_Factory.newInstance(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (HoneySharedData) qVar4.O0.get(), (ShortcutDataSource) tVar.D.get(), (HoneySystemSource) tVar.E.get(), (HoneyDataSource) qVar4.W0.get(), (CoroutineScope) qVar4.H0.get(), (SALogging) tVar.f12462c0.get());
                q.v0(qVar4, deepShortcutImplNewInstance);
                return deepShortcutImplNewInstance;
            case 110:
                q qVar5 = (q) generatedComponent;
                return new ClipDataHelper(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (ShortcutDataSource) tVar.D.get(), (HoneyDataSource) qVar5.W0.get(), (PinItemRequestHolder) qVar5.f12358f1.get());
            case 111:
                return new PinItemRequestHolder();
            case 112:
                return new FolderStyle(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
            case 113:
                q qVar6 = (q) generatedComponent;
                vf.f fVarL = ta.g.l((DataParser) qVar6.Z0.get(), q.S0(qVar6), (SpaceDataExtractor) qVar6.f12387l1.get(), (GoogleApprovalDump) qVar6.f12392m1.get(), (HoneyAppWidgetHostHolder) qVar6.f12397n1.get());
                q.w0(qVar6, fVarL);
                return fVarL;
            case 114:
                q qVar7 = (q) generatedComponent;
                return new r2(qVar7.f12337a, (SpaceDB) qVar7.T0.get(), (HoneyDataSource) qVar7.W0.get(), CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(tVar.f12461c));
            case 115:
                return new GoogleApprovalDump(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (HoneySystemSource) tVar.E.get());
            case 116:
                q qVar8 = (q) generatedComponent;
                return new HoneyAppWidgetHostHolder((Context) tVar.f12550z1.get(), (CoroutineScope) qVar8.H0.get(), q.U0(qVar8), qVar8.f12349d, (CoverSyncHelper) qVar8.Y0.get(), (DeviceStatusSource) tVar.w.get(), (HoneySystemSource) tVar.E.get());
            case 117:
                q qVar9 = (q) generatedComponent;
                wf.f fVarM = ta.g.m((DataParser) qVar9.Z0.get(), q.S0(qVar9), (SpaceDataExtractor) qVar9.f12387l1.get(), (GoogleApprovalDump) qVar9.f12392m1.get(), (HoneyAppWidgetHostHolder) qVar9.f12397n1.get());
                q.z0(qVar9, fVarM);
                return fVarM;
            case 118:
                q qVar10 = (q) generatedComponent;
                xf.p pVarN = ta.g.n((DataParser) qVar10.Z0.get(), q.S0(qVar10), (SpaceDataExtractor) qVar10.f12387l1.get(), (GoogleApprovalDump) qVar10.f12392m1.get(), (HoneyAppWidgetHostHolder) qVar10.f12397n1.get());
                q.C0(qVar10, pVarN);
                return pVarN;
            case 119:
                return new h8.c();
            case 120:
                com.honeyspace.core.repository.k0 k0VarA = ta.g.a();
                q.A0((q) generatedComponent, k0VarA);
                return k0VarA;
            case 121:
                q qVar11 = (q) generatedComponent;
                return new SPayHandler(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) qVar11.H0.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c), (HoneyScreenManager) qVar11.P0.get());
            case 122:
                q qVar12 = (q) generatedComponent;
                return new r0(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) qVar12.H0.get(), (com.honeyspace.core.repository.t) qVar12.f12445y1.get(), (HoneyDataSource) qVar12.W0.get(), (q1) tVar.Q.get(), (GamePackageSource) tVar.F1.get(), (GlobalSettingsDataSource) tVar.f12522r.get());
            case 123:
                q qVar13 = (q) generatedComponent;
                return new com.honeyspace.core.repository.t(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) qVar13.H0.get(), (HoneySharedData) qVar13.O0.get(), (HoneyDataSource) qVar13.W0.get(), (ClassicDexModeHelper) tVar.f12487i0.get(), (GamePackageSource) tVar.F1.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), (HoneySystemSource) tVar.E.get());
            case 124:
                return new l8.h();
            case 125:
                q qVar14 = (q) generatedComponent;
                TaskbarControllerImpl taskbarControllerImplNewInstance = TaskbarControllerImpl_Factory.newInstance(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) qVar14.H0.get(), CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar.f12461c), (ExecutorCoroutineDispatcher) qVar14.f12351d1.get(), (HoneyFactory) qVar14.f12343b1.get(), (HoneyDataSource) qVar14.W0.get(), (HoneyGeneratedComponentManager) tVar.f12537v.get(), (TaskbarInsetController) qVar14.C1.get(), (TaskbarVisibilityController) qVar14.E1.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), (CombinedDexInfo) qVar14.D1.get(), (ClassicDexModeHelper) tVar.f12487i0.get(), (OverviewEventSource) tVar.T.get(), (CoverSyncHelper) qVar14.Y0.get(), (HoneySharedData) qVar14.O0.get(), (HoneySystemController) qVar14.R0.get(), (TaskbarStashTips) qVar14.F1.get(), (TaskbarUtil) qVar14.B1.get(), (BroadcastDispatcher) tVar.A.get(), (HoneySystemSource) tVar.E.get(), (HotseatAndTaskbarSALoggingHelper) qVar14.G1.get());
                q.G0(qVar14, taskbarControllerImplNewInstance);
                return taskbarControllerImplNewInstance;
            case 126:
                q qVar15 = (q) generatedComponent;
                return new TaskbarInsetController((CoroutineScope) qVar15.H0.get(), CoroutineModule_ProvideMainImmediateDispatcherFactory.provideMainImmediateDispatcher(tVar.f12461c), (GlobalSettingsDataSource) tVar.f12522r.get(), (HoneySharedData) qVar15.O0.get(), (NavigationSizeSource) tVar.L1.get(), (TaskbarUtil) qVar15.B1.get());
            case 127:
                return new TaskbarUtil((CoroutineScope) ((q) generatedComponent).H0.get(), (GlobalSettingsDataSource) tVar.f12522r.get());
            case 128:
                q qVar16 = (q) generatedComponent;
                return new TaskbarVisibilityController((CoroutineScope) qVar16.H0.get(), (ExecutorCoroutineDispatcher) qVar16.f12351d1.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), (DeviceStatusSource) tVar.w.get(), (HoneySystemController) qVar16.R0.get(), (HoneySharedData) qVar16.O0.get(), (CombinedDexInfo) qVar16.D1.get());
            case 129:
                q qVar17 = (q) generatedComponent;
                return new CombinedDexInfo(qVar17.f12337a, (HoneySharedData) qVar17.O0.get(), (CoroutineScope) qVar17.H0.get(), (DisplayHelper) tVar.f12518q.get());
            case 130:
                return new TaskbarStashTips(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (TaskbarUtil) ((q) generatedComponent).B1.get(), (NavigationSizeSource) tVar.L1.get());
            case 131:
                q qVar18 = (q) generatedComponent;
                return new HotseatAndTaskbarSALoggingHelper(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) qVar18.H0.get(), CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(tVar.f12461c), (SALogging) tVar.f12462c0.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), (HoneySharedData) qVar18.O0.get(), (NavigationModeSource) tVar.f12483h0.get());
            case 132:
                q qVar19 = (q) generatedComponent;
                return new WhiteBgColorUpdater((CoroutineScope) qVar19.H0.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), (WhiteBgColorChanger) qVar19.I1.get());
            case 133:
                return new WhiteBgColorChanger(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (OpenThemeDataSource) tVar.f12548z.get());
            case 134:
                return new SupportedGridStyle(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoverSyncHelper) ((q) generatedComponent).Y0.get(), (DeviceStatusSource) tVar.w.get());
            case 135:
                ResizableFrameHolder resizableFrameHolderNewInstance = ResizableFrameHolder_Factory.newInstance((Context) tVar.f12550z1.get(), (CommonSettingsDataSource) tVar.f12542x.get());
                q.D0((q) generatedComponent, resizableFrameHolderNewInstance);
                return resizableFrameHolderNewInstance;
            case 136:
                q qVar20 = (q) generatedComponent;
                return new WidgetSizeUtil((HoneySharedData) qVar20.O0.get(), qVar20.f12349d, (CoverSyncHelper) qVar20.Y0.get(), (DeviceStatusSource) tVar.w.get(), (ContainerDataRetriever) qVar20.L1.get(), (SupportedGridStyle) qVar20.K1.get());
            case 137:
                q qVar21 = (q) generatedComponent;
                return new ContainerDataRetriever((HoneyDataSource) qVar21.W0.get(), qVar21.f12337a, (CoverSyncHelper) qVar21.Y0.get());
            case 138:
                TaskbarTips taskbarTipsNewInstance = TaskbarTips_Factory.newInstance(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
                q.H0((q) generatedComponent, taskbarTipsNewInstance);
                return taskbarTipsNewInstance;
            case 139:
                return new TaskbarRecentTips(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
            case 140:
                return new BadgeInfoUpdater((CoroutineScope) ((q) generatedComponent).H0.get(), CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar.f12461c), tVar.f12522r);
            case 141:
                return new HoneyViewModelFactory(q.o0((q) generatedComponent));
            case 142:
                ApplistSharedViewModel applistSharedViewModelB = ta.g.b();
                q.q0((q) generatedComponent, applistSharedViewModelB);
                return applistSharedViewModelB;
            case 143:
                q qVar22 = (q) generatedComponent;
                ApplistViewModel applistViewModelC = ta.g.c(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (ia.a) qVar22.V1.get(), q.I0(qVar22), qVar22.f12349d, (IconItemDataCreator) tVar.P0.get(), (HoneyDataSource) qVar22.W0.get(), (HoneySharedData) qVar22.O0.get(), (HoneyScreenManager) qVar22.P0.get(), (ApplistPostPositionOperator) tVar.C1.get(), (DeviceStatusSource) tVar.w.get(), (HoneySpacePackageSource) qVar22.f12448z1.get(), (CoverSyncHelper) qVar22.Y0.get(), qVar22.f12337a, (GlobalSettingsDataSource) tVar.f12522r.get(), (StatusLoggingHelper) qVar22.W1.get(), (GamePackageSource) tVar.F1.get(), (HoneySystemController) qVar22.R0.get(), (HoneySystemSource) tVar.E.get());
                q.r0(qVar22, applistViewModelC);
                return applistViewModelC;
            case 144:
                q qVar23 = (q) generatedComponent;
                return new fa.q(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (HoneySystemSource) tVar.E.get(), (HoneyDataSource) qVar23.W0.get(), (IconItemDataCreator) tVar.P0.get(), (HoneySpacePackageSource) qVar23.f12448z1.get(), (AppItemCreator) qVar23.S1.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c), CoroutineModule_ProvideMainImmediateDispatcherFactory.provideMainImmediateDispatcher(tVar.f12461c), (HiddenEventOperator) qVar23.T1.get(), (CoverSyncHelper) qVar23.Y0.get(), (ApplistPostPositionOperator) tVar.C1.get(), (ChangeMessage) qVar23.U1.get(), qVar23.f12337a, (AppTimerDataSource) tVar.G1.get());
            case 145:
                AppItemCreator appItemCreatorNewInstance = AppItemCreator_Factory.newInstance();
                q.p0((q) generatedComponent, appItemCreatorNewInstance);
                return appItemCreatorNewInstance;
            case 146:
                q qVar24 = (q) generatedComponent;
                return new HiddenEventOperator((HoneyDataSource) qVar24.W0.get(), (HoneySpacePackageSource) qVar24.f12448z1.get(), (AppItemCreator) qVar24.S1.get(), (CoverSyncHelper) qVar24.Y0.get());
            case 147:
                q qVar25 = (q) generatedComponent;
                return new ChangeMessage(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), qVar25.f12337a, (ContainerDataRetriever) qVar25.L1.get());
            case 148:
                q qVar26 = (q) generatedComponent;
                return new StatusLoggingHelper((HoneyDataSource) qVar26.W0.get(), qVar26.f12337a);
            case 149:
                q qVar27 = (q) generatedComponent;
                return new AppsEdgeFolderViewModel(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), qVar27.f12349d, (aj.n) qVar27.Y1.get(), (HoneyScreenManager) qVar27.P0.get(), (FolderStyle) qVar27.f12377j1.get(), q.M0(qVar27), (GlobalSettingsDataSource) tVar.f12522r.get(), (ShortcutDataSource) tVar.D.get(), (HoneyDataSource) qVar27.W0.get(), (BackgroundUtils) tVar.f12454a0.get(), (HoneySharedData) qVar27.O0.get(), (HoneySystemSource) tVar.E.get(), (li.a) tVar.R1.get(), (HoneySharedData) qVar27.O0.get(), CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(tVar.f12461c), (BroadcastDispatcher) tVar.A.get(), (DeviceStatusSource) tVar.w.get(), (CoverSyncHelper) qVar27.Y0.get(), (ClipDataHelper) qVar27.f12363g1.get(), qVar27.f12337a, q.T0(qVar27), (AppItemCreator) qVar27.S1.get(), (CombinedDexInfo) qVar27.D1.get(), (CommonSettingsDataSource) tVar.f12542x.get(), (HoneyActionController) qVar27.f12347c1.get(), (HoneySystemController) qVar27.R0.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c), q.m0(qVar27));
            case 150:
                return new aj.n((HoneySystemSource) tVar.E.get(), (IconItemDataCreator) tVar.P0.get(), (AppItemCreator) ((q) generatedComponent).S1.get(), (BadgeDataSource) tVar.O0.get(), (ti.w) tVar.U0.get(), (ui.b) tVar.M1.get(), new ItemFactory(), CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(tVar.f12461c));
            case 151:
                q qVar28 = (q) generatedComponent;
                AppsEdgeViewModel appsEdgeViewModelI = ta.g.i(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), q.k0(qVar28), (GlobalSettingsDataSource) tVar.f12522r.get(), (wi.a) tVar.W0.get(), (gi.m) tVar.S1.get(), new gi.b(), (gi.a) tVar.Q1.get(), (HoneySharedData) qVar28.O0.get(), (li.a) tVar.R1.get(), (pi.k) tVar.X0.get(), q.J0(qVar28), (HoneySystemSource) tVar.E.get(), CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(tVar.f12461c), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c), (BroadcastDispatcher) tVar.A.get());
                q.s0(qVar28, appsEdgeViewModelI);
                return appsEdgeViewModelI;
            case 152:
                q qVar29 = (q) generatedComponent;
                return new AppsPickerViewModel((HoneyDataSource) qVar29.W0.get(), (HoneySpacePackageSource) qVar29.f12448z1.get(), (HoneySharedData) qVar29.O0.get(), (OpenThemeDataSource) tVar.f12548z.get());
            case 153:
                q qVar30 = (q) generatedComponent;
                AppscreenViewModel appscreenViewModelD = ta.g.d(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (HoneyScreenManager) qVar30.P0.get(), (HoneySharedData) qVar30.O0.get());
                q.t0(qVar30, appscreenViewModelD);
                return appscreenViewModelD;
            case 154:
                return new ta.d(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (SALogging) tVar.f12462c0.get());
            case 155:
                q qVar31 = (q) generatedComponent;
                AvailableListViewModel availableListViewModelJ = ta.g.j(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (lj.a) qVar31.f12356e2.get(), (HoneySharedData) qVar31.O0.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), (IconItemDataCreator) tVar.P0.get());
                q.u0(qVar31, availableListViewModelJ);
                return availableListViewModelJ;
            case 156:
                q qVar32 = (q) generatedComponent;
                return new lj.m(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (AppItemCreator) qVar32.S1.get(), (HoneySpacePackageSource) qVar32.f12448z1.get(), (ti.w) tVar.U0.get(), new ItemFactory(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c), CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(tVar.f12461c), (GlobalSettingsDataSource) tVar.f12522r.get());
            case 157:
                q qVar33 = (q) generatedComponent;
                return new ContentsViewModel(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), q.Q0(qVar33), q.l0(qVar33), (o9.q) tVar.V1.get(), new o9.f(), (f9.f0) tVar.f12546y0.get(), (f9.l0) tVar.f12523r0.get());
            case 158:
                q qVar34 = (q) generatedComponent;
                return new f9.f((CoroutineScope) qVar34.H0.get(), qVar34.f12349d, qVar34.f12337a, (CoverSyncHelper) qVar34.Y0.get(), (f9.s) tVar.T1.get());
            case 159:
                return new o9.n((f9.j) tVar.f12503m0.get(), (f9.y) tVar.f12499l0.get());
            case 160:
                return new o9.h();
            case 161:
                return new o9.m((CoroutineScope) ((q) generatedComponent).H0.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c));
            case 162:
                return new y9.b();
            case 163:
                return new o9.c();
            case 164:
                q qVar35 = (q) generatedComponent;
                return new FolderSharedViewModel(CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c), (HoneySharedData) qVar35.O0.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), qVar35.f12337a, (DeviceStatusSource) tVar.w.get(), qVar35.f12337a, qVar35.f12349d);
            case 165:
                q qVar36 = (q) generatedComponent;
                return new FolderViewModel(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), qVar36.f12349d, (ab.i) qVar36.f12408p2.get(), (HoneyScreenManager) qVar36.P0.get(), (FolderStyle) qVar36.f12377j1.get(), (HoneyActionController) qVar36.f12347c1.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), (ShortcutDataSource) tVar.D.get(), (HoneyDataSource) qVar36.W0.get(), q.M0(qVar36), (BackgroundUtils) tVar.f12454a0.get(), (HoneySharedData) qVar36.O0.get(), (HoneySystemSource) tVar.E.get(), (DeviceStatusSource) tVar.w.get(), (CoverSyncHelper) qVar36.Y0.get(), (ClipDataHelper) qVar36.f12363g1.get(), (ExternalMethodEventSource) tVar.X.get(), (AppItemCreator) qVar36.S1.get(), qVar36.f12337a, q.T0(qVar36), q.m0(qVar36), (CombinedDexInfo) qVar36.D1.get(), (CommonSettingsDataSource) tVar.f12542x.get(), CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar.f12461c), (HoneySystemController) qVar36.R0.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c));
            case 166:
                q qVar37 = (q) generatedComponent;
                return new ab.i((HoneySystemSource) tVar.E.get(), qVar37.f12337a, (HoneyDataSource) qVar37.W0.get(), (HoneySpacePackageSource) qVar37.f12448z1.get(), (BadgeDataSource) tVar.O0.get(), ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (AppItemCreator) qVar37.S1.get(), (ShortcutDataSource) tVar.D.get(), (HiddenEventOperator) qVar37.f12403o2.get(), CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(tVar.f12461c), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c), (CoroutineScope) qVar37.H0.get(), q.T0(qVar37), qVar37.W0(), (AppTimerDataSource) tVar.G1.get());
            case 167:
                q qVar38 = (q) generatedComponent;
                return new HiddenEventOperator((HoneyDataSource) qVar38.W0.get(), (HoneySpacePackageSource) qVar38.f12448z1.get(), (AppItemCreator) qVar38.S1.get(), (CoverSyncHelper) qVar38.Y0.get());
            case 168:
                return new FromRecentViewModel(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (lk.a) ((q) generatedComponent).f12417r2.get(), (gi.a) tVar.Q1.get(), (pi.k) tVar.X0.get());
            case 169:
                q qVar39 = (q) generatedComponent;
                return new lk.t(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (mk.a) tVar.X1.get(), (AppItemCreator) qVar39.S1.get(), (RecentTaskDataSource) tVar.S.get(), (HoneySpacePackageSource) qVar39.f12448z1.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), (mi.e) tVar.N1.get(), (CoroutineScope) qVar39.H0.get(), CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(tVar.f12461c), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c));
            case 170:
                q qVar40 = (q) generatedComponent;
                HistoryViewModel historyViewModelE = ta.g.e(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(tVar.f12461c), CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar.f12461c), (HoneySharedData) qVar40.O0.get(), (mb.a) qVar40.f12427t2.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), (HoneyActionController) qVar40.f12347c1.get(), q.K0(qVar40), qVar40.f12349d, (TaskbarController) qVar40.H1.get(), (RecentTaskDataSource) tVar.S.get());
                q.x0(qVar40, historyViewModelE);
                return historyViewModelE;
            case 171:
                q qVar41 = (q) generatedComponent;
                return new jb.d(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(tVar.f12461c), (IconItemDataCreator) tVar.P0.get(), (HoneyDataSource) qVar41.W0.get(), (CoverSyncHelper) qVar41.Y0.get(), (HoneySpacePackageSource) qVar41.f12448z1.get(), (RecentTaskDataSource) tVar.S.get());
            case 172:
                q qVar42 = (q) generatedComponent;
                HomeGridViewModel homeGridViewModelF = ta.g.f(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (HoneySharedData) qVar42.O0.get(), qVar42.f12349d, (HoneyScreenManager) qVar42.P0.get(), (SupportedGridStyle) qVar42.K1.get(), (SALogging) tVar.f12462c0.get());
                q.y0(qVar42, homeGridViewModelF);
                return homeGridViewModelF;
            case 173:
                q qVar43 = (q) generatedComponent;
                return new HomescreenViewModel(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (HoneySharedData) qVar43.O0.get(), (HoneyScreenManager) qVar43.P0.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), (ClassicDexModeHelper) tVar.f12487i0.get(), qVar43.f12337a);
            case 174:
                return new HotseatSharedViewModel((DeviceStatusSource) tVar.w.get());
            case 175:
                q qVar44 = (q) generatedComponent;
                HotseatViewModel hotseatViewModelG = ta.g.g(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (HoneySystemSource) tVar.E.get(), (ChangeMessage) qVar44.U1.get(), q.L0(qVar44), (gc.a) qVar44.z2.get(), (HoneyDataSource) qVar44.W0.get(), (IconItemDataCreator) tVar.P0.get(), (HoneyActionController) qVar44.f12347c1.get(), qVar44.f12337a, (gc.b) qVar44.A2.get(), q.m0(qVar44), (GlobalSettingsDataSource) tVar.f12522r.get(), (CommonSettingsDataSource) tVar.f12542x.get(), (BroadcastDispatcher) tVar.A.get(), qVar44.f12349d, (HoneySharedData) qVar44.O0.get(), (HoneyScreenManager) qVar44.P0.get(), (cc.f) tVar.Z1.get(), (CombinedDexInfo) qVar44.D1.get(), (ExternalMethodEventSource) tVar.X.get(), (DeviceStatusSource) tVar.w.get(), q.T0(qVar44), (AppItemCreator) qVar44.S1.get(), (SALogging) tVar.f12462c0.get(), (HoneySystemController) qVar44.R0.get(), q.P0(qVar44), (ShortcutDataSource) tVar.D.get(), (HoneySpacePackageSource) qVar44.f12448z1.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c), (TaskbarController) qVar44.H1.get(), (AppTimerDataSource) tVar.G1.get());
                q.B0(qVar44, hotseatViewModelG);
                return hotseatViewModelG;
            case 176:
                q qVar45 = (q) generatedComponent;
                return new dc.m(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (HoneySystemSource) tVar.E.get(), (HoneyDataSource) qVar45.W0.get(), (IconItemDataCreator) tVar.P0.get(), (HoneySpacePackageSource) qVar45.f12448z1.get(), (AppItemCreator) qVar45.S1.get(), (ShortcutDataSource) tVar.D.get(), qVar45.f12337a, qVar45.f12349d, (HiddenEventOperator) qVar45.y2.get(), (CoverSyncHelper) qVar45.Y0.get(), (ChangeMessage) qVar45.U1.get(), (DeviceStatusSource) tVar.w.get(), q.T0(qVar45), qVar45.W0(), (AppTimerDataSource) tVar.G1.get(), (CoroutineScope) qVar45.H0.get(), (HoneySharedData) qVar45.O0.get());
            case 177:
                q qVar46 = (q) generatedComponent;
                return new HiddenEventOperator((HoneyDataSource) qVar46.W0.get(), (HoneySpacePackageSource) qVar46.f12448z1.get(), (AppItemCreator) qVar46.S1.get(), (CoverSyncHelper) qVar46.Y0.get());
            case 178:
                q qVar47 = (q) generatedComponent;
                dc.r rVarK = ta.g.k(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (IconItemDataCreator) tVar.P0.get(), (HoneyDataSource) qVar47.W0.get(), (UserManagerReflection) tVar.Y1.get());
                q.E0(qVar47, rVarK);
                return rVarK;
            case 179:
                q qVar48 = (q) generatedComponent;
                return new InputViewModel(q.R0(qVar48), (o9.n) qVar48.f12368h2.get(), (o9.m) qVar48.f12378j2.get(), (o9.k) tVar.f12456a2.get(), qVar48.f12337a, (u0) tVar.U1.get());
            case GestureMotionDetector.DEGREE_180 /* 180 */:
                q qVar49 = (q) generatedComponent;
                return new l9.b((p1) tVar.f12535u0.get(), (HoneySystemSource) tVar.E.get(), (HoneyDataSource) qVar49.W0.get(), (HoneySharedData) qVar49.O0.get(), qVar49.f12349d, qVar49.f12337a, (f9.f) qVar49.f12364g2.get());
            case 181:
                return new OverlayAppsViewModel(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (BroadcastDispatcher) tVar.A.get(), (HoneySharedData) ((q) generatedComponent).O0.get(), (SALogging) tVar.f12462c0.get(), (GlobalSettingsDataSource) tVar.f12522r.get());
            case 182:
                q qVar50 = (q) generatedComponent;
                return new RecentscreenViewModel(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (uc.a) qVar50.F2.get(), (sf.e) tVar.H0.get(), (sf.f) tVar.f12489i2.get(), (sf.b) tVar.R0.get(), (DeviceStatusSource) tVar.w.get(), (sf.g) tVar.S0.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), (HoneySpaceUtility) tVar.P.get(), qVar50.f12349d, (sf.a) tVar.f12493j2.get(), (TaskChangerRepository) tVar.I0.get());
            case 183:
                return new rc.h(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (OverviewEventHandler) tVar.f12484h2.get(), (CoroutineScope) ((q) generatedComponent).H0.get(), (HoneySystemSource) tVar.E.get());
            case 184:
                q qVar51 = (q) generatedComponent;
                RunningTaskViewModel runningTaskViewModelH = ta.g.h(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (gc.b) qVar51.A2.get(), (gc.a) qVar51.z2.get(), (HoneyActionController) qVar51.f12347c1.get(), (HoneySharedData) qVar51.O0.get(), (BadgeDataSource) tVar.O0.get(), (cc.f) tVar.Z1.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), (CombinedDexInfo) qVar51.D1.get(), (SALogging) tVar.f12462c0.get(), q.P0(qVar51), (QuickOptionUtil) qVar51.f12372i1.get(), q.N0(qVar51), (UserManagerReflection) tVar.Y1.get());
                q.F0(qVar51, runningTaskViewModelH);
                return runningTaskViewModelH;
            case 185:
                q qVar52 = (q) generatedComponent;
                return new ScreenGridViewModel(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (HoneySharedData) qVar52.O0.get(), (HoneyScreenManager) qVar52.P0.get(), (DeviceStatusSource) tVar.w.get(), (CoverSyncHelper) qVar52.Y0.get(), qVar52.f12349d, (SALogging) tVar.f12462c0.get());
            case 186:
                return new SpaceSharedViewModel();
            case 187:
                return new StackedWidgetSharedViewModel();
            case 188:
                q qVar53 = (q) generatedComponent;
                return new StackedWidgetViewModel(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (dd.a) qVar53.L2.get(), (HoneyScreenManager) qVar53.P0.get(), (WidgetSizeUtil) qVar53.M1.get(), q.O0(qVar53), (SmartSuggestionsHelper) qVar53.M2.get(), (SALogging) tVar.f12462c0.get());
            case 189:
                return new ad.e((HoneyDataSource) ((q) generatedComponent).W0.get(), (HoneySystemSource) tVar.E.get());
            case 190:
                return new SmartSuggestionsHelper(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
            case 191:
                q qVar54 = (q) generatedComponent;
                return new SuggestedAppsViewModel(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (pd.a) qVar54.Q2.get(), (HoneySystemController) qVar54.R0.get(), (HoneyScreenManager) qVar54.P0.get(), (HoneySharedData) qVar54.O0.get(), (sf.f) tVar.f12489i2.get(), (sf.b) tVar.R0.get(), (sf.g) tVar.S0.get());
            case 192:
                q qVar55 = (q) generatedComponent;
                return new jd.i(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (RecentTaskDataSource) tVar.S.get(), (HoneySystemSource) tVar.E.get(), (IconItemDataCreator) tVar.P0.get(), (CoroutineScope) qVar55.H0.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c), (kd.d) qVar55.P2.get());
            case 193:
                q qVar56 = (q) generatedComponent;
                return new kd.d(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) qVar56.H0.get(), (md.v) qVar56.O2.get(), (HoneyDataSource) qVar56.W0.get());
            case 194:
                return new md.v((IconItemDataCreator) tVar.P0.get(), (HoneySystemSource) tVar.E.get());
            case 195:
                q qVar57 = (q) generatedComponent;
                return new TaskListViewModel((fe.d) qVar57.S2.get(), (sf.b) tVar.R0.get(), (v0) tVar.f12501l2.get(), (v0) tVar.f12505m2.get(), (HoneySystemController) qVar57.R0.get(), ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (SystemUiProxy) tVar.I1.get(), (HoneySharedData) qVar57.O0.get(), (HoneyScreenManager) qVar57.P0.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c), CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar.f12461c), (OverviewEventHandler) tVar.f12484h2.get(), (sf.g) tVar.S0.get(), qVar57.f12349d);
            case 196:
                return new ce.l(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c), (g5.d) tVar.R.get());
            case 197:
                return new TaskSwitcherViewModel((ze.a) ((q) generatedComponent).U2.get());
            case 198:
                return new we.c(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
            case 199:
                q qVar58 = (q) generatedComponent;
                return new TaskViewModel(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (fe.c) qVar58.W2.get(), (fe.a) tVar.f12509n2.get(), (HoneySystemController) qVar58.R0.get(), CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar.f12461c), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c), (CoroutineDispatcher) tVar.f12466d0.get(), (sf.b) tVar.R0.get(), (OverviewEventHandler) tVar.f12484h2.get(), (HoneySharedData) qVar58.O0.get(), (HoneyScreenManager) qVar58.P0.get(), (RecentStyler) tVar.K0.get());
            default:
                throw new AssertionError(i6);
        }
    }

    public final Object b() {
        t tVar = this.f12288b;
        GeneratedComponent generatedComponent = this.f12290d;
        int i6 = this.f12289c;
        switch (i6) {
            case 200:
                return new ce.j(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c), (HoneySystemSource) tVar.E.get(), (RecentStyler) tVar.K0.get());
            case HttpStatusCodes.STATUS_CODE_CREATED /* 201 */:
                q qVar = (q) generatedComponent;
                TaskbarViewModel taskbarViewModel = new TaskbarViewModel(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (HoneySharedData) qVar.O0.get(), (GlobalSettingsDataSource) tVar.f12522r.get(), (CombinedDexInfo) qVar.D1.get(), (TaskbarController) qVar.H1.get(), (SALogging) tVar.f12462c0.get(), (BroadcastDispatcher) tVar.A.get(), (TaskbarUtil) qVar.B1.get(), qVar.f12349d);
                HoneySpaceInfo honeySpaceInfo = qVar.f12337a;
                taskbarViewModel.honeySpaceInfo = honeySpaceInfo;
                taskbarViewModel.spaceInfo = honeySpaceInfo;
                taskbarViewModel.honeySystemController = (HoneySystemController) qVar.R0.get();
                return taskbarViewModel;
            case HttpStatusCodes.STATUS_CODE_ACCEPTED /* 202 */:
                q qVar2 = (q) generatedComponent;
                return new WidgetExpandViewModel(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), qVar2.f12349d, (WidgetSizeUtil) qVar2.M1.get(), new SamsungWidgetSupportedSpans(), (CoverSyncHelper) qVar2.Y0.get(), (BadgeIconProviderUtils) qVar2.Z2.get());
            case 203:
                return new BadgeIconProviderUtils(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
            case HttpStatusCodes.STATUS_CODE_NO_CONTENT /* 204 */:
                return new WidgetListSpaceViewModel();
            case 205:
                q qVar3 = (q) generatedComponent;
                return new WidgetListViewModel(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (ff.e) qVar3.c3.get(), (HoneyScreenManager) qVar3.P0.get(), (OpenThemeDataSource) tVar.f12548z.get(), (HoneySharedData) qVar3.O0.get(), qVar3.f12337a, (DeviceStatusSource) tVar.w.get());
            case 206:
                q qVar4 = (q) generatedComponent;
                df.f fVar = new df.f((HoneySystemSource) tVar.E.get(), (HoneyDataSource) qVar4.W0.get(), ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) qVar4.H0.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c), qVar4.f12349d, qVar4.f12337a, tVar.widgetProviderUtils());
                qVar4.getClass();
                fVar.oneUiSpanSupporter = new SamsungWidgetSupportedSpans();
                return fVar;
            case 207:
                q qVar5 = (q) generatedComponent;
                WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel = new WorkspaceFastRecyclerViewModel(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (mf.b) qVar5.f12365g3.get(), qVar5.f12349d, (CoverSyncHelper) qVar5.Y0.get(), (DeviceStatusSource) tVar.w.get(), (HoneyScreenManager) qVar5.P0.get());
                workspaceFastRecyclerViewModel.payHandler = (SPayHandler) qVar5.f12442x1.get();
                workspaceFastRecyclerViewModel.saLoggingHelper = (pf.k) qVar5.f12369h3.get();
                return workspaceFastRecyclerViewModel;
            case 208:
                q qVar6 = (q) generatedComponent;
                HoneySpaceInfo honeySpaceInfo2 = qVar6.f12337a;
                lf.a0 a0Var = (lf.a0) qVar6.e3.get();
                HoneySystemSource honeySystemSource = (HoneySystemSource) tVar.E.get();
                HoneyDataSource honeyDataSource = (HoneyDataSource) qVar6.W0.get();
                IconItemDataCreator iconItemDataCreator = (IconItemDataCreator) tVar.P0.get();
                HoneySpacePackageSource honeySpacePackageSource = (HoneySpacePackageSource) qVar6.f12448z1.get();
                AppItemCreator appItemCreator = (AppItemCreator) qVar6.S1.get();
                CoroutineModule coroutineModule = tVar.f12461c;
                return new jf.q(honeySpaceInfo2, a0Var, honeySystemSource, honeyDataSource, iconItemDataCreator, honeySpacePackageSource, appItemCreator, CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(coroutineModule), ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), CoroutineModule_ProvideMainImmediateDispatcherFactory.provideMainImmediateDispatcher(coroutineModule), qVar6.f12349d, (ShortcutDataSource) tVar.D.get(), (ContainerDataRetriever) qVar6.L1.get(), (HoneyAppWidgetHostHolder) qVar6.f12397n1.get(), qVar6.W0(), (DeviceStatusSource) tVar.w.get(), (PostPositionDataSource) tVar.W.get(), (WorkspacePostPositionOperator) tVar.B1.get(), (HiddenEventOperator) qVar6.f12360f3.get(), (CoverSyncHelper) qVar6.Y0.get(), (ChangeMessage) qVar6.U1.get(), q.T0(qVar6), (AppTimerDataSource) tVar.G1.get(), (InstallSessionHelper) tVar.A0.get(), (CoroutineScope) qVar6.H0.get());
            case 209:
                return new lf.a0(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (HoneyDataSource) ((q) generatedComponent).W0.get(), (IconItemDataCreator) tVar.P0.get(), (WorkProfileStringCache) tVar.f12513o2.get());
            case 210:
                q qVar7 = (q) generatedComponent;
                return new HiddenEventOperator((HoneyDataSource) qVar7.W0.get(), (HoneySpacePackageSource) qVar7.f12448z1.get(), (AppItemCreator) qVar7.S1.get(), (CoverSyncHelper) qVar7.Y0.get());
            case 211:
                q qVar8 = (q) generatedComponent;
                return new pf.k(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) qVar8.H0.get(), (CommonSettingsDataSource) tVar.f12542x.get(), (DeviceStatusSource) tVar.w.get(), qVar8.f12349d, (SALogging) tVar.f12462c0.get(), (StatusLoggingHelper) qVar8.W1.get());
            case 212:
                return new WorkspaceSharedViewModel((DeviceStatusSource) tVar.w.get());
            case 213:
                return new WorkspaceSpaceSharedViewModel();
            case 214:
                q qVar9 = (q) generatedComponent;
                Context contextProvideContext = ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a);
                lf.a0 a0Var2 = (lf.a0) qVar9.e3.get();
                HoneySystemSource honeySystemSource2 = (HoneySystemSource) tVar.E.get();
                mf.b bVar = (mf.b) qVar9.f12365g3.get();
                qVar9.getClass();
                t tVar2 = qVar9.f12357f;
                Context contextProvideContext2 = ApplicationContextModule_ProvideContextFactory.provideContext(tVar2.f12453a);
                HoneySystemSource honeySystemSource3 = (HoneySystemSource) tVar2.E.get();
                HoneySpacePackageSource honeySpacePackageSource2 = (HoneySpacePackageSource) qVar9.f12448z1.get();
                BadgeDataSource badgeDataSource = (BadgeDataSource) tVar2.O0.get();
                AppTimerDataSource appTimerDataSource = (AppTimerDataSource) tVar2.G1.get();
                CoroutineModule coroutineModule2 = tVar2.f12461c;
                PackageEventOperator packageEventOperator = new PackageEventOperator(contextProvideContext2, honeySystemSource3, honeySpacePackageSource2, badgeDataSource, appTimerDataSource, CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(coroutineModule2), (CoroutineScope) qVar9.H0.get(), (ShortcutDataSource) tVar2.D.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(coroutineModule2), (GlobalSettingsDataSource) tVar2.f12522r.get(), (HoneyDataSource) qVar9.W0.get(), qVar9.f12337a);
                BroadcastDispatcher broadcastDispatcher = (BroadcastDispatcher) tVar.A.get();
                CoroutineModule coroutineModule3 = tVar.f12461c;
                WorkspaceViewModel workspaceViewModel = new WorkspaceViewModel(contextProvideContext, a0Var2, honeySystemSource2, bVar, packageEventOperator, broadcastDispatcher, CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(coroutineModule3), CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(coroutineModule3), (HoneySharedData) qVar9.O0.get(), qVar9.f12337a, (ContainerDataRetriever) qVar9.L1.get(), qVar9.f12349d, (CommonSettingsDataSource) tVar.f12542x.get(), (IconItemDataCreator) tVar.P0.get(), (HoneyDataSource) qVar9.W0.get(), (HoneyAppWidgetHostHolder) qVar9.f12397n1.get(), (WorkspacePostPositionOperator) tVar.B1.get(), (PostPositionDataSource) tVar.W.get(), (ShortcutDataSource) tVar.D.get(), (HoneyScreenManager) qVar9.P0.get(), (ExternalMethodEventSource) tVar.X.get(), (MinusOnePageUtils) tVar.N0.get(), (AppItemCreator) qVar9.S1.get(), (DeviceStatusSource) tVar.w.get(), (ResizableFrameHolder) qVar9.N1.get(), (HoneySpacePackageSource) qVar9.f12448z1.get(), (CoverSyncHelper) qVar9.Y0.get(), (HoneySystemController) qVar9.R0.get(), (InstallSessionSource) tVar.J1.get(), q.T0(qVar9), (WidgetSizeUtil) qVar9.M1.get(), (SALogging) tVar.f12462c0.get(), q.m0(qVar9), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(coroutineModule3), (GamePackageSource) tVar.F1.get(), (AppTimerDataSource) tVar.G1.get());
                workspaceViewModel.globalSettingsDataSource = (GlobalSettingsDataSource) qVar9.f12357f.f12522r.get();
                workspaceViewModel.folderStyle = (FolderStyle) qVar9.f12377j1.get();
                workspaceViewModel.payHandler = (SPayHandler) qVar9.f12442x1.get();
                workspaceViewModel.clipDataHelper = (ClipDataHelper) qVar9.f12363g1.get();
                workspaceViewModel.saLoggingHelper = (pf.k) qVar9.f12369h3.get();
                return workspaceViewModel;
            case 215:
                return new VibratorUtil(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (GlobalSettingsDataSource) tVar.f12522r.get(), (AudioManagerUtil) ((q) generatedComponent).f12399n3.get());
            case 216:
                return new AudioManagerUtil(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
            case 217:
                return new LockOperator(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) ((q) generatedComponent).H0.get());
            case 218:
                return new LocatedAppBouncing(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
            case 219:
                return new DockedTaskbarAnimationHelper((CombinedDexInfo) ((q) generatedComponent).D1.get());
            case 220:
                return new IntelligentPlatformManager(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) ((q) generatedComponent).H0.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c));
            case 221:
                q qVar10 = (q) generatedComponent;
                return new f1(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CombinedDexInfo) qVar10.D1.get(), (TaskbarVisibilityController) qVar10.E1.get(), (HoneySharedData) qVar10.O0.get(), (TaskbarUtil) qVar10.B1.get());
            case 222:
                return new td.a();
            case 223:
                return new WidgetFocusOutlineHolder();
            case 224:
                q qVar11 = (q) generatedComponent;
                return new PageReorder(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) qVar11.H0.get(), CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar.f12461c), (HoneySharedData) qVar11.O0.get(), (VibratorUtil) qVar11.f12404o3.get());
            default:
                throw new AssertionError(i6);
        }
    }

    @Override // javax.inject.Provider
    public final Object get() {
        Object obj;
        int i6 = this.f12287a;
        GeneratedComponent generatedComponent = this.f12290d;
        t tVar = this.f12288b;
        int i10 = this.f12289c;
        switch (i6) {
            case 0:
                if (i10 == 0) {
                    return ActivityRetainedComponentManager_LifecycleModule_ProvideActivityRetainedLifecycleFactory.provideActivityRetainedLifecycle();
                }
                throw new AssertionError(i10);
            case 1:
                int i11 = i10 / 100;
                if (i11 != 0) {
                    if (i11 == 1) {
                        return a();
                    }
                    if (i11 == 2) {
                        return b();
                    }
                    throw new AssertionError(i10);
                }
                switch (i10) {
                    case 0:
                        q qVar = (q) generatedComponent;
                        r8.n nVar = new r8.n();
                        nVar.backgroundManager = (BackgroundManager) qVar.f12357f.h1.get();
                        nVar.spaceInfo = qVar.f12337a;
                        nVar.honeySharedData = (HoneySharedData) qVar.O0.get();
                        nVar.systemCotrollerProvider = qVar.R0;
                        return nVar;
                    case 1:
                        q qVar2 = (q) generatedComponent;
                        qVar2.getClass();
                        k9.c.i(80, "expectedSize");
                        j6.d dVar = new j6.d(80);
                        dVar.c("OpenFolder", (MutableSharedFlow) qVar2.f12361g.get());
                        dVar.c("RemovedRunningHotSeatTask", (MutableSharedFlow) qVar2.f12366h.get());
                        dVar.c("AddToHotSeat", (MutableSharedFlow) qVar2.f12370i.get());
                        dVar.c("HotseatChanged", (MutableSharedFlow) qVar2.f12375j.get());
                        dVar.c("HideApps", (MutableSharedFlow) qVar2.f12380k.get());
                        dVar.c("StartCleanUp", (MutableSharedFlow) qVar2.f12385l.get());
                        dVar.c("UpdateHomeGrid", (MutableSharedFlow) qVar2.f12390m.get());
                        dVar.c("UpdateDividerVisibility", (MutableSharedFlow) qVar2.f12395n.get());
                        dVar.c("UpdateApplistGrid", (MutableSharedFlow) qVar2.f12400o.get());
                        dVar.c("EnterApps", (MutableSharedFlow) qVar2.f12405p.get());
                        dVar.c("CloseFolderBy", (MutableSharedFlow) qVar2.f12410q.get());
                        dVar.c("MoveHomePage", (MutableSharedFlow) qVar2.f12414r.get());
                        dVar.c("EnterMinusOneEditPage", (MutableSharedFlow) qVar2.f12419s.get());
                        t tVar2 = qVar2.f12357f;
                        dVar.c("GestureMoveEvent", (MutableSharedFlow) tVar2.f12488i1.get());
                        dVar.c("CloseAllPanels", (MutableSharedFlow) qVar2.f12424t.get());
                        dVar.c("AddWidgetAndShortcut", (MutableSharedFlow) qVar2.f12429u.get());
                        dVar.c("TaskPositionEvent", (MutableSharedFlow) tVar2.f12492j1.get());
                        dVar.c("AddToHome", (MutableSharedFlow) qVar2.f12433v.get());
                        dVar.c("AddToApps", (MutableSharedFlow) qVar2.w.get());
                        dVar.c("RemoveFromHome", (MutableSharedFlow) qVar2.f12440x.get());
                        dVar.c("RemoveFromApp", (MutableSharedFlow) qVar2.f12443y.get());
                        dVar.c("CreateApplistFolder", (MutableSharedFlow) qVar2.f12446z.get());
                        dVar.c("RemoveFolder", (MutableSharedFlow) qVar2.A.get());
                        dVar.c("CreateHomeFolder", (MutableSharedFlow) qVar2.B.get());
                        dVar.c("AddToStackedWidget", (MutableSharedFlow) qVar2.C.get());
                        dVar.c("CreateStackedWidget", (MutableSharedFlow) qVar2.D.get());
                        dVar.c("UpdateStackedWidget", (MutableSharedFlow) qVar2.E.get());
                        dVar.c("DoAutoRotation", (MutableSharedFlow) qVar2.F.get());
                        dVar.c("AutoRotationSubscription", (MutableSharedFlow) qVar2.G.get());
                        dVar.c("LocateApp", (MutableSharedFlow) qVar2.H.get());
                        dVar.c("LocateWidget", (MutableSharedFlow) qVar2.I.get());
                        dVar.c("AppSearchBar", (MutableSharedFlow) qVar2.J.get());
                        dVar.c("AppDiscover", (MutableSharedFlow) qVar2.K.get());
                        dVar.c("MonetizePluginConnected", (MutableSharedFlow) qVar2.L.get());
                        dVar.c("ShowBadgeForDiscoverTab", (MutableSharedFlow) qVar2.M.get());
                        dVar.c("StartedFromSettings", (MutableSharedFlow) qVar2.N.get());
                        dVar.c("ExecuteCloseExternal", (MutableSharedFlow) qVar2.O.get());
                        dVar.c("ShowSearchMode", (MutableSharedFlow) qVar2.P.get());
                        dVar.c("ShowNoSearchResult", (MutableSharedFlow) qVar2.Q.get());
                        dVar.c("EditStackedWidget", (MutableSharedFlow) qVar2.R.get());
                        dVar.c("UpdateWorkspaceIconSize", (MutableSharedFlow) qVar2.S.get());
                        dVar.c("CloseRecents", (MutableSharedFlow) qVar2.T.get());
                        dVar.c("OpenRecents", (MutableSharedFlow) qVar2.U.get());
                        dVar.c("StartMinusOnePage", (MutableSharedFlow) qVar2.V.get());
                        dVar.c("InvalidateWorkspace", (MutableSharedFlow) qVar2.W.get());
                        dVar.c("UpdateOMCItems", (MutableSharedFlow) qVar2.X.get());
                        dVar.c("CloseAppPicker", (MutableSharedFlow) qVar2.Y.get());
                        dVar.c("AddFolderItem", (MutableSharedFlow) qVar2.Z.get());
                        dVar.c("ChangeDialer", (MutableSharedFlow) qVar2.f12338a0.get());
                        dVar.c("GetVoiceSearchText", (MutableSharedFlow) qVar2.f12342b0.get());
                        dVar.c("PredictionSuggestedAppsLaunch", (MutableSharedFlow) qVar2.f12346c0.get());
                        dVar.c("GoToWorkspaceTab", (MutableSharedFlow) qVar2.f12350d0.get());
                        dVar.c("AddLockedAppFromFolder", (MutableSharedFlow) qVar2.f12354e0.get());
                        dVar.c("OverviewToggleOnHomeTop", (MutableSharedFlow) qVar2.f0.get());
                        dVar.c("OpenDexDockedFolder", (MutableSharedFlow) qVar2.f12362g0.get());
                        dVar.c("ResetEducationWorkPref", (MutableSharedFlow) qVar2.f12367h0.get());
                        dVar.c("TaskbarLongClickEvent", (MutableSharedFlow) qVar2.f12371i0.get());
                        dVar.c("TaskbarOpenFolder", (MutableSharedFlow) qVar2.f12376j0.get());
                        dVar.c("DeletePageEvent", (MutableSharedFlow) qVar2.f12381k0.get());
                        dVar.c("CloseMultiInstanceRunningApps", (MutableSharedFlow) qVar2.f12386l0.get());
                        dVar.c("OpenQuickOption", (MutableSharedFlow) qVar2.f12391m0.get());
                        dVar.c("CloseQuickOption", (MutableSharedFlow) qVar2.f12396n0.get());
                        dVar.c("WorkspaceGridChanged", (MutableSharedFlow) qVar2.f12401o0.get());
                        dVar.c("CloseExternalFolder", (MutableSharedFlow) qVar2.f12406p0.get());
                        dVar.c("StartPageReorder", (MutableSharedFlow) qVar2.f12411q0.get());
                        dVar.c("NotifyGridPanelOnConfigChange", (MutableSharedFlow) qVar2.f12415r0.get());
                        dVar.c("OverlayAppsVisible", (MutableSharedFlow) qVar2.f12420s0.get());
                        dVar.c("AccessibilityMoveItem", (MutableSharedFlow) qVar2.f12425t0.get());
                        dVar.c("UniversalMoveItem", (MutableSharedFlow) qVar2.f12430u0.get());
                        dVar.c("OpenWidgetGlobalOptions", (MutableSharedFlow) qVar2.f12434v0.get());
                        dVar.c("GestureResetHint", (MutableSharedFlow) qVar2.f12437w0.get());
                        dVar.c("GestureMoveHint", (MutableSharedFlow) qVar2.f12441x0.get());
                        dVar.c("UpdatePanelWindow", (MutableSharedFlow) tVar2.f12496k1.get());
                        dVar.c("PausePanel", (MutableSharedFlow) qVar2.f12444y0.get());
                        dVar.c("PopupFolder", (MutableSharedFlow) qVar2.f12447z0.get());
                        dVar.c("AddFavorite", (MutableSharedFlow) tVar2.f12500l1.get());
                        dVar.c("DeleteFavoriteInFolder", (MutableSharedFlow) tVar2.f12504m1.get());
                        dVar.c("DeleteFavorite", (MutableSharedFlow) tVar2.f12508n1.get());
                        dVar.c("DragAvailableAppStart", (MutableSharedFlow) tVar2.f12512o1.get());
                        dVar.c("DragAvailableAppEnd", (MutableSharedFlow) tVar2.f12516p1.get());
                        q7.i0 i0VarA = dVar.a();
                        k9.c.i(17, "expectedSize");
                        j6.d dVar2 = new j6.d(17);
                        dVar2.c("FavoriteCount", (MutableStateFlow) qVar2.A0.get());
                        dVar2.c("AnimationIsRunning", (MutableStateFlow) qVar2.B0.get());
                        dVar2.c("HotseatCount", (MutableStateFlow) qVar2.C0.get());
                        dVar2.c("HistoryCount", (MutableStateFlow) qVar2.D0.get());
                        dVar2.c("RunningCount", (MutableStateFlow) qVar2.D0.get());
                        dVar2.c(SharedDataConstants.WORKSPACE_SHARED_STATE, (MutableStateFlow) qVar2.E0.get());
                        dVar2.c(SharedDataConstants.WORKSPACE_ICON_STYLE, (MutableStateFlow) qVar2.F0.get());
                        dVar2.c("IsTaskbarStashed", (MutableStateFlow) qVar2.G0.get());
                        dVar2.c("RunningTaskId", (MutableStateFlow) tVar2.f12520q1.get());
                        dVar2.c("IsNewDex", (MutableStateFlow) qVar2.I0.get());
                        dVar2.c("IsShowDropTargetBar", (MutableStateFlow) qVar2.J0.get());
                        dVar2.c("TaskbarState", (MutableStateFlow) qVar2.K0.get());
                        dVar2.c("WideNavi", (MutableStateFlow) qVar2.L0.get());
                        dVar2.c("LauncherShowing", (MutableStateFlow) tVar2.f12524r1.get());
                        dVar2.c("RecentShowing", (MutableStateFlow) tVar2.f12528s1.get());
                        dVar2.c("MoreTaskVisible", (MutableStateFlow) qVar2.M0.get());
                        dVar2.c("HomeDataLoading", (MutableStateFlow) qVar2.N0.get());
                        return new h8.d(i0VarA, dVar2.a());
                    case 2:
                        return new h8.u0();
                    case 3:
                        return new e1();
                    case 4:
                        return new h8.j();
                    case 5:
                        return new h8.m0();
                    case 6:
                        return new h8.l0();
                    case 7:
                        return new j1();
                    case 8:
                        return new t1();
                    case 9:
                        return new s1();
                    case 10:
                        return new r1();
                    case 11:
                        return new h8.d0();
                    case 12:
                        return new h8.t();
                    case 13:
                        return new h8.r0();
                    case 14:
                        return new h8.e0();
                    case 15:
                        return new h8.q();
                    case 16:
                        return new h8.l();
                    case 17:
                        return new h8.i();
                    case 18:
                        return new h8.h();
                    case 19:
                        return new d1();
                    case 20:
                        return new c1();
                    case 21:
                        return new h8.x();
                    case 22:
                        return new b1();
                    case 23:
                        return new h8.y();
                    case 24:
                        return new h8.k();
                    case 25:
                        return new h8.z();
                    case 26:
                        return new v1();
                    case 27:
                        return new h8.b0();
                    case 28:
                        return new h8.o();
                    case 29:
                        return new h8.o0();
                    case 30:
                        return new h8.p0();
                    case 31:
                        return new h8.n();
                    case 32:
                        return new h8.m();
                    case 33:
                        return new q0();
                    case 34:
                        return new g1();
                    case 35:
                        return new m1();
                    case 36:
                        return new h8.f0();
                    case 37:
                        return new i1();
                    case 38:
                        return new h1();
                    case 39:
                        return new h8.c0();
                    case 40:
                        return new w1();
                    case 41:
                        return new h8.w();
                    case 42:
                        return new w0();
                    case 43:
                        return new k1();
                    case 44:
                        return new h8.n0();
                    case 45:
                        return new u1();
                    case 46:
                        return new h8.r();
                    case 47:
                        return new h8.f();
                    case 48:
                        return new h8.p();
                    case 49:
                        return new h8.j0();
                    case 50:
                        return new a1();
                    case 51:
                        return new h8.k0();
                    case 52:
                        return new h8.g();
                    case 53:
                        return new z0();
                    case 54:
                        return new t0();
                    case 55:
                        return new h8.f1();
                    case 56:
                        return new o1();
                    case 57:
                        return new h8.p1();
                    case 58:
                        return new h8.a0();
                    case 59:
                        return new h8.u();
                    case 60:
                        return new h8.v0();
                    case 61:
                        return new h8.v();
                    case 62:
                        return new x1();
                    case 63:
                        return new h8.s();
                    case 64:
                        return new l1();
                    case 65:
                        return new s0();
                    case 66:
                        return new y0();
                    case 67:
                        return new h8.e();
                    case 68:
                        return new h8.q1();
                    case 69:
                        return new x0();
                    case 70:
                        return new h8.i0();
                    case 71:
                        return new h8.h0();
                    case 72:
                        return new gi.h();
                    case 73:
                        return new gi.i();
                    case 74:
                        return new gi.j();
                    case 75:
                        return new z1();
                    case 76:
                        return new e2();
                    case 77:
                        return new c2();
                    case 78:
                        return new b2();
                    case 79:
                        return new a2();
                    case 80:
                        return new i2();
                    case 81:
                        return new g2((GlobalSettingsDataSource) tVar.f12522r.get(), (CoroutineScope) ((q) generatedComponent).H0.get());
                    case 82:
                        return HoneySpaceCoroutineModule_ProvideHoneySpaceScopeFactory.provideHoneySpaceScope(((q) generatedComponent).f12341b, CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c));
                    case 83:
                        return new h2();
                    case 84:
                        return new n2();
                    case 85:
                        return new o2();
                    case 86:
                        return new k2();
                    case 87:
                        return new d2();
                    case 88:
                        q qVar3 = (q) generatedComponent;
                        l8.g gVar = new l8.g(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
                        gVar.transitionManager = (ShellTransitionManager) qVar3.Q0.get();
                        gVar.spaceInfo = qVar3.f12337a;
                        t tVar3 = qVar3.f12357f;
                        gVar.commonSettingsDataSource = (CommonSettingsDataSource) tVar3.f12542x.get();
                        gVar.globalSettingsDataSource = (GlobalSettingsDataSource) tVar3.f12522r.get();
                        gVar.honeySpaceManagerContainer = (y2) tVar3.P.get();
                        gVar.componentManager = (HoneyGeneratedComponentManager) tVar3.f12537v.get();
                        CoroutineModule coroutineModule = tVar3.f12461c;
                        gVar.mainDispatcher = CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(coroutineModule);
                        gVar.immediateDispatcher = CoroutineModule_ProvideMainImmediateDispatcherFactory.provideMainImmediateDispatcher(coroutineModule);
                        gVar.defaultDispatcher = CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(coroutineModule);
                        gVar.spaceScope = (CoroutineScope) qVar3.H0.get();
                        gVar.honeyScreenManager = (HoneyScreenManager) qVar3.P0.get();
                        gVar.backgroundManager = (BackgroundManager) tVar3.h1.get();
                        obj = gVar;
                        break;
                    case 89:
                        q qVar4 = (q) generatedComponent;
                        Context contextProvideContext = ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a);
                        CoroutineScope coroutineScope = (CoroutineScope) qVar4.H0.get();
                        CoroutineModule coroutineModule2 = tVar.f12461c;
                        ShellTransitionManager shellTransitionManagerNewInstance = ShellTransitionManager_Factory.newInstance(contextProvideContext, coroutineScope, CoroutineModule_ProvideMainImmediateDispatcherFactory.provideMainImmediateDispatcher(coroutineModule2), CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(coroutineModule2), (CoroutineDispatcher) tVar.f12466d0.get(), (com.android.wm.shell.startingsurface.d) tVar.f12532t1.get(), (com.android.wm.shell.splitscreen.d) tVar.u1.get(), qVar4.f12337a, (DisplayHelper) tVar.f12518q.get(), (g5.d) tVar.R.get(), (HoneySharedData) qVar4.O0.get(), (ContentsAnimator) tVar.f12539v1.get(), (WallpaperAnimator) tVar.f12544x1.get());
                        ShellTransitionManager_MembersInjector.injectProxy(shellTransitionManagerNewInstance, (ShellTransitions) qVar4.f12357f.f12547y1.get());
                        ShellTransitionManager_MembersInjector.injectScreenMgr(shellTransitionManagerNewInstance, (HoneyScreenManager) qVar4.P0.get());
                        return shellTransitionManagerNewInstance;
                    case 90:
                        q qVar5 = (q) generatedComponent;
                        g3 g3Var = new g3(qVar5.f12337a, CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(tVar.f12461c));
                        g3Var.honeyFactory = (HoneyFactory) qVar5.f12343b1.get();
                        g3Var.pluginManager = (com.honeyspace.core.repository.s1) qVar5.f12426t1.get();
                        g3Var.honeySpaceDataSource = (HoneySpaceDataSource) qVar5.f12435v1.get();
                        g3Var.honeyDataSource = (HoneyDataSource) qVar5.W0.get();
                        g3Var.honeySharedData = (HoneySharedData) qVar5.O0.get();
                        return g3Var;
                    case 91:
                        q qVar6 = (q) generatedComponent;
                        return new com.honeyspace.core.repository.j0((com.honeyspace.core.repository.s1) qVar6.f12426t1.get(), (h8.c) qVar6.u1.get(), (HoneyDataSource) qVar6.W0.get(), (HoneySystemSource) tVar.E.get(), (HoneySystemController) qVar6.R0.get(), new com.honeyspace.core.repository.h0());
                    case 92:
                        q qVar7 = (q) generatedComponent;
                        com.honeyspace.core.repository.s1 s1Var = new com.honeyspace.core.repository.s1(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
                        s1Var.builtInPluginProver = qVar7.f12421s1;
                        s1Var.honeySharedData = (HoneySharedData) qVar7.O0.get();
                        obj = s1Var;
                        break;
                    case 93:
                        q qVar8 = (q) generatedComponent;
                        z zVar = new z();
                        zVar.honeyFactory = new kl.a(qVar8.S0);
                        zVar.honeySpaceFactory = (kl.b) qVar8.f12416r1.get();
                        return zVar;
                    case 94:
                        return new m(tVar, (q) generatedComponent);
                    case 95:
                        q qVar9 = (q) generatedComponent;
                        kl.b bVar = new kl.b();
                        bVar.honeySpaceMap = q7.p.a("DexSpace", qVar9.f12382k1, "EasySpace", qVar9.f12402o1, "HomeOnlySpace", qVar9.f12407p1, "OneUISpace", qVar9.f12412q1);
                        return bVar;
                    case 96:
                        q qVar10 = (q) generatedComponent;
                        uf.e eVar = new uf.e((DataParser) qVar10.Z0.get());
                        ViewModelOwnerHoneySpace_MembersInjector.injectSpaceViewModelStoreOwner(eVar, (HoneyViewModelStoreOwner) qVar10.f12339a1.get());
                        HoneySpaceUIComponent_MembersInjector.injectHoneyFactory(eVar, (HoneyFactory) qVar10.f12343b1.get());
                        HoneySpaceUIComponent_MembersInjector.injectHoneyScreenManager(eVar, (HoneyScreenManager) qVar10.P0.get());
                        HoneySpaceUIComponent_MembersInjector.injectHoneyActionController(eVar, (HoneyActionController) qVar10.f12347c1.get());
                        HoneySpaceUIComponent_MembersInjector.injectHoneySystemController(eVar, (HoneySystemController) qVar10.R0.get());
                        HoneySpaceUIComponent_MembersInjector.injectOmcOperator(eVar, (OpenMarketCustomizationOperator) qVar10.X0.get());
                        HoneySpaceUIComponent_MembersInjector.injectAutoInstallsLayout(eVar, qVar10.V0());
                        HoneySpaceUIComponent_MembersInjector.injectSystemController(eVar, (HoneySystemController) qVar10.R0.get());
                        HoneySpaceUIComponent_MembersInjector.injectHoneySpaceScope(eVar, (CoroutineScope) qVar10.H0.get());
                        HoneySpaceUIComponent_MembersInjector.injectHoneySpaceSingleDispatcher(eVar, (ExecutorCoroutineDispatcher) qVar10.f12351d1.get());
                        HoneySpaceUIComponent_MembersInjector.injectInflateDispatcher(eVar, (ExecutorCoroutineDispatcher) qVar10.f12355e1.get());
                        HoneySpaceUIComponent_MembersInjector.injectDbDispatcher(eVar, (ExecutorCoroutineDispatcher) qVar10.U0.get());
                        t tVar4 = qVar10.f12357f;
                        HoneySpaceUIComponent_MembersInjector.injectMainDispatcher(eVar, CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar4.f12461c));
                        HoneySpaceUIComponent_MembersInjector.injectHoneySystemSource(eVar, (HoneySystemSource) tVar4.E.get());
                        HoneySpaceUIComponent_MembersInjector.injectQuickOptionUtil(eVar, (QuickOptionUtil) qVar10.f12372i1.get());
                        HoneySpaceUIComponent_MembersInjector.injectDvfsManager(eVar, (DvfsManager) tVar4.f0.get());
                        HoneySpaceUIComponent_MembersInjector.injectRestoredAppLauncher(eVar, qVar10.X0());
                        HoneySpaceUIComponent_MembersInjector.injectFolderStyle(eVar, (FolderStyle) qVar10.f12377j1.get());
                        HoneySpaceUIComponent_MembersInjector.injectShortcutDataSource(eVar, (ShortcutDataSource) tVar4.D.get());
                        HoneySpaceUIComponent_MembersInjector.injectHoneySpaceInfo(eVar, qVar10.f12337a);
                        HoneySpaceUIComponent_MembersInjector.injectHoneyDataSource(eVar, (HoneyDataSource) qVar10.W0.get());
                        HoneySpaceUIComponent_MembersInjector.injectHoneySharedData(eVar, (HoneySharedData) qVar10.O0.get());
                        HoneySpaceUIComponent_MembersInjector.injectBackgroundManager(eVar, (BackgroundManager) tVar4.h1.get());
                        HoneySpaceUIComponent_MembersInjector.injectDeviceStatusSource(eVar, (DeviceStatusSource) tVar4.w.get());
                        HoneySpaceUIComponent_MembersInjector.injectBroadcastDispatcher(eVar, (BroadcastDispatcher) tVar4.A.get());
                        obj = eVar;
                        break;
                    case 97:
                        Context context = (Context) tVar.f12550z1.get();
                        q qVar11 = (q) generatedComponent;
                        HoneyDataSource honeyDataSource = (HoneyDataSource) qVar11.W0.get();
                        PreferenceDataSource preferenceDataSource = qVar11.f12349d;
                        CommonSettingsDataSource commonSettingsDataSource = (CommonSettingsDataSource) tVar.f12542x.get();
                        PostPositionDataSource postPositionDataSource = (PostPositionDataSource) tVar.W.get();
                        OpenMarketCustomizationOperator openMarketCustomizationOperator = (OpenMarketCustomizationOperator) qVar11.X0.get();
                        AutoInstallsLayout autoInstallsLayoutV0 = qVar11.V0();
                        InstallSessionHelper installSessionHelper = (InstallSessionHelper) tVar.A0.get();
                        OMCLayout oMCLayout = new OMCLayout();
                        PAILayout pAILayout = new PAILayout();
                        OMCConfigOperator oMCConfigOperator = new OMCConfigOperator();
                        TrueSingleSkuOperator trueSingleSkuOperator = (TrueSingleSkuOperator) tVar.A1.get();
                        WorkspacePostPositionOperator workspacePostPositionOperator = (WorkspacePostPositionOperator) tVar.B1.get();
                        ApplistPostPositionOperator applistPostPositionOperator = (ApplistPostPositionOperator) tVar.C1.get();
                        HoneySystemSource honeySystemSource = (HoneySystemSource) tVar.E.get();
                        HoneySpaceInfo honeySpaceInfo = qVar11.f12337a;
                        CoroutineModule coroutineModule3 = tVar.f12461c;
                        return new DataParser(context, honeyDataSource, preferenceDataSource, commonSettingsDataSource, postPositionDataSource, openMarketCustomizationOperator, autoInstallsLayoutV0, installSessionHelper, oMCLayout, pAILayout, oMCConfigOperator, trueSingleSkuOperator, workspacePostPositionOperator, applistPostPositionOperator, honeySystemSource, honeySpaceInfo, CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(coroutineModule3), CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(coroutineModule3), (ExecutorCoroutineDispatcher) qVar11.U0.get(), (BroadcastDispatcher) tVar.A.get(), (CoroutineScope) qVar11.H0.get(), qVar11.W0(), (DeviceStatusSource) tVar.w.get(), (CoverSyncHelper) qVar11.Y0.get(), (HoneySharedData) qVar11.O0.get());
                    case 98:
                        return new com.honeyspace.core.repository.i0((v8.i) ((q) generatedComponent).V0.get());
                    case 99:
                        q qVar12 = (q) generatedComponent;
                        return new v8.i((SpaceDB) qVar12.T0.get(), (CoroutineScope) qVar12.H0.get(), (ExecutorCoroutineDispatcher) qVar12.U0.get(), ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
                    default:
                        throw new AssertionError(i10);
                }
                return obj;
            default:
                if (i10 != 0) {
                    throw new AssertionError(i10);
                }
                r rVar = (r) generatedComponent;
                Context contextProvideContext2 = ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a);
                CoroutineModule coroutineModule4 = tVar.f12461c;
                CoroutineDispatcher coroutineDispatcherProvideMainImmediateDispatcher = CoroutineModule_ProvideMainImmediateDispatcherFactory.provideMainImmediateDispatcher(coroutineModule4);
                CoroutineDispatcher coroutineDispatcherProvideDefaultDispatcher = CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(coroutineModule4);
                t tVar5 = rVar.f12449a;
                CoroutineScope coroutineScope2 = (CoroutineScope) tVar5.f12498l.get();
                Context contextProvideContext3 = ApplicationContextModule_ProvideContextFactory.provideContext(tVar5.f12453a);
                CoroutineDispatcher coroutineDispatcher = (CoroutineDispatcher) tVar5.f12466d0.get();
                CoroutineModule coroutineModule5 = tVar5.f12461c;
                RecentsAnimationManager recentsAnimationManagerNewInstance = RecentsAnimationManager_Factory.newInstance(coroutineScope2, contextProvideContext3, coroutineDispatcher, CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(coroutineModule5), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(coroutineModule5), (TopTaskUseCase) tVar5.f12480g2.get(), (PipSource) tVar5.d3.get(), (DvfsManager) tVar5.f0.get(), tVar5.q0(), (WallpaperAnimator) tVar5.f12544x1.get(), (InputConsumerProxy) tVar5.b3.get(), (BackgroundUtils) tVar5.f12454a0.get());
                RecentsAnimationManager_MembersInjector.injectRoleComponentObserverProvider(recentsAnimationManagerNewInstance, tVar5.Y2);
                RecentsAnimationManager_MembersInjector.injectPip(recentsAnimationManagerNewInstance, (com.android.wm.shell.pip.d) tVar5.J2.get());
                AnimationSession animationSessionNewInstance = AnimationSession_Factory.newInstance(contextProvideContext2, coroutineDispatcherProvideMainImmediateDispatcher, coroutineDispatcherProvideDefaultDispatcher, recentsAnimationManagerNewInstance, (RecentInteraction) tVar.e3.get(), (TaskViewInteraction) tVar.f12476f3.get(), (TopTaskUseCase) tVar.f12480g2.get(), (RegionManager) tVar.X2.get(), (NavigationRepository) tVar.P2.get());
                t tVar6 = rVar.f12449a;
                AnimationSession_MembersInjector.injectTaskListUseCase(animationSessionNewInstance, new TaskListUseCase(new TaskListRepository(ApplicationContextModule_ProvideContextFactory.provideContext(tVar6.f12453a), CoroutineModule_ProvideMainImmediateDispatcherFactory.provideMainImmediateDispatcher(tVar6.f12461c), (RecentTaskDataSource) tVar6.S.get()), ApplicationContextModule_ProvideContextFactory.provideContext(tVar6.f12453a)));
                return animationSessionNewInstance;
        }
    }
}
