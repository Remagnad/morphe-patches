package gl;

import com.google.api.client.http.HttpStatusCodes;
import com.honeyspace.common.boost.DvfsManager;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.di.ApplicationScopeModule;
import com.honeyspace.common.di.ConcurrencyModule;
import com.honeyspace.common.di.CoroutineModule;
import com.honeyspace.common.di.CoroutineModule_ProvideDefaultDispatcherFactory;
import com.honeyspace.common.di.CoroutineModule_ProvideIoDispatcherFactory;
import com.honeyspace.common.di.CoroutineModule_ProvideMainDispatcherFactory;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.AccessibilityUtils;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.common.utils.UserUnlockSource;
import com.honeyspace.gesture.motiondetector.GestureMotionDetector;
import com.honeyspace.sdk.BackgroundUtils;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.NavigationModeSource;
import com.honeyspace.sdk.database.DenyIconDataSource;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.sdk.source.ShortcutDataSource;
import com.honeyspace.ui.common.InstallSessionHelper;
import com.honeyspace.ui.common.dump.DBDumpHelper;
import com.honeyspace.ui.common.dump.DBDumpHelper_MembersInjector;
import com.honeyspace.ui.common.dump.SettingsDumpHelper;
import com.honeyspace.ui.common.dump.SettingsDumpHelper_MembersInjector;
import com.honeyspace.ui.common.intelligentPlatform.IntelligenceEventReceiver;
import com.honeyspace.ui.common.intelligentPlatform.IntelligenceEventReceiver_MembersInjector;
import com.honeyspace.ui.common.model.IconItemDataCreator;
import com.honeyspace.ui.common.taskChangerLayout.RecentStyler;
import com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepository;
import com.honeyspace.ui.common.taskScene.domain.repository.AppLockRepository;
import com.honeyspace.ui.common.util.DisableCandidateAppCache;
import com.honeyspace.ui.common.widget.WidgetProviderUtils;
import com.samsung.app.honeyspace.edge.appsedge.app.addpair.AppsEdgeAddPairReceiver;
import com.samsung.app.honeyspace.edge.appsedge.app.bnr.AppsEdgeBRReceiver;
import com.samsung.app.honeyspace.edge.appsedge.data.entity.ItemFactory;
import dagger.hilt.android.internal.builders.ActivityRetainedComponentBuilder;
import dagger.hilt.android.internal.builders.ServiceComponentBuilder;
import dagger.hilt.android.internal.modules.ApplicationContextModule;
import dagger.hilt.android.internal.modules.ApplicationContextModule_ProvideContextFactory;
import dagger.internal.DelegateFactory;
import dagger.internal.DoubleCheck;
import dagger.internal.SingleCheck;
import f9.t0;
import java.util.Set;
import javax.inject.Provider;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes2.dex */
public final class t extends n0 {
    public Provider A0;
    public Provider A1;
    public Provider A2;
    public Provider B0;
    public Provider B1;
    public Provider B2;
    public Provider C0;
    public Provider C1;
    public Provider C2;
    public Provider D0;
    public Provider D1;
    public Provider D2;
    public Provider E0;
    public Provider E1;
    public Provider E2;
    public Provider F0;
    public Provider F1;
    public Provider F2;
    public Provider G0;
    public Provider G1;
    public Provider G2;
    public Provider H0;
    public Provider H1;
    public Provider H2;
    public Provider I0;
    public Provider I1;
    public Provider I2;
    public Provider J0;
    public Provider J1;
    public Provider J2;
    public Provider K0;
    public Provider K1;
    public Provider K2;
    public Provider L0;
    public Provider L1;
    public Provider L2;
    public Provider M0;
    public Provider M1;
    public Provider M2;
    public Provider N0;
    public Provider N1;
    public Provider N2;
    public Provider O0;
    public Provider O1;
    public Provider O2;
    public Provider P0;
    public Provider P1;
    public Provider P2;
    public Provider Q0;
    public Provider Q1;
    public Provider Q2;
    public Provider R0;
    public Provider R1;
    public Provider R2;
    public Provider S0;
    public Provider S1;
    public Provider S2;
    public Provider T0;
    public Provider T1;
    public Provider T2;
    public Provider U0;
    public Provider U1;
    public Provider U2;
    public Provider V;
    public Provider V0;
    public Provider V1;
    public Provider V2;
    public Provider W;
    public Provider W0;
    public Provider W1;
    public Provider W2;
    public Provider X;
    public Provider X0;
    public Provider X1;
    public Provider X2;
    public Provider Y;
    public Provider Y0;
    public Provider Y1;
    public Provider Y2;
    public Provider Z;
    public Provider Z0;
    public Provider Z1;
    public Provider Z2;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ApplicationContextModule f12453a;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public Provider f12454a0;

    /* JADX INFO: renamed from: a1, reason: collision with root package name */
    public Provider f12455a1;

    /* JADX INFO: renamed from: a2, reason: collision with root package name */
    public Provider f12456a2;
    public Provider a3;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ApplicationScopeModule f12457b;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public Provider f12458b0;

