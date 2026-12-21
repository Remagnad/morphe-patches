package com.android.thememanager;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.net.Uri;
import android.os.Bundle;
import android.os.Looper;
import android.os.MessageQueue;
import android.text.TextUtils;
import android.util.Log;
import android.view.Window;
import android.widget.TextView;
import androidx.fragment.app.Fragment;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.l0;
import com.android.thememanager.basemodule.model.ResourceContext;
import com.android.thememanager.basemodule.router.app.LaunchSourceAndKeyListenService;
import com.android.thememanager.basemodule.ui.AppCompatBaseActivity;
import com.android.thememanager.basemodule.ui.BaseFragment;
import com.android.thememanager.basemodule.upgrade.VersionUpgrade;
import com.android.thememanager.basemodule.upgrade.VersionUpgradeResponse;
import com.android.thememanager.basemodule.utils.b3;
import com.android.thememanager.basemodule.utils.i2;
import com.android.thememanager.basemodule.utils.n0;
import com.android.thememanager.basemodule.utils.q1;
import com.android.thememanager.basemodule.utils.r2;
import com.android.thememanager.basemodule.utils.wallpaper.SubscriptionsManager;
import com.android.thememanager.mine.minev2.AccountFragmentV2;
import com.android.thememanager.push.local.LocalPushMgr;
import com.android.thememanager.theme.main.ThemeMainViewModel;
import com.android.thememanager.theme.main.category.CategoryFragment;
import com.android.thememanager.theme.main.home.HomeFragment;
import com.android.thememanager.theme.main.home.helper.BottomBarType;
import com.android.thememanager.theme.main.home.helper.LittleDotHintType;
import com.android.thememanager.theme.widget.BottomNavigationBarLayout;
import com.android.thememanager.util.ThemeIntentFlattenUtils;
import com.android.thememanager.util.y;
import com.android.thememanager.util.z0;
import com.miui.miapm.block.core.LifeCycleRecorder;
import com.miui.miapm.block.core.MethodRecorder;
import com.miui.miapm.record.EventRecorder;
import java.util.List;
import java.util.Set;
import kotlin.b0;
import kotlin.c0;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.f0;
import kotlin.jvm.internal.t0;
import kotlin.z1;
import miuix.appcompat.app.s0;

