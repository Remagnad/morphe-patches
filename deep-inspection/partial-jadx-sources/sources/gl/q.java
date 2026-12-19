package gl;

import android.content.Context;
import com.google.api.client.http.HttpStatusCodes;
import com.honeyspace.common.boost.DvfsManager;
import com.honeyspace.common.di.CoroutineModule;
import com.honeyspace.common.di.CoroutineModule_ProvideDefaultDispatcherFactory;
import com.honeyspace.common.di.CoroutineModule_ProvideIoDispatcherFactory;
import com.honeyspace.common.di.CoroutineModule_ProvideMainDispatcherFactory;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneyPluginModuleDependencies;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceComponentEntryPoint;
import com.honeyspace.common.di.HoneySpaceCoroutineModule;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.omc.OpenMarketCustomizationOperator;
import com.honeyspace.common.plugin.HPluginManager;
import com.honeyspace.common.postposition.ApplistPostPositionOperator;
import com.honeyspace.common.ui.taskbar.TaskbarController;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.BroadcastDispatcher;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.common.utils.DisplayHelper;
import com.honeyspace.common.utils.SupportedGridStyle;
import com.honeyspace.common.utils.whitebg.WhiteBgColorUpdater;
import com.honeyspace.core.repository.s2;
import com.honeyspace.data.db.SpaceListDB;
import com.honeyspace.gesture.motiondetector.GestureMotionDetector;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.sdk.HoneyActionController;
import com.honeyspace.sdk.HoneyFactory;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.sdk.HoneySharedData;
import com.honeyspace.sdk.HoneySpaceManager;
import com.honeyspace.sdk.HoneySystemController;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyWindowController;
import com.honeyspace.sdk.NavigationModeSource;
import com.honeyspace.sdk.database.DataSanitizer;
import com.honeyspace.sdk.database.DenyIconDataSource;
import com.honeyspace.sdk.database.HoneyDataSource;
import com.honeyspace.sdk.database.PostPositionDataSource;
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
import com.honeyspace.sdk.source.PredictionDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.RecentTaskDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.sdk.systemui.SystemUiProxy;
import com.honeyspace.sdk.transition.WidgetInteraction;
import com.honeyspace.transition.ShellTransitionManager;
import com.honeyspace.ui.common.InstallSessionHelper;
import com.honeyspace.ui.common.bnr.RestoredAppLauncher;
import com.honeyspace.ui.common.drag.ClipDataHelper;
import com.honeyspace.ui.common.dump.HoneySpaceInfoEntryPoint;
import com.honeyspace.ui.common.dump.SettingsDataSourceEntryPoint;
import com.honeyspace.ui.common.entity.HoneySpaceUIComponent_MembersInjector;
import com.honeyspace.ui.common.entity.HoneyViewModelStoreOwner;
import com.honeyspace.ui.common.entity.ViewModelOwnerHoneySpace_MembersInjector;
import com.honeyspace.ui.common.intelligentPlatform.HoneySpaceScopeEntryPoint;
import com.honeyspace.ui.common.model.AppItemCreator;
import com.honeyspace.ui.common.model.AppItemCreator_MembersInjector;
import com.honeyspace.ui.common.model.ChangeDialer;
import com.honeyspace.ui.common.model.ContainerDataRetriever;
import com.honeyspace.ui.common.model.FolderStyle;
import com.honeyspace.ui.common.model.HoneySpacePackageSourceEntryPoint;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.honeyspace.ui.common.model.PackageEventOperator;
import com.honeyspace.ui.common.model.SpaceDataInjector;
import com.honeyspace.ui.common.model.SpaceDataInjector_Factory;
import com.honeyspace.ui.common.model.SpaceDataInjector_MembersInjector;
import com.honeyspace.ui.common.model.StkOperator;
import com.honeyspace.ui.common.pai.AutoInstallsLayout;
import com.honeyspace.ui.common.parser.DataParser;
import com.honeyspace.ui.common.quickoption.DeepShortcutImpl;
import com.honeyspace.ui.common.quickoption.DeepShortcutImpl_MembersInjector;
import com.honeyspace.ui.common.quickoption.RemoveFromHomeEntryPoint;
import com.honeyspace.ui.common.quickoption.WidgetSettingEntryPoint;
import com.honeyspace.ui.common.taskbar.DataParserEntryPoint;
import com.honeyspace.ui.common.taskbar.TaskbarControllerImpl;
import com.honeyspace.ui.common.taskbar.TaskbarControllerImpl_MembersInjector;
import com.honeyspace.ui.common.tips.TaskbarRecentTips;
import com.honeyspace.ui.common.tips.TaskbarTips;
import com.honeyspace.ui.common.tips.TaskbarTips_MembersInjector;
import com.honeyspace.ui.common.util.TaskbarUtil;
import com.honeyspace.ui.common.widget.HoneyAppWidgetHostHolder;
import com.honeyspace.ui.common.widget.ResizableFrameHolder;
import com.honeyspace.ui.common.widget.ResizableFrameHolder_MembersInjector;
import com.honeyspace.ui.common.widget.WidgetSizeUtil;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistSharedViewModel;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import com.honeyspace.ui.honeypots.appscreen.viewmodel.AppscreenViewModel;
import com.honeyspace.ui.honeypots.history.viewmodel.HistoryViewModel;
import com.honeyspace.ui.honeypots.homescreen.viewmodel.HomeGridViewModel;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel;
import com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.ItemFactory;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import com.samsung.app.honeyspace.edge.appsedge.ui.setting.viewmodel.AvailableListViewModel;
import dagger.hilt.android.internal.modules.ApplicationContextModule;
import dagger.hilt.android.internal.modules.ApplicationContextModule_ProvideContextFactory;
import dagger.hilt.internal.GeneratedComponent;
import dagger.internal.DelegateFactory;
import dagger.internal.DoubleCheck;
import dagger.internal.Preconditions;
import f9.k2;
import f9.p1;
import f9.u0;
import h8.z2;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.ExecutorCoroutineDispatcher;
import u4.v0;
import u4.w0;

/* JADX INFO: loaded from: classes2.dex */
public final class q implements q4.z, q4.a0, q4.l0, v0, w0, HoneyPluginModuleDependencies, HoneySpaceComponent, HoneySpaceComponentEntryPoint, z2, j8.u, y8.d, HoneySpaceInfoEntryPoint, SettingsDataSourceEntryPoint, HoneySpaceScopeEntryPoint, HoneySpacePackageSourceEntryPoint, RemoveFromHomeEntryPoint, WidgetSettingEntryPoint, DataParserEntryPoint, wb.b, yd.d, bi.e, kk.d, zk.h, g, hl.g, pl.b, GeneratedComponent {
    public Provider A;
    public Provider A0;
    public Provider A1;
    public Provider A2;
    public Provider B;
    public Provider B0;
    public Provider B1;
    public j B2;
    public Provider C;
    public Provider C0;
    public Provider C1;
    public Provider C2;
    public Provider D;
    public Provider D0;
    public Provider D1;
    public j D2;
    public Provider E;
    public Provider E0;
    public Provider E1;
    public j E2;
    public Provider F;
    public Provider F0;
    public Provider F1;
    public Provider F2;
    public Provider G;
    public Provider G0;
    public Provider G1;
    public j G2;
    public Provider H;
    public Provider H0;
    public Provider H1;
    public j H2;
    public Provider I;
    public Provider I0;
    public Provider I1;
    public j I2;
    public Provider J;
    public Provider J0;
    public Provider J1;
    public j J2;
    public Provider K;
    public Provider K0;
    public Provider K1;
    public j K2;
    public Provider L;
    public Provider L0;
    public Provider L1;
    public Provider L2;
    public Provider M;
    public Provider M0;
    public Provider M1;
    public Provider M2;
    public Provider N;
    public Provider N0;
    public Provider N1;
    public j N2;
    public Provider O;
    public Provider O0;
    public Provider O1;
    public Provider O2;
    public Provider P;
    public DelegateFactory P0 = new DelegateFactory();
    public Provider P1;
    public Provider P2;
    public Provider Q;
    public Provider Q0;
    public Provider Q1;
    public Provider Q2;
    public Provider R;
    public Provider R0;
    public j R1;
    public j R2;
    public Provider S;
    public j S0;
    public Provider S1;
    public Provider S2;
    public Provider T;
    public Provider T0;
    public Provider T1;
    public j T2;
    public Provider U;
    public Provider U0;
    public Provider U1;
    public Provider U2;
    public Provider V;
    public Provider V0;
    public Provider V1;
    public j V2;
    public Provider W;
    public Provider W0;
    public Provider W1;
    public Provider W2;
    public Provider X;
    public Provider X0;
    public j X1;
    public j X2;
    public Provider Y;
    public Provider Y0;
    public Provider Y1;
    public j Y2;
    public Provider Z;
    public Provider Z0;
    public j Z1;
    public Provider Z2;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final HoneySpaceInfo f12337a;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public Provider f12338a0;