    /* JADX INFO: renamed from: b1, reason: collision with root package name */
    public Provider f12459b1;

    /* JADX INFO: renamed from: b2, reason: collision with root package name */
    public Provider f12460b2;
    public Provider b3;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final CoroutineModule f12461c;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public Provider f12462c0;

    /* JADX INFO: renamed from: c1, reason: collision with root package name */
    public Provider f12463c1;

    /* JADX INFO: renamed from: c2, reason: collision with root package name */
    public Provider f12464c2;
    public Provider c3;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final oc.a f12465d;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public Provider f12466d0;

    /* JADX INFO: renamed from: d1, reason: collision with root package name */
    public Provider f12467d1;

    /* JADX INFO: renamed from: d2, reason: collision with root package name */
    public Provider f12468d2;
    public Provider d3;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final oc.a f12469e;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public Provider f12470e0;

    /* JADX INFO: renamed from: e1, reason: collision with root package name */
    public Provider f12471e1;

    /* JADX INFO: renamed from: e2, reason: collision with root package name */
    public Provider f12472e2;
    public Provider e3;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final qh.a f12473f;
    public Provider f0;

    /* JADX INFO: renamed from: f1, reason: collision with root package name */
    public Provider f12474f1;

    /* JADX INFO: renamed from: f2, reason: collision with root package name */
    public Provider f12475f2;

    /* JADX INFO: renamed from: f3, reason: collision with root package name */
    public Provider f12476f3;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final vi.b f12477g;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public Provider f12478g0;

    /* JADX INFO: renamed from: g1, reason: collision with root package name */
    public Provider f12479g1;

    /* JADX INFO: renamed from: g2, reason: collision with root package name */
    public Provider f12480g2;

    /* JADX INFO: renamed from: g3, reason: collision with root package name */
    public Provider f12481g3;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ConcurrencyModule f12482h;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public Provider f12483h0;
    public Provider h1;

    /* JADX INFO: renamed from: h2, reason: collision with root package name */
    public Provider f12484h2;

    /* JADX INFO: renamed from: h3, reason: collision with root package name */
    public Provider f12485h3;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final oc.a f12486i;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public Provider f12487i0;

    /* JADX INFO: renamed from: i1, reason: collision with root package name */
    public Provider f12488i1;

    /* JADX INFO: renamed from: i2, reason: collision with root package name */
    public Provider f12489i2;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final qh.a f12490j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public Provider f12491j0;

    /* JADX INFO: renamed from: j1, reason: collision with root package name */
    public Provider f12492j1;

    /* JADX INFO: renamed from: j2, reason: collision with root package name */
    public Provider f12493j2;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public Provider f12495k0;

    /* JADX INFO: renamed from: k1, reason: collision with root package name */
    public Provider f12496k1;

    /* JADX INFO: renamed from: k2, reason: collision with root package name */
    public Provider f12497k2;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public Provider f12499l0;

    /* JADX INFO: renamed from: l1, reason: collision with root package name */
    public Provider f12500l1;

    /* JADX INFO: renamed from: l2, reason: collision with root package name */
    public Provider f12501l2;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public Provider f12503m0;

    /* JADX INFO: renamed from: m1, reason: collision with root package name */
    public Provider f12504m1;

    /* JADX INFO: renamed from: m2, reason: collision with root package name */
    public Provider f12505m2;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public Provider f12507n0;

    /* JADX INFO: renamed from: n1, reason: collision with root package name */
    public Provider f12508n1;

    /* JADX INFO: renamed from: n2, reason: collision with root package name */
    public Provider f12509n2;

    /* JADX INFO: renamed from: o0, reason: collision with root package name */
    public Provider f12511o0;

    /* JADX INFO: renamed from: o1, reason: collision with root package name */
    public Provider f12512o1;

    /* JADX INFO: renamed from: o2, reason: collision with root package name */
    public Provider f12513o2;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public Provider f12515p0;

    /* JADX INFO: renamed from: p1, reason: collision with root package name */
    public Provider f12516p1;

    /* JADX INFO: renamed from: p2, reason: collision with root package name */
    public Provider f12517p2;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public Provider f12519q0;

    /* JADX INFO: renamed from: q1, reason: collision with root package name */
    public Provider f12520q1;

    /* JADX INFO: renamed from: q2, reason: collision with root package name */
    public Provider f12521q2;

    /* JADX INFO: renamed from: r0, reason: collision with root package name */
    public Provider f12523r0;

    /* JADX INFO: renamed from: r1, reason: collision with root package name */
    public Provider f12524r1;

    /* JADX INFO: renamed from: r2, reason: collision with root package name */
    public Provider f12525r2;

    /* JADX INFO: renamed from: s0, reason: collision with root package name */
    public Provider f12527s0;

    /* JADX INFO: renamed from: s1, reason: collision with root package name */
    public Provider f12528s1;

    /* JADX INFO: renamed from: s2, reason: collision with root package name */
    public Provider f12529s2;