/* JADX INFO: loaded from: classes2.dex */
@t0({"SMAP\nThemeResourceTabActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ThemeResourceTabActivity.kt\ncom/android/thememanager/ThemeResourceTabActivity\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,494:1\n1#2:495\n*E\n"})
public final class ThemeResourceTabActivity extends AppCompatBaseActivity {

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    @he.k
    public static final a f35397x = new a(null);

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    @he.k
    private static final String f35398y = "saved_outer_tab";

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    @he.k
    private static final String f35399z = "TabRevision";

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    @he.l
    private TextView f35400p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private boolean f35401q;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private BottomNavigationBarLayout f35403s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private boolean f35404t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    @he.l
    private BaseFragment f35405u;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    @he.k
    private final b0 f35402r = c0.c(new ra.a() { // from class: com.android.thememanager.t
        @Override // ra.a
        public final Object invoke() {
            return ThemeResourceTabActivity.k2(this.f57172a);
        }
    });

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    @he.k
    private d f35406v = new d();

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    @he.k
    private final BroadcastReceiver f35407w = new BroadcastReceiver() { // from class: com.android.thememanager.ThemeResourceTabActivity$refreshReceiver$1
        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            EventRecorder.a(4, "com/android/thememanager/ThemeResourceTabActivity$refreshReceiver$1", "onReceive");
            MethodRecorder.i(12191);
            LifeCycleRecorder.onTraceBegin(4, "com/android/thememanager/ThemeResourceTabActivity$refreshReceiver$1", "onReceive");
            f0.p(context, "context");
            f0.p(intent, "intent");
            if (TextUtils.equals(intent.getStringExtra(com.android.thememanager.basemodule.privacy.a.f40837g), "setting")) {
                this.f35411a.f35404t = true;
            }
            LifeCycleRecorder.onTraceEnd(4, "com/android/thememanager/ThemeResourceTabActivity$refreshReceiver$1", "onReceive");
            MethodRecorder.o(12191);
        }
    };

    public static final class a {
        public /* synthetic */ a(kotlin.jvm.internal.u uVar) {
            this();
        }

        private a() {
        }
    }

    public static final class b implements VersionUpgrade.d {
        b() {
        }

        @Override // com.android.thememanager.basemodule.upgrade.VersionUpgrade.d
        public /* bridge */ /* synthetic */ void a(Boolean bool) {
            c(bool.booleanValue());
        }

        @Override // com.android.thememanager.basemodule.upgrade.VersionUpgrade.d
        public void b() {
            MethodRecorder.i(14093);
            ThemeResourceTabActivity.this.o2();
            MethodRecorder.o(14093);
        }

        public void c(boolean z10) {
            MethodRecorder.i(14094);
            if (!z10) {
                ThemeResourceTabActivity.this.X1();
            }
            MethodRecorder.o(14094);
        }
    }

    static final class c implements l0, a0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final /* synthetic */ ra.l f35409a;

        c(ra.l function) {
            f0.p(function, "function");
            this.f35409a = function;
        }

        @Override // kotlin.jvm.internal.a0
        @he.k
        public final kotlin.w<?> a() {
            MethodRecorder.i(12188);
            ra.l lVar = this.f35409a;
            MethodRecorder.o(12188);
            return lVar;
        }

        public final boolean equals(@he.l Object obj) {
            MethodRecorder.i(12189);
            boolean zG = false;
            if ((obj instanceof l0) && (obj instanceof a0)) {
                zG = f0.g(a(), ((a0) obj).a());
            }
            MethodRecorder.o(12189);
            return zG;
        }

        public final int hashCode() {
            MethodRecorder.i(12190);
            int iHashCode = a().hashCode();
            MethodRecorder.o(12190);
            return iHashCode;
        }

        @Override // androidx.lifecycle.l0
        public final /* synthetic */ void onChanged(Object obj) {
            this.f35409a.invoke(obj);
        }
    }

    public static final class d implements com.android.thememanager.theme.widget.g {
        d() {
        }

        @Override // com.android.thememanager.theme.widget.g
        public void a(Intent intent, com.android.thememanager.theme.main.home.model.d tabConfig, Bundle bundle) {
            MethodRecorder.i(13876);
            f0.p(tabConfig, "tabConfig");
            ThemeResourceTabActivity.this.q2(intent, tabConfig, bundle);
            MethodRecorder.o(13876);
        }
    }

    private final void U1() {
        MethodRecorder.i(14035);
        recreate();
        ((LaunchSourceAndKeyListenService) com.android.thememanager.basemodule.router.a.f41076a.a(this).p(LaunchSourceAndKeyListenService.class)).n(true);
        MethodRecorder.o(14035);
    }

    private final void V1() {
        MethodRecorder.i(14013);
        this.f35400p = (TextView) findViewById(R.id.downloaded_notification);
        this.f35403s = (BottomNavigationBarLayout) findViewById(R.id.bottom_container);
        List<com.android.thememanager.theme.main.home.model.d> listA = com.android.thememanager.theme.main.home.model.a.f57769a.a(c2());
        if (listA.isEmpty()) {
            i2.i(R.string.region_not_support, 1);
            Log.i("TabRevision", "region_not_support");
            finish();
            MethodRecorder.o(14013);
            return;
        }
        BottomNavigationBarLayout bottomNavigationBarLayout = this.f35403s;
        BottomNavigationBarLayout bottomNavigationBarLayout2 = null;
        if (bottomNavigationBarLayout == null) {
            f0.S("bottomContainer");
            bottomNavigationBarLayout = null;
        }
        bottomNavigationBarLayout.removeAllViews();
        int size = listA.size();
        for (int i10 = 0; i10 < size; i10++) {
            BottomNavigationBarLayout bottomNavigationBarLayout3 = this.f35403s;
            if (bottomNavigationBarLayout3 == null) {
                f0.S("bottomContainer");
                bottomNavigationBarLayout3 = null;
            }
            bottomNavigationBarLayout3.J(listA.get(i10));
        }
        BottomNavigationBarLayout bottomNavigationBarLayout4 = this.f35403s;
        if (bottomNavigationBarLayout4 == null) {
            f0.S("bottomContainer");
        } else {
            bottomNavigationBarLayout2 = bottomNavigationBarLayout4;
        }
        bottomNavigationBarLayout2.setOnTabItemClickListener(this.f35406v);
        r2.A0(findViewById(R.id.home_page));
        MethodRecorder.o(14013);
    }

    private final boolean W1(Intent intent) {
        MethodRecorder.i(14020);
        if (intent == null || ((VersionUpgradeResponse.UpdateData) intent.getSerializableExtra(a3.c.D2)) == null || !VersionUpgrade.INSTANCE.isUpgradePushV2()) {
            MethodRecorder.o(14020);
            return false;
        }
        com.android.thememanager.basemodule.router.c.k(this);
        intent.removeExtra(a3.c.D2);
        com.android.thememanager.theme.main.a.a();
        MethodRecorder.o(14020);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void X1() {
        MethodRecorder.i(14021);
        if (this.f35401q) {
            MethodRecorder.o(14021);
            return;
        }
        BaseFragment baseFragment = this.f35405u;
        if (baseFragment == null) {
            MethodRecorder.o(14021);
        } else if (baseFragment instanceof AccountFragmentV2) {
            MethodRecorder.o(14021);
        } else {
            com.android.thememanager.view.openscreen.g.c(this);
            MethodRecorder.o(14021);
        }
    }

    private final void Y1(Intent intent, boolean z10) {
        MethodRecorder.i(14019);
        if (!r2.Q(this)) {
            MethodRecorder.o(14019);
            return;
        }
        VersionUpgradeResponse.UpdateData updateData = (VersionUpgradeResponse.UpdateData) intent.getSerializableExtra(a3.c.D2);
        VersionUpgrade versionUpgrade = VersionUpgrade.INSTANCE;
        versionUpgrade.setOnUIRefreshListener(new b());
        versionUpgrade.checkOrShowUpdates(findViewById(R.id.home_page), updateData, z10);
        o2();
        MethodRecorder.o(14019);
    }

    private final void Z1() {
        MethodRecorder.i(14012);
        com.android.thememanager.theme.main.home.helper.n.f57726o.a().k(this, new c(new ra.l() { // from class: com.android.thememanager.q
            @Override // ra.l
            public final Object invoke(Object obj) {
                return ThemeResourceTabActivity.a2(this.f56860a, (LittleDotHintType) obj);
            }
        }));
        e2().f57524e.k(this, new c(new ra.l() { // from class: com.android.thememanager.r
            @Override // ra.l
            public final Object invoke(Object obj) {
                return ThemeResourceTabActivity.b2(this.f56861a, (LittleDotHintType) obj);
            }
        }));
        MethodRecorder.o(14012);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final z1 a2(ThemeResourceTabActivity themeResourceTabActivity, LittleDotHintType type) {
        MethodRecorder.i(14040);
        f0.p(type, "type");
        BottomNavigationBarLayout bottomNavigationBarLayout = themeResourceTabActivity.f35403s;
        if (bottomNavigationBarLayout == null) {
            f0.S("bottomContainer");
            bottomNavigationBarLayout = null;
        }
        bottomNavigationBarLayout.P(type);
        z1 z1Var = z1.f136976a;
        MethodRecorder.o(14040);
        return z1Var;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final z1 b2(ThemeResourceTabActivity themeResourceTabActivity, LittleDotHintType type) {
        MethodRecorder.i(14041);
        f0.p(type, "type");
        BottomNavigationBarLayout bottomNavigationBarLayout = themeResourceTabActivity.f35403s;
        if (bottomNavigationBarLayout == null) {
            f0.S("bottomContainer");
            bottomNavigationBarLayout = null;
        }
        bottomNavigationBarLayout.P(type);
        z1 z1Var = z1.f136976a;
        MethodRecorder.o(14041);
        return z1Var;
    }

    private final BottomBarType c2() {
        MethodRecorder.i(14014);
        BottomBarType bottomBarType = BottomBarType.NORMAL;
        if (!z0.n()) {
            bottomBarType = BottomBarType.NONE;
        }
        MethodRecorder.o(14014);
        return bottomBarType;
    }

    private final String d2(Intent intent, Bundle bundle) {
        String stringExtra;
        MethodRecorder.i(14031);
        e2().v(true);
        if (intent == null || !intent.hasExtra(a3.c.H1)) {
            if (bundle != null) {
                e2().v(false);
            }
            stringExtra = null;
        } else {
            stringExtra = intent.getStringExtra(a3.c.H1);
            e2().v(false);
        }
        MethodRecorder.o(14031);
        return stringExtra;
    }

    private final ThemeMainViewModel e2() {
        MethodRecorder.i(14006);
        ThemeMainViewModel themeMainViewModel = (ThemeMainViewModel) this.f35402r.getValue();
        MethodRecorder.o(14006);
        return themeMainViewModel;
    }

    private final void f2() {
        MethodRecorder.i(14009);
        Looper.myQueue().addIdleHandler(new MessageQueue.IdleHandler() { // from class: com.android.thememanager.s
            @Override // android.os.MessageQueue.IdleHandler
            public final boolean queueIdle() {
                return ThemeResourceTabActivity.g2(this.f56873a);
            }
        });
        MethodRecorder.o(14009);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean g2(final ThemeResourceTabActivity themeResourceTabActivity) {
        MethodRecorder.i(14039);
        new com.android.thememanager.basemodule.miuixcompat.e.b(themeResourceTabActivity, new q1(new Runnable() { // from class: com.android.thememanager.u
            @Override // java.lang.Runnable
            public final void run() {
                ThemeResourceTabActivity.h2(this.f57954a);
            }
        })).d();
        com.android.thememanager.basemodule.utils.m.b(new Runnable() { // from class: com.android.thememanager.v
            @Override // java.lang.Runnable
            public final void run() {
                ThemeResourceTabActivity.i2();
            }
        });
        MethodRecorder.o(14039);
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void h2(ThemeResourceTabActivity themeResourceTabActivity) {
        MethodRecorder.i(14037);
        Intent intent = themeResourceTabActivity.getIntent();
        f0.o(intent, "getIntent(...)");
        themeResourceTabActivity.Y1(intent, true);
        MethodRecorder.o(14037);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void i2() {
        MethodRecorder.i(14038);
        y.u();
        if (com.android.thememanager.basemodule.privacy.a.a()) {
            com.android.thememanager.appwidget.a.c();
        }
        if (SubscriptionsManager.f42369k.a().w()) {
            o3.i.f();
        }
        LocalPushMgr.f56837f.a().u();
        MethodRecorder.o(14038);
    }

    private final void j2(Bundle bundle) {
        MethodRecorder.i(14010);
        n0.j();
        com.android.thememanager.basemodule.utils.z1.N(this, this.f41159f.getVolumeType());
        e2().p();
        o3.h.I0();
        Intent intent = getIntent();
        f0.o(intent, "getIntent(...)");
        l2(intent);
        W1(getIntent());
        V1();
        n2(bundle, getIntent(), false);
        MethodRecorder.o(14010);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final ThemeMainViewModel k2(ThemeResourceTabActivity themeResourceTabActivity) {
        MethodRecorder.i(14036);
        ThemeMainViewModel themeMainViewModel = (ThemeMainViewModel) themeResourceTabActivity.W0(ThemeMainViewModel.class);
        MethodRecorder.o(14036);
        return themeMainViewModel;
    }

    private final void l2(Intent intent) {
        Uri uriN;
        MethodRecorder.i(14027);
        String stringExtra = intent.getStringExtra("pushFrom");
        if (!TextUtils.isEmpty(stringExtra) && f0.g("fcm", stringExtra) && (uriN = com.android.thememanager.basemodule.utils.z0.n(intent.getStringExtra(a3.i.b.f591c))) != null) {
            Intent intent2 = new Intent(com.android.thememanager.basemodule.resource.e.f40967m);
            intent2.setData(uriN);
            startActivity(intent2);
        }
        MethodRecorder.o(14027);
    }

    private final void m2() {
        MethodRecorder.i(14011);
        Intent intent = getIntent();
        if (intent != null) {
            this.f35401q = intent.getBooleanExtra(com.android.thememanager.basemodule.resource.e.f40955a, false);
        }
        MethodRecorder.o(14011);
    }

    private final void n2(Bundle bundle, Intent intent, boolean z10) {
        String stringExtra;
        Set<String> categories;
        MethodRecorder.i(14030);
        if (intent == null) {
            MethodRecorder.o(14030);
            return;
        }
        if (z10 && (categories = intent.getCategories()) != null && categories.contains("android.intent.category.LAUNCHER")) {
            l7.a.t("TabRevision", "start from launcher return", new Object[0]);
            MethodRecorder.o(14030);
            return;
        }
        if (bundle != null && !TextUtils.isEmpty(bundle.getString(f35398y))) {
            stringExtra = bundle.getString(f35398y, "home");
        } else if (!intent.hasExtra(a3.c.I1) || (stringExtra = intent.getStringExtra(a3.c.I1)) == null) {
            stringExtra = "home";
        }
        if (f0.g(stringExtra, "home")) {
            String strD2 = d2(intent, bundle);
            l7.a.t("TabRevision", "outerTabId： " + stringExtra + ",innerTabId： " + strD2, new Object[0]);
            if (z10 && strD2 != null) {
                e2().f57525f.o(strD2);
            }
        }
        BottomNavigationBarLayout bottomNavigationBarLayout = this.f35403s;
        if (bottomNavigationBarLayout == null) {
            f0.S("bottomContainer");
            bottomNavigationBarLayout = null;
        }
        bottomNavigationBarLayout.O(stringExtra, intent, bundle);
        MethodRecorder.o(14030);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void o2() {
        MethodRecorder.i(14022);
        if (o3.h.Z()) {
            BottomNavigationBarLayout bottomNavigationBarLayout = this.f35403s;
            if (bottomNavigationBarLayout == null) {
                f0.S("bottomContainer");
                bottomNavigationBarLayout = null;
            }
            bottomNavigationBarLayout.P(LittleDotHintType.VERSION);
        }
        MethodRecorder.o(14022);
    }

    private final void p2() {
        MethodRecorder.i(14033);
        if (com.android.thememanager.basemodule.privacy.a.d()) {
            MethodRecorder.o(14033);
            return;
        }
        androidx.localbroadcastmanager.content.a.b(this).c(this.f35407w, new IntentFilter(com.android.thememanager.basemodule.resource.constants.e.Xm));
        MethodRecorder.o(14033);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void q2(Intent intent, com.android.thememanager.theme.main.home.model.d dVar, Bundle bundle) {
        Fragment fragmentA;
        MethodRecorder.i(14015);
        androidx.fragment.app.n0 n0VarU = getSupportFragmentManager().u();
        f0.o(n0VarU, "beginTransaction(...)");
        Fragment fragmentS0 = getSupportFragmentManager().s0(dVar.g());
        BaseFragment baseFragment = this.f35405u;
        if (baseFragment != null) {
            n0VarU.y(baseFragment);
            n0VarU.O(baseFragment, Lifecycle.State.STARTED);
        }
        if (fragmentS0 == null) {
            String strG = dVar.g();
            if (f0.g(strG, "category")) {
                fragmentA = CategoryFragment.f57529y.a();
            } else if (f0.g(strG, "mine")) {
                fragmentA = AccountFragmentV2.Y1("");
                BottomNavigationBarLayout bottomNavigationBarLayout = this.f35403s;
                if (bottomNavigationBarLayout == null) {
                    f0.S("bottomContainer");
                    bottomNavigationBarLayout = null;
                }
                bottomNavigationBarLayout.P(LittleDotHintType.NONE);
                f0.m(fragmentA);
            } else {
                fragmentA = HomeFragment.f57566t.a(d2(intent, bundle));
            }
            fragmentS0 = fragmentA;
            f0.m(fragmentS0);
            n0VarU.g(R.id.container, fragmentS0, dVar.g());
            n0VarU.O(fragmentS0, Lifecycle.State.RESUMED);
        } else {
            n0VarU.T(fragmentS0);
            n0VarU.O(fragmentS0, Lifecycle.State.RESUMED);
        }
        s2(fragmentS0);
        this.f35405u = (BaseFragment) fragmentS0;
        n0VarU.r();
        MethodRecorder.o(14015);
    }

    private final void s2(com.android.thememanager.basemodule.analysis.c cVar) {
        String strQ;
        MethodRecorder.i(14016);
        androidx.savedstate.f fVar = this.f35405u;
        if (fVar != null) {
            f0.n(fVar, "null cannot be cast to non-null type com.android.thememanager.basemodule.analysis.ITrackPage");
            strQ = ((com.android.thememanager.basemodule.analysis.c) fVar).q();
        } else {
            strQ = "";
        }
        com.android.thememanager.theme.main.a.h(cVar.q(), strQ, b1());
        MethodRecorder.o(14016);
    }

    private final void t2() {
        MethodRecorder.i(14034);
        androidx.localbroadcastmanager.content.a.b(this).f(this.f35407w);
        MethodRecorder.o(14034);
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity
    protected int Y0() {
        MethodRecorder.i(14007);
        MethodRecorder.o(14007);
        return R.layout.home_page_layout;
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity
    @he.k
    protected ResourceContext Z0() {
        MethodRecorder.i(14023);
        BaseFragment baseFragment = this.f35405u;
        if (baseFragment != null) {
            f0.m(baseFragment);
            if (baseFragment.G1() != null) {
                BaseFragment baseFragment2 = this.f35405u;
                f0.m(baseFragment2);
                ResourceContext resourceContextG1 = baseFragment2.G1();
                f0.o(resourceContextG1, "getResContext(...)");
                MethodRecorder.o(14023);
                return resourceContextG1;
            }
        }
        ResourceContext resourceContextZ0 = super.Z0();
        f0.o(resourceContextZ0, "getCurrentResContext(...)");
        MethodRecorder.o(14023);
        return resourceContextZ0;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.android.thememanager.basemodule.ui.BaseActivity, miuix.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onCreate(@he.l Bundle bundle) {
        EventRecorder.a(2, "com/android/thememanager/ThemeResourceTabActivity", "onCreate");
        MethodRecorder.i(14008);
        LifeCycleRecorder.onTraceBegin(2, "com/android/thememanager/ThemeResourceTabActivity", "onCreate");
        ThemeIntentFlattenUtils.b(getIntent());
        m2();
        super.onCreate(bundle);
        s0.a(this);
        Window window = getWindow();
        if (window != null) {
            window.addFlags(androidx.media3.common.k.W0);
        }
        f2();
        j2(bundle);
        Z1();
        y2.a.f174497a.e(this);
        p2();
        LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/ThemeResourceTabActivity", "onCreate");
        MethodRecorder.o(14008);
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity, miuix.appcompat.app.AppCompatActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onDestroy() {
        EventRecorder.a(2, "com/android/thememanager/ThemeResourceTabActivity", "onDestroy");
        MethodRecorder.i(14024);
        LifeCycleRecorder.onTraceBegin(2, "com/android/thememanager/ThemeResourceTabActivity", "onDestroy");
        super.onDestroy();
        b3.j().f();
        VersionUpgrade.INSTANCE.removeUIRefreshListener();
        o3.h.H0(true);
        com.android.thememanager.basemodule.utils.device.d.b();
        y2.a aVar = y2.a.f174497a;
        aVar.f(this);
        aVar.h();
        t2();
        LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/ThemeResourceTabActivity", "onDestroy");
        MethodRecorder.o(14024);
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity, androidx.activity.ComponentActivity, android.app.Activity
    protected void onNewIntent(@he.k Intent intent) {
        MethodRecorder.i(14026);
        f0.p(intent, "intent");
        super.onNewIntent(intent);
        ThemeIntentFlattenUtils.b(intent);
        n2(null, intent, true);
        l2(intent);
        w1(intent);
        if (!W1(intent)) {
            Y1(intent, false);
        }
        MethodRecorder.o(14026);
    }

    @Override // androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onPause() {
        EventRecorder.a(2, "com/android/thememanager/ThemeResourceTabActivity", "onPause");
        MethodRecorder.i(14018);
        LifeCycleRecorder.onTraceBegin(2, "com/android/thememanager/ThemeResourceTabActivity", "onPause");
        super.onPause();
        b3.j().i();
        LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/ThemeResourceTabActivity", "onPause");
        MethodRecorder.o(14018);
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity, androidx.fragment.app.FragmentActivity, android.app.Activity
    protected void onResume() {
        EventRecorder.a(2, "com/android/thememanager/ThemeResourceTabActivity", "onResume");
        MethodRecorder.i(14017);
        LifeCycleRecorder.onTraceBegin(2, "com/android/thememanager/ThemeResourceTabActivity", "onResume");
        super.onResume();
        s0.a(this);
        Window window = getWindow();
        if (window != null) {
            window.addFlags(androidx.media3.common.k.W0);
        }
        b3.j().q(this.f35400p);
        y2.a aVar = y2.a.f174497a;
        if (!aVar.c()) {
            aVar.j(true);
            aVar.g(this);
        }
        if (this.f35404t) {
            this.f35404t = false;
            U1();
        }
        if (s1()) {
            com.android.thememanager.basemodule.utils.device.d.j();
        }
        LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/ThemeResourceTabActivity", "onResume");
        MethodRecorder.o(14017);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.android.thememanager.basemodule.ui.BaseActivity, miuix.appcompat.app.AppCompatActivity, androidx.activity.ComponentActivity, androidx.core.app.ComponentActivity, android.app.Activity
    public void onSaveInstanceState(@he.k Bundle outState) {
        MethodRecorder.i(14025);
        f0.p(outState, "outState");
        BottomNavigationBarLayout bottomNavigationBarLayout = this.f35403s;
        BottomNavigationBarLayout bottomNavigationBarLayout2 = null;
        if (bottomNavigationBarLayout == null) {
            f0.S("bottomContainer");
            bottomNavigationBarLayout = null;
        }
        int selectedIndex = bottomNavigationBarLayout.getSelectedIndex();
        BottomNavigationBarLayout bottomNavigationBarLayout3 = this.f35403s;
        if (bottomNavigationBarLayout3 == null) {
            f0.S("bottomContainer");
        } else {
            bottomNavigationBarLayout2 = bottomNavigationBarLayout3;
        }
        com.android.thememanager.theme.main.home.model.d dVarN = bottomNavigationBarLayout2.N(selectedIndex);
        if (selectedIndex >= 0 && dVarN != null) {
            String strG = dVarN.g();
            outState.putString(f35398y, strG);
            l7.a.t("TabRevision", "onSaveInstanceState outerTabId: " + strG, new Object[0]);
        }
        super.onSaveInstanceState(outState);
        MethodRecorder.o(14025);
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity
    public boolean q1() {
        MethodRecorder.i(14028);
        MethodRecorder.o(14028);
        return true;
    }

    public final void r2() {
        MethodRecorder.i(14032);
        com.android.thememanager.theme.main.a.b(e2().s());
        MethodRecorder.o(14032);
    }

    @Override // com.android.thememanager.basemodule.ui.BaseActivity
    public boolean s1() {
        MethodRecorder.i(14029);
        MethodRecorder.o(14029);
        return true;
    }
}