    /* JADX INFO: renamed from: a1, reason: collision with root package name */
    public Provider f12339a1;

    /* JADX INFO: renamed from: a2, reason: collision with root package name */
    public j f12340a2;
    public j a3;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final HoneySpaceCoroutineModule f12341b;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public Provider f12342b0;

    /* JADX INFO: renamed from: b1, reason: collision with root package name */
    public DelegateFactory f12343b1;

    /* JADX INFO: renamed from: b2, reason: collision with root package name */
    public j f12344b2;
    public j b3;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final oc.a f12345c;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public Provider f12346c0;

    /* JADX INFO: renamed from: c1, reason: collision with root package name */
    public Provider f12347c1;

    /* JADX INFO: renamed from: c2, reason: collision with root package name */
    public Provider f12348c2;
    public Provider c3;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final PreferenceDataSource f12349d;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public Provider f12350d0;

    /* JADX INFO: renamed from: d1, reason: collision with root package name */
    public Provider f12351d1;

    /* JADX INFO: renamed from: d2, reason: collision with root package name */
    public j f12352d2;
    public j d3;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final qh.a f12353e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public Provider f12354e0;

    /* JADX INFO: renamed from: e1, reason: collision with root package name */
    public Provider f12355e1;

    /* JADX INFO: renamed from: e2, reason: collision with root package name */
    public Provider f12356e2;
    public Provider e3;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final t f12357f;
    public Provider f0;

    /* JADX INFO: renamed from: f1, reason: collision with root package name */
    public Provider f12358f1;

    /* JADX INFO: renamed from: f2, reason: collision with root package name */
    public j f12359f2;

    /* JADX INFO: renamed from: f3, reason: collision with root package name */
    public Provider f12360f3;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public Provider f12361g;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public Provider f12362g0;

    /* JADX INFO: renamed from: g1, reason: collision with root package name */
    public Provider f12363g1;

    /* JADX INFO: renamed from: g2, reason: collision with root package name */
    public Provider f12364g2;

    /* JADX INFO: renamed from: g3, reason: collision with root package name */
    public Provider f12365g3;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Provider f12366h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public Provider f12367h0;
    public Provider h1;

    /* JADX INFO: renamed from: h2, reason: collision with root package name */
    public Provider f12368h2;

    /* JADX INFO: renamed from: h3, reason: collision with root package name */
    public Provider f12369h3;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Provider f12370i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public Provider f12371i0;

    /* JADX INFO: renamed from: i1, reason: collision with root package name */
    public Provider f12372i1;

    /* JADX INFO: renamed from: i2, reason: collision with root package name */
    public Provider f12373i2;

    /* JADX INFO: renamed from: i3, reason: collision with root package name */
    public j f12374i3;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Provider f12375j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public Provider f12376j0;

    /* JADX INFO: renamed from: j1, reason: collision with root package name */
    public Provider f12377j1;

    /* JADX INFO: renamed from: j2, reason: collision with root package name */
    public Provider f12378j2;

    /* JADX INFO: renamed from: j3, reason: collision with root package name */
    public j f12379j3;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public Provider f12380k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public Provider f12381k0;

    /* JADX INFO: renamed from: k1, reason: collision with root package name */
    public Provider f12382k1;

    /* JADX INFO: renamed from: k2, reason: collision with root package name */
    public Provider f12383k2;

    /* JADX INFO: renamed from: k3, reason: collision with root package name */
    public j f12384k3;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Provider f12385l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public Provider f12386l0;

    /* JADX INFO: renamed from: l1, reason: collision with root package name */
    public Provider f12387l1;

    /* JADX INFO: renamed from: l2, reason: collision with root package name */
    public Provider f12388l2;

    /* JADX INFO: renamed from: l3, reason: collision with root package name */
    public j f12389l3;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Provider f12390m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public Provider f12391m0;

    /* JADX INFO: renamed from: m1, reason: collision with root package name */
    public Provider f12392m1;

    /* JADX INFO: renamed from: m2, reason: collision with root package name */
    public j f12393m2;

    /* JADX INFO: renamed from: m3, reason: collision with root package name */
    public Provider f12394m3;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Provider f12395n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public Provider f12396n0;

    /* JADX INFO: renamed from: n1, reason: collision with root package name */
    public Provider f12397n1;

    /* JADX INFO: renamed from: n2, reason: collision with root package name */
    public j f12398n2;

    /* JADX INFO: renamed from: n3, reason: collision with root package name */
    public Provider f12399n3;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Provider f12400o;

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public Provider f12401o0;

    /* JADX INFO: renamed from: o1, reason: collision with root package name */
    public Provider f12402o1;

    /* JADX INFO: renamed from: o2, reason: collision with root package name */
    public Provider f12403o2;

    /* JADX INFO: renamed from: o3, reason: collision with root package name */
    public Provider f12404o3;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Provider f12405p;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public Provider f12406p0;

    /* JADX INFO: renamed from: p1, reason: collision with root package name */
    public Provider f12407p1;

    /* JADX INFO: renamed from: p2, reason: collision with root package name */
    public Provider f12408p2;

    /* JADX INFO: renamed from: p3, reason: collision with root package name */
    public Provider f12409p3;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Provider f12410q;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public Provider f12411q0;

    /* JADX INFO: renamed from: q1, reason: collision with root package name */
    public Provider f12412q1;

    /* JADX INFO: renamed from: q2, reason: collision with root package name */
    public j f12413q2;
    public Provider q3;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public Provider f12414r;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public Provider f12415r0;

    /* JADX INFO: renamed from: r1, reason: collision with root package name */
    public Provider f12416r1;

    /* JADX INFO: renamed from: r2, reason: collision with root package name */
    public Provider f12417r2;

    /* JADX INFO: renamed from: r3, reason: collision with root package name */
    public Provider f12418r3;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public Provider f12419s;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public Provider f12420s0;

    /* JADX INFO: renamed from: s1, reason: collision with root package name */
    public j f12421s1;

    /* JADX INFO: renamed from: s2, reason: collision with root package name */
    public j f12422s2;

    /* JADX INFO: renamed from: s3, reason: collision with root package name */
    public Provider f12423s3;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public Provider f12424t;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public Provider f12425t0;

    /* JADX INFO: renamed from: t1, reason: collision with root package name */
    public Provider f12426t1;

    /* JADX INFO: renamed from: t2, reason: collision with root package name */
    public Provider f12427t2;

    /* JADX INFO: renamed from: t3, reason: collision with root package name */
    public Provider f12428t3;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public Provider f12429u;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public Provider f12430u0;
    public Provider u1;

    /* JADX INFO: renamed from: u2, reason: collision with root package name */
    public j f12431u2;

    /* JADX INFO: renamed from: u3, reason: collision with root package name */
    public Provider f12432u3;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public Provider f12433v;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public Provider f12434v0;

    /* JADX INFO: renamed from: v1, reason: collision with root package name */
    public Provider f12435v1;
    public j v2;

    /* JADX INFO: renamed from: v3, reason: collision with root package name */
    public Provider f12436v3;
    public Provider w;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public Provider f12437w0;

    /* JADX INFO: renamed from: w1, reason: collision with root package name */
    public Provider f12438w1;
    public j w2;

    /* JADX INFO: renamed from: w3, reason: collision with root package name */
    public Provider f12439w3;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public Provider f12440x;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public Provider f12441x0;

    /* JADX INFO: renamed from: x1, reason: collision with root package name */
    public Provider f12442x1;
    public j x2;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public Provider f12443y;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public Provider f12444y0;

    /* JADX INFO: renamed from: y1, reason: collision with root package name */
    public Provider f12445y1;
    public Provider y2;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public Provider f12446z;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public Provider f12447z0;

    /* JADX INFO: renamed from: z1, reason: collision with root package name */
    public Provider f12448z1;
    public Provider z2;