    /* JADX INFO: renamed from: t0, reason: collision with root package name */
    public Provider f12531t0;

    /* JADX INFO: renamed from: t1, reason: collision with root package name */
    public Provider f12532t1;

    /* JADX INFO: renamed from: t2, reason: collision with root package name */
    public Provider f12533t2;

    /* JADX INFO: renamed from: u0, reason: collision with root package name */
    public Provider f12535u0;
    public Provider u1;

    /* JADX INFO: renamed from: u2, reason: collision with root package name */
    public Provider f12536u2;

    /* JADX INFO: renamed from: v0, reason: collision with root package name */
    public Provider f12538v0;

    /* JADX INFO: renamed from: v1, reason: collision with root package name */
    public Provider f12539v1;
    public Provider v2;

    /* JADX INFO: renamed from: w0, reason: collision with root package name */
    public Provider f12540w0;

    /* JADX INFO: renamed from: w1, reason: collision with root package name */
    public Provider f12541w1;
    public Provider w2;

    /* JADX INFO: renamed from: x0, reason: collision with root package name */
    public Provider f12543x0;

    /* JADX INFO: renamed from: x1, reason: collision with root package name */
    public Provider f12544x1;
    public s x2;

    /* JADX INFO: renamed from: y0, reason: collision with root package name */
    public Provider f12546y0;

    /* JADX INFO: renamed from: y1, reason: collision with root package name */
    public Provider f12547y1;
    public s y2;

    /* JADX INFO: renamed from: z0, reason: collision with root package name */
    public Provider f12549z0;

    /* JADX INFO: renamed from: z1, reason: collision with root package name */
    public Provider f12550z1;
    public Provider z2;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final t f12494k = this;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public Provider f12498l = com.honeyspace.ui.common.parser.a.r(this, 1);

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Provider f12502m = SingleCheck.provider(new s(this, 0));

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Provider f12506n = SingleCheck.provider(new s(this, 2));

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Provider f12510o = SingleCheck.provider(new s(this, 3));

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Provider f12514p = com.honeyspace.ui.common.parser.a.r(this, 4);

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Provider f12518q = com.honeyspace.ui.common.parser.a.r(this, 7);

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public Provider f12522r = DoubleCheck.provider(new s(this, 9));

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public Provider f12526s = com.honeyspace.ui.common.parser.a.r(this, 8);

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public Provider f12530t = com.honeyspace.ui.common.parser.a.r(this, 6);

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public s f12534u = new s(this, 10);

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public Provider f12537v = com.honeyspace.ui.common.parser.a.r(this, 5);
    public Provider w = DoubleCheck.provider(new s(this, 11));

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public Provider f12542x = com.honeyspace.ui.common.parser.a.r(this, 13);

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public Provider f12545y = com.honeyspace.ui.common.parser.a.r(this, 17);

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public Provider f12548z = com.honeyspace.ui.common.parser.a.r(this, 18);
    public Provider A = com.honeyspace.ui.common.parser.a.r(this, 19);
    public Provider B = com.honeyspace.ui.common.parser.a.r(this, 16);
    public Provider C = com.honeyspace.ui.common.parser.a.r(this, 15);
    public Provider D = DoubleCheck.provider(new s(this, 21));
    public DelegateFactory E = new DelegateFactory();
    public Provider F = com.honeyspace.ui.common.parser.a.r(this, 24);
    public Provider G = com.honeyspace.ui.common.parser.a.r(this, 25);
    public Provider H = com.honeyspace.ui.common.parser.a.r(this, 26);
    public Provider I = com.honeyspace.ui.common.parser.a.r(this, 28);
    public Provider J = DoubleCheck.provider(new s(this, 29));
    public Provider K = com.honeyspace.ui.common.parser.a.r(this, 27);
    public Provider L = com.honeyspace.ui.common.parser.a.r(this, 31);
    public Provider M = com.honeyspace.ui.common.parser.a.r(this, 30);
    public Provider N = com.honeyspace.ui.common.parser.a.r(this, 23);
    public Provider O = com.honeyspace.ui.common.parser.a.r(this, 32);
    public Provider P = com.honeyspace.ui.common.parser.a.r(this, 22);
    public Provider Q = com.honeyspace.ui.common.parser.a.r(this, 20);
    public Provider R = com.honeyspace.ui.common.parser.a.r(this, 34);
    public Provider S = com.honeyspace.ui.common.parser.a.r(this, 33);
    public Provider T = com.honeyspace.ui.common.parser.a.r(this, 35);
    public Provider U = com.honeyspace.ui.common.parser.a.r(this, 36);

    public t(ApplicationContextModule applicationContextModule, ApplicationScopeModule applicationScopeModule, ConcurrencyModule concurrencyModule, CoroutineModule coroutineModule, vi.b bVar, qh.a aVar, oc.a aVar2, oc.a aVar3, oc.a aVar4, qh.a aVar5) {
        this.f12453a = applicationContextModule;
        this.f12457b = applicationScopeModule;
        this.f12461c = coroutineModule;
        this.f12465d = aVar2;
        this.f12469e = aVar3;
        this.f12473f = aVar5;
        this.f12477g = bVar;
        this.f12482h = concurrencyModule;
        this.f12486i = aVar4;
        this.f12490j = aVar;
        DelegateFactory.setDelegate(this.E, DoubleCheck.provider(new s(this, 14)));
        this.V = DoubleCheck.provider(new s(this, 38));
        this.W = DoubleCheck.provider(new s(this, 37));
        this.X = DoubleCheck.provider(new s(this, 39));
        this.Y = com.honeyspace.ui.common.parser.a.r(this, 12);
        this.Z = com.honeyspace.ui.common.parser.a.r(this, 40);
        this.f12454a0 = com.honeyspace.ui.common.parser.a.r(this, 41);
        this.f12458b0 = DoubleCheck.provider(new s(this, 42));
        this.f12462c0 = com.honeyspace.ui.common.parser.a.r(this, 43);
        this.f12466d0 = com.honeyspace.ui.common.parser.a.r(this, 45);
        this.f12470e0 = com.honeyspace.ui.common.parser.a.r(this, 46);
        this.f0 = com.honeyspace.ui.common.parser.a.r(this, 44);
        this.f12478g0 = com.honeyspace.ui.common.parser.a.r(this, 47);
        this.f12483h0 = com.honeyspace.ui.common.parser.a.r(this, 48);
        this.f12487i0 = com.honeyspace.ui.common.parser.a.r(this, 50);
        this.f12491j0 = com.honeyspace.ui.common.parser.a.r(this, 49);
        this.f12495k0 = com.honeyspace.ui.common.parser.a.r(this, 51);
        this.f12499l0 = com.honeyspace.ui.common.parser.a.r(this, 52);
        this.f12503m0 = com.honeyspace.ui.common.parser.a.r(this, 54);
        this.f12507n0 = com.honeyspace.ui.common.parser.a.r(this, 53);
        this.f12511o0 = com.honeyspace.ui.common.parser.a.r(this, 56);
        this.f12515p0 = com.honeyspace.ui.common.parser.a.r(this, 55);
        this.f12519q0 = com.honeyspace.ui.common.parser.a.r(this, 57);
        this.f12523r0 = com.honeyspace.ui.common.parser.a.r(this, 58);
        this.f12527s0 = com.honeyspace.ui.common.parser.a.r(this, 59);
        this.f12531t0 = com.honeyspace.ui.common.parser.a.r(this, 62);
        this.f12535u0 = com.honeyspace.ui.common.parser.a.r(this, 61);
        this.f12538v0 = com.honeyspace.ui.common.parser.a.r(this, 63);
        this.f12540w0 = com.honeyspace.ui.common.parser.a.r(this, 60);
        this.f12543x0 = com.honeyspace.ui.common.parser.a.r(this, 64);
        this.f12546y0 = com.honeyspace.ui.common.parser.a.r(this, 65);
        this.f12549z0 = com.honeyspace.ui.common.parser.a.r(this, 66);
        this.A0 = com.honeyspace.ui.common.parser.a.r(this, 67);
        this.B0 = com.honeyspace.ui.common.parser.a.r(this, 68);
        this.C0 = com.honeyspace.ui.common.parser.a.r(this, 70);
        this.D0 = com.honeyspace.ui.common.parser.a.r(this, 71);
        this.E0 = com.honeyspace.ui.common.parser.a.r(this, 72);
        this.F0 = com.honeyspace.ui.common.parser.a.r(this, 73);
        this.G0 = com.honeyspace.ui.common.parser.a.r(this, 74);
        this.H0 = com.honeyspace.ui.common.parser.a.r(this, 76);
        this.I0 = com.honeyspace.ui.common.parser.a.r(this, 75);
        this.J0 = com.honeyspace.ui.common.parser.a.r(this, 77);
        this.K0 = com.honeyspace.ui.common.parser.a.r(this, 69);
        this.L0 = com.honeyspace.ui.common.parser.a.r(this, 78);
        this.M0 = com.honeyspace.ui.common.parser.a.r(this, 80);
        this.N0 = com.honeyspace.ui.common.parser.a.r(this, 79);
        this.O0 = DoubleCheck.provider(new s(this, 82));
        this.P0 = com.honeyspace.ui.common.parser.a.r(this, 81);
        this.Q0 = com.honeyspace.ui.common.parser.a.r(this, 83);
        this.R0 = com.honeyspace.ui.common.parser.a.r(this, 84);
        this.S0 = com.honeyspace.ui.common.parser.a.r(this, 85);
        this.T0 = com.honeyspace.ui.common.parser.a.r(this, 87);
        this.U0 = com.honeyspace.ui.common.parser.a.r(this, 86);
        this.V0 = com.honeyspace.ui.common.parser.a.r(this, 88);
        this.W0 = com.honeyspace.ui.common.parser.a.r(this, 89);
        this.X0 = com.honeyspace.ui.common.parser.a.r(this, 90);
        this.Y0 = com.honeyspace.ui.common.parser.a.r(this, 91);
        this.Z0 = com.honeyspace.ui.common.parser.a.r(this, 93);
        this.f12455a1 = com.honeyspace.ui.common.parser.a.r(this, 94);
        this.f12459b1 = com.honeyspace.ui.common.parser.a.r(this, 92);
        this.f12463c1 = com.honeyspace.ui.common.parser.a.r(this, 95);
        this.f12467d1 = com.honeyspace.ui.common.parser.a.r(this, 96);
        this.f12471e1 = com.honeyspace.ui.common.parser.a.r(this, 98);
        this.f12474f1 = com.honeyspace.ui.common.parser.a.r(this, 97);
        this.f12479g1 = com.honeyspace.ui.common.parser.a.r(this, 100);
        this.h1 = com.honeyspace.ui.common.parser.a.r(this, 99);
        this.f12488i1 = com.honeyspace.ui.common.parser.a.r(this, 101);
        this.f12492j1 = com.honeyspace.ui.common.parser.a.r(this, 102);
        this.f12496k1 = com.honeyspace.ui.common.parser.a.r(this, 103);
        this.f12500l1 = com.honeyspace.ui.common.parser.a.r(this, 104);
        this.f12504m1 = com.honeyspace.ui.common.parser.a.r(this, 105);
        this.f12508n1 = com.honeyspace.ui.common.parser.a.r(this, 106);
        this.f12512o1 = com.honeyspace.ui.common.parser.a.r(this, 107);
        this.f12516p1 = com.honeyspace.ui.common.parser.a.r(this, 108);
        this.f12520q1 = com.honeyspace.ui.common.parser.a.r(this, 109);
        this.f12524r1 = com.honeyspace.ui.common.parser.a.r(this, 110);
        this.f12528s1 = com.honeyspace.ui.common.parser.a.r(this, 111);
        this.f12532t1 = com.honeyspace.ui.common.parser.a.r(this, 112);
        this.u1 = com.honeyspace.ui.common.parser.a.r(this, 113);
        this.f12539v1 = com.honeyspace.ui.common.parser.a.r(this, 114);
        this.f12541w1 = com.honeyspace.ui.common.parser.a.r(this, 116);
        this.f12544x1 = com.honeyspace.ui.common.parser.a.r(this, 115);
        this.f12547y1 = DoubleCheck.provider(new s(this, 117));
        this.f12550z1 = com.honeyspace.ui.common.parser.a.r(this, 118);
        this.A1 = com.honeyspace.ui.common.parser.a.r(this, 119);
        this.B1 = com.honeyspace.ui.common.parser.a.r(this, 120);
        this.C1 = com.honeyspace.ui.common.parser.a.r(this, 121);
        this.D1 = com.honeyspace.ui.common.parser.a.r(this, 122);
        this.E1 = com.honeyspace.ui.common.parser.a.r(this, 123);
        this.F1 = DoubleCheck.provider(new s(this, 124));
        this.G1 = DoubleCheck.provider(new s(this, 125));
        this.H1 = DoubleCheck.provider(new s(this, 126));
        this.I1 = DoubleCheck.provider(new s(this, 127));
        this.J1 = com.honeyspace.ui.common.parser.a.r(this, 128);
        this.K1 = com.honeyspace.ui.common.parser.a.r(this, 130);
        this.L1 = com.honeyspace.ui.common.parser.a.r(this, 129);
        this.M1 = com.honeyspace.ui.common.parser.a.r(this, 131);
        this.N1 = com.honeyspace.ui.common.parser.a.r(this, 133);
        this.O1 = com.honeyspace.ui.common.parser.a.r(this, 135);
        this.P1 = com.honeyspace.ui.common.parser.a.r(this, 136);
        this.Q1 = com.honeyspace.ui.common.parser.a.r(this, 134);
        this.R1 = com.honeyspace.ui.common.parser.a.r(this, 132);
        this.S1 = com.honeyspace.ui.common.parser.a.r(this, 137);
        this.T1 = com.honeyspace.ui.common.parser.a.r(this, 138);
        this.U1 = com.honeyspace.ui.common.parser.a.r(this, 140);
        this.V1 = com.honeyspace.ui.common.parser.a.r(this, 139);
        this.W1 = com.honeyspace.ui.common.parser.a.r(this, 142);
        this.X1 = com.honeyspace.ui.common.parser.a.r(this, 141);
        this.Y1 = com.honeyspace.ui.common.parser.a.r(this, 143);
        this.Z1 = com.honeyspace.ui.common.parser.a.r(this, 144);
        this.f12456a2 = com.honeyspace.ui.common.parser.a.r(this, 145);
        this.f12460b2 = com.honeyspace.ui.common.parser.a.r(this, 147);
        this.f12464c2 = com.honeyspace.ui.common.parser.a.r(this, 151);
        this.f12468d2 = com.honeyspace.ui.common.parser.a.r(this, 152);
        this.f12472e2 = com.honeyspace.ui.common.parser.a.r(this, 150);
        this.f12475f2 = com.honeyspace.ui.common.parser.a.r(this, 149);
        this.f12480g2 = com.honeyspace.ui.common.parser.a.r(this, 148);
        this.f12484h2 = com.honeyspace.ui.common.parser.a.r(this, 146);
        this.f12489i2 = com.honeyspace.ui.common.parser.a.r(this, 153);
        this.f12493j2 = com.honeyspace.ui.common.parser.a.r(this, 154);
        this.f12497k2 = DoubleCheck.provider(new s(this, 156));
        this.f12501l2 = DoubleCheck.provider(new s(this, 155));
        this.f12505m2 = DoubleCheck.provider(new s(this, 157));
        this.f12509n2 = com.honeyspace.ui.common.parser.a.r(this, 158);
        this.f12513o2 = com.honeyspace.ui.common.parser.a.r(this, 159);
        this.f12517p2 = com.honeyspace.ui.common.parser.a.r(this, 160);
        this.f12521q2 = com.honeyspace.ui.common.parser.a.r(this, 161);
        this.f12525r2 = com.honeyspace.ui.common.parser.a.r(this, 162);
        this.f12529s2 = com.honeyspace.ui.common.parser.a.r(this, 164);
        this.f12533t2 = com.honeyspace.ui.common.parser.a.r(this, 163);
        this.f12536u2 = com.honeyspace.ui.common.parser.a.r(this, 165);
        this.v2 = com.honeyspace.ui.common.parser.a.r(this, 166);
        this.w2 = com.honeyspace.ui.common.parser.a.r(this, 167);
        this.x2 = new s(this, 170);
        this.y2 = new s(this, 169);
        this.z2 = com.honeyspace.ui.common.parser.a.r(this, 168);
        this.A2 = com.honeyspace.ui.common.parser.a.r(this, 171);
        this.B2 = com.honeyspace.ui.common.parser.a.r(this, 172);
        this.C2 = com.honeyspace.ui.common.parser.a.r(this, 173);
        this.D2 = com.honeyspace.ui.common.parser.a.r(this, 175);
        this.E2 = com.honeyspace.ui.common.parser.a.r(this, 176);
        this.F2 = com.honeyspace.ui.common.parser.a.r(this, 177);
        this.G2 = com.honeyspace.ui.common.parser.a.r(this, 174);
        this.H2 = com.honeyspace.ui.common.parser.a.r(this, 178);
        this.I2 = com.honeyspace.ui.common.parser.a.r(this, 179);
        this.J2 = com.honeyspace.ui.common.parser.a.r(this, 181);
        this.K2 = com.honeyspace.ui.common.parser.a.r(this, 182);
        this.L2 = com.honeyspace.ui.common.parser.a.r(this, 183);
        this.M2 = com.honeyspace.ui.common.parser.a.r(this, 184);
        this.N2 = com.honeyspace.ui.common.parser.a.r(this, GestureMotionDetector.DEGREE_180);
        this.O2 = com.honeyspace.ui.common.parser.a.r(this, 186);
        this.P2 = com.honeyspace.ui.common.parser.a.r(this, 185);
        this.Q2 = com.honeyspace.ui.common.parser.a.r(this, 187);
        this.R2 = com.honeyspace.ui.common.parser.a.r(this, 188);
        this.S2 = com.honeyspace.ui.common.parser.a.r(this, 191);
        this.T2 = com.honeyspace.ui.common.parser.a.r(this, 192);
        this.U2 = com.honeyspace.ui.common.parser.a.r(this, 193);
        this.V2 = com.honeyspace.ui.common.parser.a.r(this, 190);
        this.W2 = com.honeyspace.ui.common.parser.a.r(this, 194);
        this.X2 = com.honeyspace.ui.common.parser.a.r(this, 189);
        this.Y2 = com.honeyspace.ui.common.parser.a.r(this, 195);
        this.Z2 = com.honeyspace.ui.common.parser.a.r(this, 196);
        this.a3 = com.honeyspace.ui.common.parser.a.r(this, 198);
        this.b3 = com.honeyspace.ui.common.parser.a.r(this, 197);
        this.c3 = com.honeyspace.ui.common.parser.a.r(this, 199);
        this.d3 = com.honeyspace.ui.common.parser.a.r(this, 200);
        this.e3 = com.honeyspace.ui.common.parser.a.r(this, HttpStatusCodes.STATUS_CODE_CREATED);
        this.f12476f3 = com.honeyspace.ui.common.parser.a.r(this, HttpStatusCodes.STATUS_CODE_ACCEPTED);
        this.f12481g3 = com.honeyspace.ui.common.parser.a.r(this, 203);
        this.f12485h3 = DoubleCheck.provider(new s(this, HttpStatusCodes.STATUS_CODE_NO_CONTENT));
    }