    public q(t tVar, HoneySpaceCoroutineModule honeySpaceCoroutineModule, qh.a aVar, oc.a aVar2, HoneySpaceInfo honeySpaceInfo, PreferenceDataSource preferenceDataSource) {
        this.f12357f = tVar;
        this.f12337a = honeySpaceInfo;
        this.f12341b = honeySpaceCoroutineModule;
        this.f12345c = aVar2;
        this.f12349d = preferenceDataSource;
        this.f12353e = aVar;
        int i6 = 1;
        this.f12361g = com.honeyspace.ui.common.parser.a.s(tVar, this, 2, 1);
        this.f12366h = com.honeyspace.ui.common.parser.a.s(tVar, this, 3, 1);
        this.f12370i = com.honeyspace.ui.common.parser.a.s(tVar, this, 4, 1);
        this.f12375j = com.honeyspace.ui.common.parser.a.s(tVar, this, 5, 1);
        this.f12380k = com.honeyspace.ui.common.parser.a.s(tVar, this, 6, 1);
        this.f12385l = com.honeyspace.ui.common.parser.a.s(tVar, this, 7, 1);
        this.f12390m = com.honeyspace.ui.common.parser.a.s(tVar, this, 8, 1);
        this.f12395n = com.honeyspace.ui.common.parser.a.s(tVar, this, 9, 1);
        this.f12400o = com.honeyspace.ui.common.parser.a.s(tVar, this, 10, 1);
        this.f12405p = com.honeyspace.ui.common.parser.a.s(tVar, this, 11, 1);
        this.f12410q = com.honeyspace.ui.common.parser.a.s(tVar, this, 12, 1);
        this.f12414r = com.honeyspace.ui.common.parser.a.s(tVar, this, 13, 1);
        this.f12419s = com.honeyspace.ui.common.parser.a.s(tVar, this, 14, 1);
        this.f12424t = com.honeyspace.ui.common.parser.a.s(tVar, this, 15, 1);
        this.f12429u = com.honeyspace.ui.common.parser.a.s(tVar, this, 16, 1);
        this.f12433v = com.honeyspace.ui.common.parser.a.s(tVar, this, 17, 1);
        this.w = com.honeyspace.ui.common.parser.a.s(tVar, this, 18, 1);
        this.f12440x = com.honeyspace.ui.common.parser.a.s(tVar, this, 19, 1);
        this.f12443y = com.honeyspace.ui.common.parser.a.s(tVar, this, 20, 1);
        this.f12446z = com.honeyspace.ui.common.parser.a.s(tVar, this, 21, 1);
        this.A = com.honeyspace.ui.common.parser.a.s(tVar, this, 22, 1);
        this.B = com.honeyspace.ui.common.parser.a.s(tVar, this, 23, 1);
        this.C = com.honeyspace.ui.common.parser.a.s(tVar, this, 24, 1);
        this.D = com.honeyspace.ui.common.parser.a.s(tVar, this, 25, 1);
        this.E = com.honeyspace.ui.common.parser.a.s(tVar, this, 26, 1);
        this.F = com.honeyspace.ui.common.parser.a.s(tVar, this, 27, 1);
        this.G = com.honeyspace.ui.common.parser.a.s(tVar, this, 28, 1);
        this.H = com.honeyspace.ui.common.parser.a.s(tVar, this, 29, 1);
        this.I = com.honeyspace.ui.common.parser.a.s(tVar, this, 30, 1);
        this.J = com.honeyspace.ui.common.parser.a.s(tVar, this, 31, 1);
        this.K = com.honeyspace.ui.common.parser.a.s(tVar, this, 32, 1);
        this.L = com.honeyspace.ui.common.parser.a.s(tVar, this, 33, 1);
        this.M = com.honeyspace.ui.common.parser.a.s(tVar, this, 34, 1);
        this.N = com.honeyspace.ui.common.parser.a.s(tVar, this, 35, 1);
        this.O = com.honeyspace.ui.common.parser.a.s(tVar, this, 36, 1);
        this.P = com.honeyspace.ui.common.parser.a.s(tVar, this, 37, 1);
        this.Q = com.honeyspace.ui.common.parser.a.s(tVar, this, 38, 1);
        this.R = com.honeyspace.ui.common.parser.a.s(tVar, this, 39, 1);
        this.S = com.honeyspace.ui.common.parser.a.s(tVar, this, 40, 1);
        this.T = com.honeyspace.ui.common.parser.a.s(tVar, this, 41, 1);
        this.U = com.honeyspace.ui.common.parser.a.s(tVar, this, 42, 1);
        this.V = com.honeyspace.ui.common.parser.a.s(tVar, this, 43, 1);
        this.W = com.honeyspace.ui.common.parser.a.s(tVar, this, 44, 1);
        this.X = com.honeyspace.ui.common.parser.a.s(tVar, this, 45, 1);
        this.Y = com.honeyspace.ui.common.parser.a.s(tVar, this, 46, 1);
        this.Z = com.honeyspace.ui.common.parser.a.s(tVar, this, 47, 1);
        this.f12338a0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 48, 1);
        this.f12342b0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 49, 1);
        this.f12346c0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 50, 1);
        this.f12350d0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 51, 1);
        this.f12354e0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 52, 1);
        this.f0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 53, 1);
        this.f12362g0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 54, 1);
        this.f12367h0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 55, 1);
        this.f12371i0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 56, 1);
        this.f12376j0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 57, 1);
        this.f12381k0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 58, 1);
        this.f12386l0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 59, 1);
        this.f12391m0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 60, 1);
        this.f12396n0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 61, 1);
        this.f12401o0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 62, 1);
        this.f12406p0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 63, 1);
        this.f12411q0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 64, 1);
        this.f12415r0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 65, 1);
        this.f12420s0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 66, 1);
        this.f12425t0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 67, 1);
        this.f12430u0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 68, 1);
        this.f12434v0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 69, 1);
        this.f12437w0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 70, 1);
        this.f12441x0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 71, 1);
        this.f12444y0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 72, 1);
        this.f12447z0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 73, 1);
        this.A0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 74, 1);
        this.B0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 75, 1);
        this.C0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 76, 1);
        this.D0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 77, 1);
        this.E0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 78, 1);
        this.F0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 79, 1);
        this.G0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 80, 1);
        this.H0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 82, 1);
        this.I0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 81, 1);
        this.J0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 83, 1);
        this.K0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 84, 1);
        this.L0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 85, 1);
        this.M0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 86, 1);
        this.N0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 87, 1);
        this.O0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 1, 1);
        this.Q0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 89, 1);
        this.R0 = DoubleCheck.provider(new j(tVar, this, 88, i6));
        DelegateFactory.setDelegate(this.P0, DoubleCheck.provider(new j(tVar, this, 0, i6)));
        this.S0 = new j(tVar, this, 94, i6);
        this.T0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 100, 1);
        this.U0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 101, 1);
        this.V0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 99, 1);
        this.W0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 98, 1);
        this.X0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 102, 1);
        this.Y0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 103, 1);
        this.Z0 = com.honeyspace.ui.common.parser.a.s(tVar, this, 97, 1);
        this.f12339a1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 104, 1);
        this.f12343b1 = new DelegateFactory();
        this.f12347c1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 105, 1);
        this.f12351d1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 106, 1);
        this.f12355e1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 107, 1);
        this.f12358f1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 111, 1);
        this.f12363g1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 110, 1);
        this.h1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 109, 1);
        this.f12372i1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 108, 1);
        this.f12377j1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 112, 1);
        this.f12382k1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 96, 1);
        this.f12387l1 = DoubleCheck.provider(new j(tVar, this, 114, i6));
        this.f12392m1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 115, 1);
        this.f12397n1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 116, 1);
        this.f12402o1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 113, 1);
        this.f12407p1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 117, 1);
        this.f12412q1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 118, 1);
        this.f12416r1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 95, 1);
        this.f12421s1 = new j(tVar, this, 93, i6);
        this.f12426t1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 92, 1);
        this.u1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 119, 1);
        DelegateFactory.setDelegate(this.f12343b1, DoubleCheck.provider(new j(tVar, this, 91, i6)));
        this.f12435v1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 120, 1);
        this.f12438w1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 90, 1);
        this.f12442x1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 121, 1);
        this.f12445y1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 123, 1);
        this.f12448z1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 122, 1);
        this.A1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 124, 1);
        this.B1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 127, 1);
        this.C1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 126, 1);
        this.D1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 129, 1);
        this.E1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 128, 1);
        this.F1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 130, 1);
        this.G1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 131, 1);
        this.H1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 125, 1);
        this.I1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 133, 1);
        this.J1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 132, 1);
        this.K1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 134, 1);
        this.L1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 137, 1);
        this.M1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 136, 1);
        this.N1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 135, 1);
        this.O1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 138, 1);
        this.P1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 139, 1);
        this.Q1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 140, 1);
        this.R1 = new j(tVar, this, 142, i6);
        this.S1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 145, 1);
        this.T1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 146, 1);
        this.U1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 147, 1);
        this.V1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 144, 1);
        this.W1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 148, 1);
        this.X1 = new j(tVar, this, 143, i6);
        this.Y1 = com.honeyspace.ui.common.parser.a.s(tVar, this, 150, 1);
        this.Z1 = new j(tVar, this, 149, i6);
        this.f12340a2 = new j(tVar, this, 151, i6);
        this.f12344b2 = new j(tVar, this, 152, i6);
        this.f12348c2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 154, 1);
        this.f12352d2 = new j(tVar, this, 153, i6);
        this.f12356e2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 156, 1);
        this.f12359f2 = new j(tVar, this, 155, i6);
        this.f12364g2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 158, 1);
        this.f12368h2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 159, 1);
        this.f12373i2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 160, 1);
        this.f12378j2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 161, 1);
        this.f12383k2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 162, 1);
        this.f12388l2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 163, 1);
        this.f12393m2 = new j(tVar, this, 157, i6);
        this.f12398n2 = new j(tVar, this, 164, i6);
        this.f12403o2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 167, 1);
        this.f12408p2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 166, 1);
        this.f12413q2 = new j(tVar, this, 165, i6);
        this.f12417r2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 169, 1);
        this.f12422s2 = new j(tVar, this, 168, i6);
        this.f12427t2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 171, 1);
        this.f12431u2 = new j(tVar, this, 170, i6);
        this.v2 = new j(tVar, this, 172, i6);
        this.w2 = new j(tVar, this, 173, i6);
        this.x2 = new j(tVar, this, 174, i6);
        this.y2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 177, 1);
        this.z2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 176, 1);
        this.A2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 178, 1);
        this.B2 = new j(tVar, this, 175, i6);
        this.C2 = com.honeyspace.ui.common.parser.a.s(tVar, this, GestureMotionDetector.DEGREE_180, 1);
        this.D2 = new j(tVar, this, 179, i6);
        this.E2 = new j(tVar, this, 181, i6);
        this.F2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 183, 1);
        this.G2 = new j(tVar, this, 182, i6);
        this.H2 = new j(tVar, this, 184, i6);
        this.I2 = new j(tVar, this, 185, i6);
        this.J2 = new j(tVar, this, 186, i6);
        this.K2 = new j(tVar, this, 187, i6);
        this.L2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 189, 1);
        this.M2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 190, 1);
        this.N2 = new j(tVar, this, 188, i6);
        this.O2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 194, 1);
        this.P2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 193, 1);
        this.Q2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 192, 1);
        this.R2 = new j(tVar, this, 191, i6);
        this.S2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 196, 1);
        this.T2 = new j(tVar, this, 195, i6);
        this.U2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 198, 1);
        this.V2 = new j(tVar, this, 197, i6);
        this.W2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 200, 1);
        this.X2 = new j(tVar, this, 199, i6);
        this.Y2 = new j(tVar, this, HttpStatusCodes.STATUS_CODE_CREATED, i6);
        this.Z2 = com.honeyspace.ui.common.parser.a.s(tVar, this, 203, 1);
        this.a3 = new j(tVar, this, HttpStatusCodes.STATUS_CODE_ACCEPTED, i6);
        this.b3 = new j(tVar, this, HttpStatusCodes.STATUS_CODE_NO_CONTENT, i6);
        this.c3 = com.honeyspace.ui.common.parser.a.s(tVar, this, 206, 1);
        this.d3 = new j(tVar, this, 205, i6);
        this.e3 = com.honeyspace.ui.common.parser.a.s(tVar, this, 209, 1);
        this.f12360f3 = com.honeyspace.ui.common.parser.a.s(tVar, this, 210, 1);
        this.f12365g3 = com.honeyspace.ui.common.parser.a.s(tVar, this, 208, 1);
        this.f12369h3 = com.honeyspace.ui.common.parser.a.s(tVar, this, 211, 1);
        this.f12374i3 = new j(tVar, this, 207, i6);
        this.f12379j3 = new j(tVar, this, 212, i6);
        this.f12384k3 = new j(tVar, this, 213, i6);
        this.f12389l3 = new j(tVar, this, 214, i6);
        this.f12394m3 = com.honeyspace.ui.common.parser.a.s(tVar, this, 141, 1);
        this.f12399n3 = com.honeyspace.ui.common.parser.a.s(tVar, this, 216, 1);
        this.f12404o3 = com.honeyspace.ui.common.parser.a.s(tVar, this, 215, 1);
        this.f12409p3 = com.honeyspace.ui.common.parser.a.s(tVar, this, 217, 1);
        this.q3 = com.honeyspace.ui.common.parser.a.s(tVar, this, 218, 1);
        this.f12418r3 = com.honeyspace.ui.common.parser.a.s(tVar, this, 219, 1);
        this.f12423s3 = com.honeyspace.ui.common.parser.a.s(tVar, this, 220, 1);
        this.f12428t3 = com.honeyspace.ui.common.parser.a.s(tVar, this, 221, 1);
        this.f12432u3 = com.honeyspace.ui.common.parser.a.s(tVar, this, 222, 1);
        this.f12436v3 = com.honeyspace.ui.common.parser.a.s(tVar, this, 223, 1);
        this.f12439w3 = com.honeyspace.ui.common.parser.a.s(tVar, this, 224, 1);
    }

    public static void A0(q qVar, com.honeyspace.core.repository.k0 k0Var) {
        k0Var.spaceListDB = (SpaceListDB) qVar.f12357f.D1.get();
    }

    public static void B0(q qVar, HotseatViewModel hotseatViewModel) {
        hotseatViewModel.displayHelper = (DisplayHelper) qVar.f12357f.f12518q.get();
        hotseatViewModel.whiteBgColorUpdater = (WhiteBgColorUpdater) qVar.J1.get();
        hotseatViewModel.folderStyle = (FolderStyle) qVar.f12377j1.get();
    }

    public static void C0(q qVar, xf.p pVar) {
        ViewModelOwnerHoneySpace_MembersInjector.injectSpaceViewModelStoreOwner(pVar, (HoneyViewModelStoreOwner) qVar.f12339a1.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneyFactory(pVar, (HoneyFactory) qVar.f12343b1.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneyScreenManager(pVar, (HoneyScreenManager) qVar.P0.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneyActionController(pVar, (HoneyActionController) qVar.f12347c1.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneySystemController(pVar, (HoneySystemController) qVar.R0.get());
        HoneySpaceUIComponent_MembersInjector.injectOmcOperator(pVar, (OpenMarketCustomizationOperator) qVar.X0.get());
        HoneySpaceUIComponent_MembersInjector.injectAutoInstallsLayout(pVar, qVar.V0());
        HoneySpaceUIComponent_MembersInjector.injectSystemController(pVar, (HoneySystemController) qVar.R0.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneySpaceScope(pVar, (CoroutineScope) qVar.H0.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneySpaceSingleDispatcher(pVar, (ExecutorCoroutineDispatcher) qVar.f12351d1.get());
        HoneySpaceUIComponent_MembersInjector.injectInflateDispatcher(pVar, (ExecutorCoroutineDispatcher) qVar.f12355e1.get());
        HoneySpaceUIComponent_MembersInjector.injectDbDispatcher(pVar, (ExecutorCoroutineDispatcher) qVar.U0.get());
        t tVar = qVar.f12357f;
        HoneySpaceUIComponent_MembersInjector.injectMainDispatcher(pVar, CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar.f12461c));
        HoneySpaceUIComponent_MembersInjector.injectHoneySystemSource(pVar, (HoneySystemSource) tVar.E.get());
        HoneySpaceUIComponent_MembersInjector.injectQuickOptionUtil(pVar, (QuickOptionUtil) qVar.f12372i1.get());
        HoneySpaceUIComponent_MembersInjector.injectDvfsManager(pVar, (DvfsManager) tVar.f0.get());
        HoneySpaceUIComponent_MembersInjector.injectRestoredAppLauncher(pVar, qVar.X0());
        HoneySpaceUIComponent_MembersInjector.injectFolderStyle(pVar, (FolderStyle) qVar.f12377j1.get());
        HoneySpaceUIComponent_MembersInjector.injectShortcutDataSource(pVar, (ShortcutDataSource) tVar.D.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneySpaceInfo(pVar, qVar.f12337a);
        HoneySpaceUIComponent_MembersInjector.injectHoneyDataSource(pVar, (HoneyDataSource) qVar.W0.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneySharedData(pVar, (HoneySharedData) qVar.O0.get());
        HoneySpaceUIComponent_MembersInjector.injectBackgroundManager(pVar, (BackgroundManager) tVar.h1.get());
        HoneySpaceUIComponent_MembersInjector.injectDeviceStatusSource(pVar, (DeviceStatusSource) tVar.w.get());
        HoneySpaceUIComponent_MembersInjector.injectBroadcastDispatcher(pVar, (BroadcastDispatcher) tVar.A.get());
    }

    public static void D0(q qVar, ResizableFrameHolder resizableFrameHolder) {
        ResizableFrameHolder_MembersInjector.injectWidgetSizeUtil(resizableFrameHolder, (WidgetSizeUtil) qVar.M1.get());
        ResizableFrameHolder_MembersInjector.injectQuickOptionUtil(resizableFrameHolder, (QuickOptionUtil) qVar.f12372i1.get());
    }

    public static void E0(q qVar, dc.r rVar) {
        rVar.displayHelper = (DisplayHelper) qVar.f12357f.f12518q.get();
    }

    public static void F0(q qVar, RunningTaskViewModel runningTaskViewModel) {
        runningTaskViewModel.displayHelper = (DisplayHelper) qVar.f12357f.f12518q.get();
    }

    public static void G0(q qVar, TaskbarControllerImpl taskbarControllerImpl) {
        TaskbarControllerImpl_MembersInjector.injectHoneySpaceManager(taskbarControllerImpl, (HoneySpaceManager) qVar.f12438w1.get());
    }

    public static void H0(q qVar, TaskbarTips taskbarTips) {
        TaskbarTips_MembersInjector.injectTaskbarUtil(taskbarTips, (TaskbarUtil) qVar.B1.get());
    }

    public static PackageEventOperator I0(q qVar) {
        qVar.getClass();
        t tVar = qVar.f12357f;
        Context contextProvideContext = ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a);
        HoneySystemSource honeySystemSource = (HoneySystemSource) tVar.E.get();
        HoneySpacePackageSource honeySpacePackageSource = (HoneySpacePackageSource) qVar.f12448z1.get();
        BadgeDataSource badgeDataSource = (BadgeDataSource) tVar.O0.get();
        AppTimerDataSource appTimerDataSource = (AppTimerDataSource) tVar.G1.get();
        CoroutineModule coroutineModule = tVar.f12461c;
        return new PackageEventOperator(contextProvideContext, honeySystemSource, honeySpacePackageSource, badgeDataSource, appTimerDataSource, CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(coroutineModule), (CoroutineScope) qVar.H0.get(), (ShortcutDataSource) tVar.D.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(coroutineModule), (GlobalSettingsDataSource) tVar.f12522r.get(), (HoneyDataSource) qVar.W0.get(), qVar.f12337a);
    }

    public static PackageEventOperator J0(q qVar) {
        qVar.getClass();
        t tVar = qVar.f12357f;
        Context contextProvideContext = ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a);
        HoneySystemSource honeySystemSource = (HoneySystemSource) tVar.E.get();
        HoneySpacePackageSource honeySpacePackageSource = (HoneySpacePackageSource) qVar.f12448z1.get();
        BadgeDataSource badgeDataSource = (BadgeDataSource) tVar.O0.get();
        AppTimerDataSource appTimerDataSource = (AppTimerDataSource) tVar.G1.get();
        CoroutineModule coroutineModule = tVar.f12461c;
        return new PackageEventOperator(contextProvideContext, honeySystemSource, honeySpacePackageSource, badgeDataSource, appTimerDataSource, CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(coroutineModule), (CoroutineScope) qVar.H0.get(), (ShortcutDataSource) tVar.D.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(coroutineModule), (GlobalSettingsDataSource) tVar.f12522r.get(), (HoneyDataSource) qVar.W0.get(), qVar.f12337a);
    }

    public static PackageEventOperator K0(q qVar) {
        qVar.getClass();
        t tVar = qVar.f12357f;
        Context contextProvideContext = ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a);
        HoneySystemSource honeySystemSource = (HoneySystemSource) tVar.E.get();
        HoneySpacePackageSource honeySpacePackageSource = (HoneySpacePackageSource) qVar.f12448z1.get();
        BadgeDataSource badgeDataSource = (BadgeDataSource) tVar.O0.get();
        AppTimerDataSource appTimerDataSource = (AppTimerDataSource) tVar.G1.get();
        CoroutineModule coroutineModule = tVar.f12461c;
        return new PackageEventOperator(contextProvideContext, honeySystemSource, honeySpacePackageSource, badgeDataSource, appTimerDataSource, CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(coroutineModule), (CoroutineScope) qVar.H0.get(), (ShortcutDataSource) tVar.D.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(coroutineModule), (GlobalSettingsDataSource) tVar.f12522r.get(), (HoneyDataSource) qVar.W0.get(), qVar.f12337a);
    }

    public static PackageEventOperator L0(q qVar) {
        qVar.getClass();
        t tVar = qVar.f12357f;
        Context contextProvideContext = ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a);
        HoneySystemSource honeySystemSource = (HoneySystemSource) tVar.E.get();
        HoneySpacePackageSource honeySpacePackageSource = (HoneySpacePackageSource) qVar.f12448z1.get();
        BadgeDataSource badgeDataSource = (BadgeDataSource) tVar.O0.get();
        AppTimerDataSource appTimerDataSource = (AppTimerDataSource) tVar.G1.get();
        CoroutineModule coroutineModule = tVar.f12461c;
        return new PackageEventOperator(contextProvideContext, honeySystemSource, honeySpacePackageSource, badgeDataSource, appTimerDataSource, CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(coroutineModule), (CoroutineScope) qVar.H0.get(), (ShortcutDataSource) tVar.D.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(coroutineModule), (GlobalSettingsDataSource) tVar.f12522r.get(), (HoneyDataSource) qVar.W0.get(), qVar.f12337a);
    }

    public static PackageEventOperator M0(q qVar) {
        qVar.getClass();
        t tVar = qVar.f12357f;
        Context contextProvideContext = ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a);
        HoneySystemSource honeySystemSource = (HoneySystemSource) tVar.E.get();
        HoneySpacePackageSource honeySpacePackageSource = (HoneySpacePackageSource) qVar.f12448z1.get();
        BadgeDataSource badgeDataSource = (BadgeDataSource) tVar.O0.get();
        AppTimerDataSource appTimerDataSource = (AppTimerDataSource) tVar.G1.get();
        CoroutineModule coroutineModule = tVar.f12461c;
        return new PackageEventOperator(contextProvideContext, honeySystemSource, honeySpacePackageSource, badgeDataSource, appTimerDataSource, CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(coroutineModule), (CoroutineScope) qVar.H0.get(), (ShortcutDataSource) tVar.D.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(coroutineModule), (GlobalSettingsDataSource) tVar.f12522r.get(), (HoneyDataSource) qVar.W0.get(), qVar.f12337a);
    }

    public static PackageEventOperator N0(q qVar) {
        qVar.getClass();
        t tVar = qVar.f12357f;
        Context contextProvideContext = ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a);
        HoneySystemSource honeySystemSource = (HoneySystemSource) tVar.E.get();
        HoneySpacePackageSource honeySpacePackageSource = (HoneySpacePackageSource) qVar.f12448z1.get();
        BadgeDataSource badgeDataSource = (BadgeDataSource) tVar.O0.get();
        AppTimerDataSource appTimerDataSource = (AppTimerDataSource) tVar.G1.get();
        CoroutineModule coroutineModule = tVar.f12461c;
        return new PackageEventOperator(contextProvideContext, honeySystemSource, honeySpacePackageSource, badgeDataSource, appTimerDataSource, CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(coroutineModule), (CoroutineScope) qVar.H0.get(), (ShortcutDataSource) tVar.D.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(coroutineModule), (GlobalSettingsDataSource) tVar.f12522r.get(), (HoneyDataSource) qVar.W0.get(), qVar.f12337a);
    }

    public static PackageEventOperator O0(q qVar) {
        qVar.getClass();
        t tVar = qVar.f12357f;
        Context contextProvideContext = ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a);
        HoneySystemSource honeySystemSource = (HoneySystemSource) tVar.E.get();
        HoneySpacePackageSource honeySpacePackageSource = (HoneySpacePackageSource) qVar.f12448z1.get();
        BadgeDataSource badgeDataSource = (BadgeDataSource) tVar.O0.get();
        AppTimerDataSource appTimerDataSource = (AppTimerDataSource) tVar.G1.get();
        CoroutineModule coroutineModule = tVar.f12461c;
        return new PackageEventOperator(contextProvideContext, honeySystemSource, honeySpacePackageSource, badgeDataSource, appTimerDataSource, CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(coroutineModule), (CoroutineScope) qVar.H0.get(), (ShortcutDataSource) tVar.D.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(coroutineModule), (GlobalSettingsDataSource) tVar.f12522r.get(), (HoneyDataSource) qVar.W0.get(), qVar.f12337a);
    }

    public static cc.c P0(q qVar) {
        HoneySharedData honeySharedData = (HoneySharedData) qVar.O0.get();
        t tVar = qVar.f12357f;
        return new cc.c(honeySharedData, (SALogging) tVar.f12462c0.get(), ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) qVar.H0.get());
    }

    public static o9.p Q0(q qVar) {
        t tVar = qVar.f12357f;
        return new o9.p((HoneySystemSource) tVar.E.get(), (HoneyDataSource) qVar.W0.get(), (f9.f) qVar.f12364g2.get(), (o9.q) tVar.V1.get());
    }

    public static o9.k0 R0(q qVar) {
        t tVar = qVar.f12357f;
        return new o9.k0(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (l9.b) qVar.C2.get(), (o9.q) tVar.V1.get());
    }

    public static SpaceDataInjector S0(q qVar) {
        SpaceDataInjector spaceDataInjectorNewInstance = SpaceDataInjector_Factory.newInstance((HoneyDataSource) qVar.W0.get());
        SpaceDataInjector_MembersInjector.injectGeneratedComponentManager(spaceDataInjectorNewInstance, (HoneyGeneratedComponentManager) qVar.f12357f.f12537v.get());
        return spaceDataInjectorNewInstance;
    }

    public static StkOperator T0(q qVar) {
        qVar.getClass();
        return new StkOperator(ApplicationContextModule_ProvideContextFactory.provideContext(qVar.f12357f.f12453a));
    }

    public static s8.t U0(q qVar) {
        qVar.getClass();
        s8.t tVar = new s8.t();
        tVar.transitionManager = (ShellTransitionManager) qVar.Q0.get();
        return tVar;
    }

    public static dj.y k0(q qVar) {
        t tVar = qVar.f12357f;
        Context contextProvideContext = ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a);
        IconItemDataCreator iconItemDataCreator = (IconItemDataCreator) tVar.P0.get();
        RecentTaskDataSource recentTaskDataSource = (RecentTaskDataSource) tVar.S.get();
        ti.w wVar = (ti.w) tVar.U0.get();
        ui.b bVar = (ui.b) tVar.M1.get();
        ItemFactory itemFactory = new ItemFactory();
        ApplicationContextModule applicationContextModule = tVar.f12453a;
        ti.b0 b0Var = new ti.b0(ApplicationContextModule_ProvideContextFactory.provideContext(applicationContextModule), new ti.e0(ApplicationContextModule_ProvideContextFactory.provideContext(applicationContextModule), new ItemFactory(), (pi.k) tVar.X0.get()), (GlobalSettingsDataSource) tVar.f12522r.get());
        HoneySystemSource honeySystemSource = (HoneySystemSource) tVar.E.get();
        GlobalSettingsDataSource globalSettingsDataSource = (GlobalSettingsDataSource) tVar.f12522r.get();
        AppItemCreator appItemCreator = (AppItemCreator) qVar.S1.get();
        HoneySpacePackageSource honeySpacePackageSource = (HoneySpacePackageSource) qVar.f12448z1.get();
        CoroutineScope coroutineScope = (CoroutineScope) qVar.H0.get();
        CoroutineModule coroutineModule = tVar.f12461c;
        return new dj.y(contextProvideContext, iconItemDataCreator, recentTaskDataSource, wVar, bVar, itemFactory, b0Var, honeySystemSource, globalSettingsDataSource, appItemCreator, honeySpacePackageSource, coroutineScope, CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(coroutineModule), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(coroutineModule), (gi.l) tVar.V0.get());
    }

    public static s9.i0 l0(q qVar) {
        t tVar = qVar.f12357f;
        return new s9.i0(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), new s9.g(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (HoneySystemSource) tVar.E.get(), (f9.f) qVar.f12364g2.get(), new w9.i(), (GlobalSettingsDataSource) tVar.f12522r.get()), new s9.e((o9.n) qVar.f12368h2.get(), (HoneyDataSource) qVar.W0.get(), (HoneySystemController) qVar.R0.get(), (QuickOptionUtil) qVar.f12372i1.get(), (o9.h) qVar.f12373i2.get(), (o9.m) qVar.f12378j2.get(), (y9.b) qVar.f12383k2.get(), (o9.c) qVar.f12388l2.get(), (k2) tVar.f12491j0.get(), (p1) tVar.f12535u0.get(), (u0) tVar.U1.get(), (f9.f0) tVar.f12546y0.get()), (p1) tVar.f12535u0.get(), new w9.d(new w9.f()), (ShortcutDataSource) tVar.D.get());
    }

    public static ChangeDialer m0(q qVar) {
        qVar.getClass();
        return new ChangeDialer(ApplicationContextModule_ProvideContextFactory.provideContext(qVar.f12357f.f12453a), qVar.f12337a);
    }

    public static q7.i0 o0(q qVar) {
        qVar.getClass();
        k9.c.i(36, "expectedSize");
        j6.d dVar = new j6.d(36);
        dVar.c("com.honeyspace.ui.honeypots.applist.viewmodel.ApplistSharedViewModel", qVar.R1);
        dVar.c("com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel", qVar.X1);
        dVar.c("com.samsung.app.honeyspace.edge.appsedge.ui.folder.viewmodel.AppsEdgeFolderViewModel", qVar.Z1);
        dVar.c("com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel", qVar.f12340a2);
        dVar.c("com.honeyspace.ui.honeypots.appspicker.viewmodel.AppsPickerViewModel", qVar.f12344b2);
        dVar.c("com.honeyspace.ui.honeypots.appscreen.viewmodel.AppscreenViewModel", qVar.f12352d2);
        dVar.c("com.samsung.app.honeyspace.edge.appsedge.ui.setting.viewmodel.AvailableListViewModel", qVar.f12359f2);
        dVar.c("com.honeyspace.search.ui.honeypot.presentation.content.ContentsViewModel", qVar.f12393m2);
        dVar.c("com.honeyspace.ui.honeypots.folder.viewmodel.FolderSharedViewModel", qVar.f12398n2);
        dVar.c("com.honeyspace.ui.honeypots.folder.viewmodel.FolderViewModel", qVar.f12413q2);
        dVar.c("com.samsung.app.honeyspace.edge.fromrecent.viewmodel.FromRecentViewModel", qVar.f12422s2);
        dVar.c("com.honeyspace.ui.honeypots.history.viewmodel.HistoryViewModel", qVar.f12431u2);
        dVar.c("com.honeyspace.ui.honeypots.homescreen.viewmodel.HomeGridViewModel", qVar.v2);
        dVar.c("com.honeyspace.ui.honeypots.homescreen.viewmodel.HomescreenViewModel", qVar.w2);
        dVar.c("com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatSharedViewModel", qVar.x2);
        dVar.c("com.honeyspace.ui.honeypots.hotseat.viewmodel.HotseatViewModel", qVar.B2);
        dVar.c("com.honeyspace.search.ui.honeypot.presentation.input.InputViewModel", qVar.D2);
        dVar.c("com.honeyspace.ui.honeypots.overlayapps.viewmodel.OverlayAppsViewModel", qVar.E2);
        dVar.c("com.honeyspace.ui.honeypots.recentscreen.viewmodel.RecentscreenViewModel", qVar.G2);
        dVar.c("com.honeyspace.ui.honeypots.hotseat.viewmodel.RunningTaskViewModel", qVar.H2);
        dVar.c("com.honeyspace.ui.honeypots.appscreen.viewmodel.ScreenGridViewModel", qVar.I2);
        dVar.c("com.honeyspace.ui.honeypots.folder.viewmodel.SpaceSharedViewModel", qVar.J2);
        dVar.c("com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetSharedViewModel", qVar.K2);
        dVar.c("com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel", qVar.N2);
        dVar.c("com.honeyspace.ui.honeypots.suggestedapps.viewmodel.SuggestedAppsViewModel", qVar.R2);
        dVar.c("com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskListViewModel", qVar.T2);
        dVar.c("com.honeyspace.ui.honeypots.taskswitcher.viewmodel.TaskSwitcherViewModel", qVar.V2);
        dVar.c("com.honeyspace.ui.honeypots.tasklist.viewmodel.TaskViewModel", qVar.X2);
        dVar.c("com.honeyspace.ui.honeypots.taskbar.viewmodel.TaskbarViewModel", qVar.Y2);
        dVar.c("com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetExpandViewModel", qVar.a3);
        dVar.c("com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListSpaceViewModel", qVar.b3);
        dVar.c("com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel", qVar.d3);
        dVar.c("com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel", qVar.f12374i3);
        dVar.c("com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceSharedViewModel", qVar.f12379j3);
        dVar.c("com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceSpaceSharedViewModel", qVar.f12384k3);
        dVar.c("com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel", qVar.f12389l3);
        return dVar.a();
    }

    public static void p0(q qVar, AppItemCreator appItemCreator) {
        t tVar = qVar.f12357f;
        AppItemCreator_MembersInjector.injectIconItemDataCreator(appItemCreator, (IconItemDataCreator) tVar.P0.get());
        AppItemCreator_MembersInjector.injectOmcOperator(appItemCreator, (OpenMarketCustomizationOperator) qVar.X0.get());
        AppItemCreator_MembersInjector.injectAutoInstallsLayout(appItemCreator, qVar.V0());
        AppItemCreator_MembersInjector.injectHoneySystemSource(appItemCreator, (HoneySystemSource) tVar.E.get());
        AppItemCreator_MembersInjector.injectHoneyDataSource(appItemCreator, (HoneyDataSource) qVar.W0.get());
        AppItemCreator_MembersInjector.injectInstallSessionHelper(appItemCreator, (InstallSessionHelper) tVar.A0.get());
        AppItemCreator_MembersInjector.injectContainerDataRetriever(appItemCreator, (ContainerDataRetriever) qVar.L1.get());
        AppItemCreator_MembersInjector.injectDenyIconDataSource(appItemCreator, (DenyIconDataSource) tVar.f12458b0.get());
        AppItemCreator_MembersInjector.injectContext(appItemCreator, ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
        AppItemCreator_MembersInjector.injectScope(appItemCreator, (CoroutineScope) qVar.H0.get());
        AppItemCreator_MembersInjector.injectDefaultDispatcher(appItemCreator, CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(tVar.f12461c));
    }

    public static void q0(q qVar, ApplistSharedViewModel applistSharedViewModel) {
        applistSharedViewModel.deviceStatusSource = (DeviceStatusSource) qVar.f12357f.w.get();
    }

    public static void r0(q qVar, ApplistViewModel applistViewModel) {
        applistViewModel.folderStyle = (FolderStyle) qVar.f12377j1.get();
        applistViewModel.clipDataHelper = (ClipDataHelper) qVar.f12363g1.get();
    }

    public static void s0(q qVar, AppsEdgeViewModel appsEdgeViewModel) {
        appsEdgeViewModel.folderStyle = (FolderStyle) qVar.f12377j1.get();
        appsEdgeViewModel.deviceStatusSource = (DeviceStatusSource) qVar.f12357f.w.get();
    }

    public static void t0(q qVar, AppscreenViewModel appscreenViewModel) {
        appscreenViewModel.appscreenSALogging = (ta.d) qVar.f12348c2.get();
    }

    public static void u0(q qVar, AvailableListViewModel availableListViewModel) {
        availableListViewModel.settingUtils = (pi.k) qVar.f12357f.X0.get();
    }

    public static void v0(q qVar, DeepShortcutImpl deepShortcutImpl) {
        DeepShortcutImpl_MembersInjector.injectClipDataHelper(deepShortcutImpl, (ClipDataHelper) qVar.f12363g1.get());
    }

    public static void w0(q qVar, vf.f fVar) {
        ViewModelOwnerHoneySpace_MembersInjector.injectSpaceViewModelStoreOwner(fVar, (HoneyViewModelStoreOwner) qVar.f12339a1.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneyFactory(fVar, (HoneyFactory) qVar.f12343b1.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneyScreenManager(fVar, (HoneyScreenManager) qVar.P0.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneyActionController(fVar, (HoneyActionController) qVar.f12347c1.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneySystemController(fVar, (HoneySystemController) qVar.R0.get());
        HoneySpaceUIComponent_MembersInjector.injectOmcOperator(fVar, (OpenMarketCustomizationOperator) qVar.X0.get());
        HoneySpaceUIComponent_MembersInjector.injectAutoInstallsLayout(fVar, qVar.V0());
        HoneySpaceUIComponent_MembersInjector.injectSystemController(fVar, (HoneySystemController) qVar.R0.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneySpaceScope(fVar, (CoroutineScope) qVar.H0.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneySpaceSingleDispatcher(fVar, (ExecutorCoroutineDispatcher) qVar.f12351d1.get());
        HoneySpaceUIComponent_MembersInjector.injectInflateDispatcher(fVar, (ExecutorCoroutineDispatcher) qVar.f12355e1.get());
        HoneySpaceUIComponent_MembersInjector.injectDbDispatcher(fVar, (ExecutorCoroutineDispatcher) qVar.U0.get());
        t tVar = qVar.f12357f;
        HoneySpaceUIComponent_MembersInjector.injectMainDispatcher(fVar, CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar.f12461c));
        HoneySpaceUIComponent_MembersInjector.injectHoneySystemSource(fVar, (HoneySystemSource) tVar.E.get());
        HoneySpaceUIComponent_MembersInjector.injectQuickOptionUtil(fVar, (QuickOptionUtil) qVar.f12372i1.get());
        HoneySpaceUIComponent_MembersInjector.injectDvfsManager(fVar, (DvfsManager) tVar.f0.get());
        HoneySpaceUIComponent_MembersInjector.injectRestoredAppLauncher(fVar, qVar.X0());
        HoneySpaceUIComponent_MembersInjector.injectFolderStyle(fVar, (FolderStyle) qVar.f12377j1.get());
        HoneySpaceUIComponent_MembersInjector.injectShortcutDataSource(fVar, (ShortcutDataSource) tVar.D.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneySpaceInfo(fVar, qVar.f12337a);
        HoneySpaceUIComponent_MembersInjector.injectHoneyDataSource(fVar, (HoneyDataSource) qVar.W0.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneySharedData(fVar, (HoneySharedData) qVar.O0.get());
        HoneySpaceUIComponent_MembersInjector.injectBackgroundManager(fVar, (BackgroundManager) tVar.h1.get());
        HoneySpaceUIComponent_MembersInjector.injectDeviceStatusSource(fVar, (DeviceStatusSource) tVar.w.get());
        HoneySpaceUIComponent_MembersInjector.injectBroadcastDispatcher(fVar, (BroadcastDispatcher) tVar.A.get());
    }

    public static void x0(q qVar, HistoryViewModel historyViewModel) {
        historyViewModel.taskbarRecentTips = (TaskbarRecentTips) qVar.P1.get();
    }

    public static void y0(q qVar, HomeGridViewModel homeGridViewModel) {
        homeGridViewModel.accessibilityUtils = (AccessibilityUtils) qVar.f12357f.f12478g0.get();
        homeGridViewModel.coverSyncHelper = (CoverSyncHelper) qVar.Y0.get();
    }

    public static void z0(q qVar, wf.f fVar) {
        ViewModelOwnerHoneySpace_MembersInjector.injectSpaceViewModelStoreOwner(fVar, (HoneyViewModelStoreOwner) qVar.f12339a1.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneyFactory(fVar, (HoneyFactory) qVar.f12343b1.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneyScreenManager(fVar, (HoneyScreenManager) qVar.P0.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneyActionController(fVar, (HoneyActionController) qVar.f12347c1.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneySystemController(fVar, (HoneySystemController) qVar.R0.get());
        HoneySpaceUIComponent_MembersInjector.injectOmcOperator(fVar, (OpenMarketCustomizationOperator) qVar.X0.get());
        HoneySpaceUIComponent_MembersInjector.injectAutoInstallsLayout(fVar, qVar.V0());
        HoneySpaceUIComponent_MembersInjector.injectSystemController(fVar, (HoneySystemController) qVar.R0.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneySpaceScope(fVar, (CoroutineScope) qVar.H0.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneySpaceSingleDispatcher(fVar, (ExecutorCoroutineDispatcher) qVar.f12351d1.get());
        HoneySpaceUIComponent_MembersInjector.injectInflateDispatcher(fVar, (ExecutorCoroutineDispatcher) qVar.f12355e1.get());
        HoneySpaceUIComponent_MembersInjector.injectDbDispatcher(fVar, (ExecutorCoroutineDispatcher) qVar.U0.get());
        t tVar = qVar.f12357f;
        HoneySpaceUIComponent_MembersInjector.injectMainDispatcher(fVar, CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(tVar.f12461c));
        HoneySpaceUIComponent_MembersInjector.injectHoneySystemSource(fVar, (HoneySystemSource) tVar.E.get());
        HoneySpaceUIComponent_MembersInjector.injectQuickOptionUtil(fVar, (QuickOptionUtil) qVar.f12372i1.get());
        HoneySpaceUIComponent_MembersInjector.injectDvfsManager(fVar, (DvfsManager) tVar.f0.get());
        HoneySpaceUIComponent_MembersInjector.injectRestoredAppLauncher(fVar, qVar.X0());
        HoneySpaceUIComponent_MembersInjector.injectFolderStyle(fVar, (FolderStyle) qVar.f12377j1.get());
        HoneySpaceUIComponent_MembersInjector.injectShortcutDataSource(fVar, (ShortcutDataSource) tVar.D.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneySpaceInfo(fVar, qVar.f12337a);
        HoneySpaceUIComponent_MembersInjector.injectHoneyDataSource(fVar, (HoneyDataSource) qVar.W0.get());
        HoneySpaceUIComponent_MembersInjector.injectHoneySharedData(fVar, (HoneySharedData) qVar.O0.get());
        HoneySpaceUIComponent_MembersInjector.injectBackgroundManager(fVar, (BackgroundManager) tVar.h1.get());
        HoneySpaceUIComponent_MembersInjector.injectDeviceStatusSource(fVar, (DeviceStatusSource) tVar.w.get());
        HoneySpaceUIComponent_MembersInjector.injectBroadcastDispatcher(fVar, (BroadcastDispatcher) tVar.A.get());
    }

    public final AutoInstallsLayout V0() {
        t tVar = this.f12357f;
        return new AutoInstallsLayout(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (InstallSessionHelper) tVar.A0.get());
    }

    public final com.honeyspace.core.repository.j W0() {
        t tVar = this.f12357f;
        return new com.honeyspace.core.repository.j(ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) tVar.f12498l.get(), CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(tVar.f12461c), new s2((HoneyDataSource) this.W0.get(), ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a), (CoroutineScope) this.H0.get(), this.f12337a), (HoneyDataSource) this.W0.get(), (DeviceStatusSource) tVar.w.get(), this.f12337a, (SpaceListDB) tVar.D1.get(), (ShortcutDataSource) tVar.D.get());
    }

    public final RestoredAppLauncher X0() {
        t tVar = this.f12357f;
        return new RestoredAppLauncher((InstallSessionHelper) tVar.A0.get(), ApplicationContextModule_ProvideContextFactory.provideContext(tVar.f12453a));
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final AppTimerDataSource getAppTimerDataSource() {
        return (AppTimerDataSource) this.f12357f.G1.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final ApplistPostPositionOperator getApplistPostPositionOperator() {
        return (ApplistPostPositionOperator) this.f12357f.C1.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final BackgroundManager getBackgroundManager() {
        return (BackgroundManager) this.f12357f.h1.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final BackgroundUtils getBackgroundUtils() {
        return (BackgroundUtils) this.f12357f.f12454a0.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final BadgeDataSource getBadgeDataSource() {
        return (BadgeDataSource) this.f12357f.O0.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final BroadcastDispatcher getBroadcastDispatcher() {
        return (BroadcastDispatcher) this.f12357f.A.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final CommonSettingsDataSource getCommonSettingsDataSource() {
        return (CommonSettingsDataSource) this.f12357f.f12542x.get();
    }

    @Override // com.honeyspace.common.di.HoneySpaceComponentEntryPoint
    public final CoverSyncHelper getCoverSyncHelper() {
        return (CoverSyncHelper) this.Y0.get();
    }

    @Override // com.honeyspace.ui.common.taskbar.DataParserEntryPoint
    public final DataParser getDataParser() {
        return (DataParser) this.Z0.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final DataSanitizer getDataSanitizer() {
        return W0();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final DeepShortcut getDeepShortcut() {
        return (DeepShortcut) this.h1.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final DenyIconDataSource getDenyIconDataSource() {
        return (DenyIconDataSource) this.f12357f.f12458b0.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies, com.honeyspace.common.di.HoneySpaceComponentEntryPoint
    public final DeviceStatusSource getDeviceStatusSource() {
        return (DeviceStatusSource) this.f12357f.w.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final ExternalMethodEventSource getExternalMethodEventSource() {
        return (ExternalMethodEventSource) this.f12357f.X.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final GamePackageSource getGamePackageSource() {
        return (GamePackageSource) this.f12357f.F1.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final GlobalSettingsDataSource getGlobalSettingsDataSource() {
        return (GlobalSettingsDataSource) this.f12357f.f12522r.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final HPluginManager getHPluginManager() {
        return (HPluginManager) this.f12357f.M.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final HoneyActionController getHoneyActionController() {
        return (HoneyActionController) this.f12347c1.get();
    }

    @Override // com.honeyspace.ui.common.quickoption.WidgetSettingEntryPoint
    public final HoneyAppWidgetHostHolder getHoneyAppWidgetHostHolder() {
        return (HoneyAppWidgetHostHolder) this.f12397n1.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies, com.honeyspace.common.di.HoneySpaceComponentEntryPoint
    public final HoneyDataSource getHoneyDataSource() {
        return (HoneyDataSource) this.W0.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final HoneyFactory getHoneyFactory() {
        return (HoneyFactory) this.f12343b1.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final HoneyGeneratedComponentManager getHoneyGeneratedComponentManager() {
        return (HoneyGeneratedComponentManager) this.f12357f.f12537v.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies, com.honeyspace.common.di.HoneySpaceComponentEntryPoint
    public final HoneyScreenManager getHoneyScreenManager() {
        return (HoneyScreenManager) this.P0.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies, com.honeyspace.common.di.HoneySpaceComponentEntryPoint, com.honeyspace.ui.common.intelligentPlatform.HoneySpaceScopeEntryPoint
    public final HoneySharedData getHoneySharedData() {
        return (HoneySharedData) this.O0.get();
    }

    @Override // com.honeyspace.common.di.HoneySpaceComponentEntryPoint, com.honeyspace.ui.common.dump.HoneySpaceInfoEntryPoint
    public final HoneySpaceInfo getHoneySpaceInfo() {
        return this.f12337a;
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies, com.honeyspace.ui.common.model.HoneySpacePackageSourceEntryPoint
    public final HoneySpacePackageSource getHoneySpacePackageSource() {
        return (HoneySpacePackageSource) this.f12448z1.get();
    }

    @Override // com.honeyspace.ui.common.intelligentPlatform.HoneySpaceScopeEntryPoint
    public final CoroutineScope getHoneySpaceScope() {
        return (CoroutineScope) this.H0.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final HoneySystemController getHoneySystemController() {
        return (HoneySystemController) this.R0.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final HoneySystemSource getHoneySystemSource() {
        return (HoneySystemSource) this.f12357f.E.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final HoneyWindowController getHoneyWindowController() {
        return (HoneyWindowController) this.A1.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final InstallSessionSource getInstallSessionSource() {
        return (InstallSessionSource) this.f12357f.J1.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final NavigationModeSource getNavigationModeSource() {
        return (NavigationModeSource) this.f12357f.f12483h0.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final OpenThemeDataSource getOpenThemeDataSource() {
        return (OpenThemeDataSource) this.f12357f.f12548z.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final PostPositionDataSource getPostPositionDataSource() {
        return (PostPositionDataSource) this.f12357f.W.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final PredictionDataSource getPredictionDataSource() {
        return (PredictionDataSource) this.f12357f.H1.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies, com.honeyspace.common.di.HoneySpaceComponentEntryPoint
    public final PreferenceDataSource getPreferenceDataSource() {
        return this.f12349d;
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final QuickOptionUtil getQuickOptionUtil() {
        return (QuickOptionUtil) this.f12372i1.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final RecentTaskDataSource getRecentTaskDataSource() {
        return (RecentTaskDataSource) this.f12357f.S.get();
    }

    @Override // com.honeyspace.ui.common.quickoption.RemoveFromHomeEntryPoint
    public final ResizableFrameHolder getResizableFrameHolder() {
        return (ResizableFrameHolder) this.N1.get();
    }

    @Override // com.honeyspace.ui.common.dump.SettingsDataSourceEntryPoint
    public final PreferenceDataSource getSettingsDataSource() {
        return this.f12349d;
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final ShortcutDataSource getShortcutDataSource() {
        return (ShortcutDataSource) this.f12357f.D.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final HoneySpaceInfo getSpaceInfo() {
        return this.f12337a;
    }

    @Override // com.honeyspace.common.di.HoneySpaceComponentEntryPoint
    public final SupportedGridStyle getSupportedGridStyle() {
        return (SupportedGridStyle) this.K1.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final SystemUiProxy getSystemUiProxy() {
        return (SystemUiProxy) this.f12357f.I1.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final TaskbarController getTaskbarController() {
        return (TaskbarController) this.H1.get();
    }

    @Override // com.honeyspace.common.di.HoneySpaceComponentEntryPoint
    public final WhiteBgColorUpdater getWhiteBgColorUpdater() {
        return (WhiteBgColorUpdater) this.J1.get();
    }

    @Override // com.honeyspace.common.di.HoneyPluginModuleDependencies
    public final WidgetInteraction getWidgetInteraction() {
        s8.t tVar = new s8.t();
        tVar.transitionManager = (ShellTransitionManager) this.Q0.get();
        return tVar;
    }

    @Override // com.honeyspace.common.di.HoneySpaceComponentEntryPoint
    public final WindowBounds getWindowBounds() {
        this.f12353e.getClass();
        return (WindowBounds) Preconditions.checkNotNullFromProvides(new WindowBounds(null, null, 0, 0, null, null, null, null, null, null, null, null, null, 8191, null));
    }
}