    @Override // com.honeyspace.common.di.SingletonEntryPoint
    public final AccessibilityUtils getAccessibilityUtils() {
        return (AccessibilityUtils) this.f12478g0.get();
    }

    @Override // com.honeyspace.ui.common.taskScene.AppLockRepositoryEntryPoint
    public final AppLockRepository getAppLockRepository() {
        return (AppLockRepository) this.L0.get();
    }

    @Override // com.honeyspace.common.di.SingletonEntryPoint
    public final BackgroundUtils getBackgroundUtils() {
        return (BackgroundUtils) this.f12454a0.get();
    }

    @Override // com.honeyspace.common.di.SingletonEntryPoint
    public final CommonSettingsDataSource getCommonSettingsDataSource() {
        return (CommonSettingsDataSource) this.f12542x.get();
    }

    @Override // com.honeyspace.common.di.DispatcherEntryPoint
    public final CoroutineDispatcher getDefaultDispatcher() {
        return CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(this.f12461c);
    }

    @Override // com.honeyspace.common.di.SingletonEntryPoint
    public final DenyIconDataSource getDenyIconDataSource() {
        return (DenyIconDataSource) this.f12458b0.get();
    }

    @Override // com.honeyspace.common.di.SingletonEntryPoint
    public final DeviceStatusSource getDeviceStatusSource() {
        return (DeviceStatusSource) this.w.get();
    }

    @Override // com.honeyspace.ui.common.accessibility.HoneyAccessibilityDelegateSingletonEntryPoint
    public final DisableCandidateAppCache getDisableCandidateAppCache() {
        return (DisableCandidateAppCache) this.B0.get();
    }

    @Override // dagger.hilt.android.flags.FragmentGetContextFix.FragmentGetContextFixEntryPoint
    public final Set getDisableFragmentGetContextFix() {
        int i6 = q7.q.f20766i;
        return q7.j0.f20739o;
    }

    @Override // com.honeyspace.common.di.SingletonEntryPoint
    public final DvfsManager getDvfsManager() {
        return (DvfsManager) this.f0.get();
    }

    @Override // com.honeyspace.common.di.SingletonEntryPoint
    public final GlobalSettingsDataSource getGlobalSettingsDataSource() {
        return (GlobalSettingsDataSource) this.f12522r.get();
    }

    @Override // com.honeyspace.common.di.HoneyGeneratedComponentManagerEntryPoint
    public final HoneyGeneratedComponentManager getHoneySpaceComponent() {
        return (HoneyGeneratedComponentManager) this.f12537v.get();
    }

    @Override // com.honeyspace.common.di.SingletonEntryPoint
    public final HoneySpaceUtility getHoneySpaceUtility() {
        return (HoneySpaceUtility) this.P.get();
    }

    @Override // com.honeyspace.common.di.SingletonEntryPoint
    public final HoneySystemSource getHoneySystemSource() {
        return (HoneySystemSource) this.E.get();
    }

    @Override // com.honeyspace.ui.common.InstallSessionHelper.InstallSessionHelperEntryPoint
    public final InstallSessionHelper getInstallSessionHelper() {
        return (InstallSessionHelper) this.A0.get();
    }

    @Override // com.honeyspace.common.di.DispatcherEntryPoint
    public final CoroutineDispatcher getIoDispatcher() {
        return CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(this.f12461c);
    }

    @Override // com.honeyspace.common.di.DispatcherEntryPoint
    public final CoroutineDispatcher getMainDispatcher() {
        return CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(this.f12461c);
    }

    @Override // com.honeyspace.common.di.SingletonEntryPoint
    public final NavigationModeSource getNavigationModeSource() {
        return (NavigationModeSource) this.f12483h0.get();
    }

    @Override // com.honeyspace.common.di.SingletonEntryPoint
    public final OpenThemeDataSource getOpenThemeDataSource() {
        return (OpenThemeDataSource) this.f12548z.get();
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.RecentStylerEntryPoint
    public final RecentStyler getRecentStyler() {
        return (RecentStyler) this.K0.get();
    }

    @Override // com.honeyspace.common.di.SingletonEntryPoint
    public final SALogging getSALoggingHelper() {
        return (SALogging) this.f12462c0.get();
    }

    @Override // com.honeyspace.common.di.SingletonEntryPoint
    public final ShortcutDataSource getShortcutDataSource() {
        return (ShortcutDataSource) this.D.get();
    }

    @Override // com.honeyspace.ui.common.taskChangerLayout.TaskChangerRepositoryEntryPoint
    public final TaskChangerRepository getTaskChangerRepository() {
        return (TaskChangerRepository) this.I0.get();
    }

    @Override // com.honeyspace.ui.common.dump.DBDumpEntryPoint
    public final void inject(DBDumpHelper dBDumpHelper) {
        DBDumpHelper_MembersInjector.injectGeneratedComponentManager(dBDumpHelper, (HoneyGeneratedComponentManager) this.f12537v.get());
    }

    @Override // com.honeyspace.ui.common.intelligentPlatform.IntelligenceEventReceiver_GeneratedInjector
    public final void injectIntelligenceEventReceiver(IntelligenceEventReceiver intelligenceEventReceiver) {
        IntelligenceEventReceiver_MembersInjector.injectGeneratedComponentManager(intelligenceEventReceiver, (HoneyGeneratedComponentManager) this.f12537v.get());
    }

    public final q7.i0 l0() {
        return q7.p.a(HoneySpaceConstants.DEFAULT_DEX_SPACE_NAME, this.f12502m, HoneySpaceConstants.DEFAULT_EASY_SPACE_NAME, this.f12506n, HoneySpaceConstants.DEFAULT_HOME_ONLY_SPACE_NAME, this.f12510o, HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME, this.f12514p);
    }

    public final t0 m0() {
        return (t0) this.f12495k0.get();
    }

    public final re.g n0() {
        return new re.g(ApplicationContextModule_ProvideContextFactory.provideContext(this.f12453a), (CoroutineScope) this.f12498l.get(), CoroutineModule_ProvideDefaultDispatcherFactory.provideDefaultDispatcher(this.f12461c), (GlobalSettingsDataSource) this.f12522r.get());
    }

    public final void o0(AppsEdgeAddPairReceiver appsEdgeAddPairReceiver) {
        appsEdgeAddPairReceiver.dbHelper = (ti.w) this.U0.get();
        appsEdgeAddPairReceiver.logger = (gi.l) this.V0.get();
        appsEdgeAddPairReceiver.honeySystemSource = (HoneySystemSource) this.E.get();
        appsEdgeAddPairReceiver.globalSettingsDataSource = (GlobalSettingsDataSource) this.f12522r.get();
        appsEdgeAddPairReceiver.iconItemDataCreator = (IconItemDataCreator) this.P0.get();
        CoroutineModule coroutineModule = this.f12461c;
        appsEdgeAddPairReceiver.ioDispatcher = CoroutineModule_ProvideIoDispatcherFactory.provideIoDispatcher(coroutineModule);
        appsEdgeAddPairReceiver.mainDispatcher = CoroutineModule_ProvideMainDispatcherFactory.provideMainDispatcher(coroutineModule);
        ApplicationContextModule applicationContextModule = this.f12453a;
        appsEdgeAddPairReceiver.oldDatabaseMigration = new ti.b0(ApplicationContextModule_ProvideContextFactory.provideContext(applicationContextModule), new ti.e0(ApplicationContextModule_ProvideContextFactory.provideContext(applicationContextModule), new ItemFactory(), (pi.k) this.X0.get()), (GlobalSettingsDataSource) this.f12522r.get());
        appsEdgeAddPairReceiver.preferencesHelper = (wi.a) this.W0.get();
        appsEdgeAddPairReceiver.settingUtils = (pi.k) this.X0.get();
    }

    public final void p0(AppsEdgeBRReceiver appsEdgeBRReceiver) {
        appsEdgeBRReceiver.backupHelper = (di.g) this.Y0.get();
        appsEdgeBRReceiver.restoreHelper = (di.l) this.f12459b1.get();
        appsEdgeBRReceiver.encryption = (di.o) this.f12463c1.get();
        appsEdgeBRReceiver.preferencesHelper = (wi.a) this.W0.get();
    }

    public final UserUnlockSource q0() {
        return new UserUnlockSource((CoroutineScope) this.f12498l.get(), ApplicationContextModule_ProvideContextFactory.provideContext(this.f12453a));
    }

    @Override // dagger.hilt.android.internal.managers.ActivityRetainedComponentManager.ActivityRetainedComponentBuilderEntryPoint
    public final ActivityRetainedComponentBuilder retainedComponentBuilder() {
        return new w6.f(this.f12494k);
    }

    @Override // dagger.hilt.android.internal.managers.ServiceComponentManager.ServiceComponentBuilderEntryPoint
    public final ServiceComponentBuilder serviceComponentBuilder() {
        return new zh.a(this.f12494k, 0);
    }

    @Override // com.honeyspace.ui.common.widget.WidgetSearchProvider.WidgetSearchProviderEntryPoint
    public final WidgetProviderUtils widgetProviderUtils() {
        return new WidgetProviderUtils((HoneySystemSource) this.E.get(), ApplicationContextModule_ProvideContextFactory.provideContext(this.f12453a), (GlobalSettingsDataSource) this.f12522r.get());
    }

    @Override // com.honeyspace.ui.common.dump.SettingDumpEntryPoint
    public final void inject(SettingsDumpHelper settingsDumpHelper) {
        SettingsDumpHelper_MembersInjector.injectCommonSettings(settingsDumpHelper, (CommonSettingsDataSource) this.f12542x.get());
        SettingsDumpHelper_MembersInjector.injectGlobalSettings(settingsDumpHelper, (GlobalSettingsDataSource) this.f12522r.get());
        SettingsDumpHelper_MembersInjector.injectGeneratedComponentManager(settingsDumpHelper, (HoneyGeneratedComponentManager) this.f12537v.get());
    }
}
