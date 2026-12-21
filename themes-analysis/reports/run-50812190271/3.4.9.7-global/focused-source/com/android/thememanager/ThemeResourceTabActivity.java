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
import androidx.fragment.app.q0;
import androidx.lifecycle.k0;
import androidx.lifecycle.x0;
import com.android.thememanager.basemodule.model.ResourceContext;
import com.android.thememanager.basemodule.router.app.LaunchSourceAndKeyListenService;
import com.android.thememanager.basemodule.upgrade.VersionUpgradeResponse;
import com.android.thememanager.basemodule.utils.c4;
import com.android.thememanager.basemodule.utils.e1;
import com.android.thememanager.basemodule.utils.h3;
import com.android.thememanager.basemodule.utils.n2;
import com.android.thememanager.basemodule.utils.r1;
import com.android.thememanager.basemodule.utils.s3;
import com.android.thememanager.basemodule.utils.w2;
import com.android.thememanager.theme.widget.BottomNavigationBarLayout;
import com.android.thememanager.util.f1;
import com.android.thememanager.util.r0;
import com.miui.miapm.block.core.LifeCycleRecorder;
import com.miui.miapm.block.core.MethodRecorder;
import com.miui.miapm.record.EventRecorder;
import java.util.List;
import java.util.Set;
import kotlin.Function;
import kotlin.Lazy;
import kotlin.LazyKt;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.FunctionAdapter;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.SourceDebugExtension;

/* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
/* JADX INFO: loaded from: classes6.dex */
@SourceDebugExtension({"SMAP\nThemeResourceTabActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ThemeResourceTabActivity.kt\ncom/android/thememanager/ThemeResourceTabActivity\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,493:1\n1#2:494\n*E\n"})
public final class ThemeResourceTabActivity extends com.android.thememanager.basemodule.ui.a {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    @mg.l
    public static final a f52779i = new a(null);

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    @mg.l
    private static final String f52780j = "saved_outer_tab";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    @mg.l
    private static final String f52781k = "TabRevision";

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    @mg.m
    private TextView f52782a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private boolean f52783b;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private BottomNavigationBarLayout f52785d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private boolean f52786e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    @mg.m
    private com.android.thememanager.basemodule.ui.c f52787f;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    @mg.l
    private final Lazy f52784c = LazyKt.lazy(new Function0() { // from class: com.android.thememanager.x
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            return ThemeResourceTabActivity.b1(this.f86324a);
        }
    });

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    @mg.l
    private e f52788g = new e();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    @mg.l
    private final BroadcastReceiver f52789h = new c();

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    public static final class a {
        public /* synthetic */ a(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private a() {
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    public static final class b implements com.android.thememanager.basemodule.upgrade.f.d {
        b() {
        }

        @Override // com.android.thememanager.basemodule.upgrade.f.d
        public /* bridge */ /* synthetic */ void a(Boolean bool) {
            c(bool.booleanValue());
        }

        @Override // com.android.thememanager.basemodule.upgrade.f.d
        public void b() {
            MethodRecorder.i(21216);
            ThemeResourceTabActivity.this.f1();
            MethodRecorder.o(21216);
        }

        public void c(boolean z10) {
            MethodRecorder.i(21217);
            if (!z10) {
                ThemeResourceTabActivity.this.O0();
            }
            MethodRecorder.o(21217);
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    public static final class c extends BroadcastReceiver {
        c() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            EventRecorder.a(4, "com/android/thememanager/ThemeResourceTabActivity$refreshReceiver$1", "onReceive");
            MethodRecorder.i(21091);
            LifeCycleRecorder.onTraceBegin(4, "com/android/thememanager/ThemeResourceTabActivity$refreshReceiver$1", "onReceive");
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(intent, "intent");
            if (TextUtils.equals(intent.getStringExtra(com.android.thememanager.basemodule.privacy.a.f59213g), "setting")) {
                ThemeResourceTabActivity.this.f52786e = true;
            }
            LifeCycleRecorder.onTraceEnd(4, "com/android/thememanager/ThemeResourceTabActivity$refreshReceiver$1", "onReceive");
            MethodRecorder.o(21091);
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    static final class d implements x0, FunctionAdapter {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final /* synthetic */ Function1 f52792a;

        d(Function1 function) {
            Intrinsics.checkNotNullParameter(function, "function");
            this.f52792a = function;
        }

        public final boolean equals(@mg.m Object obj) {
            MethodRecorder.i(20559);
            boolean zAreEqual = false;
            if ((obj instanceof x0) && (obj instanceof FunctionAdapter)) {
                zAreEqual = Intrinsics.areEqual(getFunctionDelegate(), ((FunctionAdapter) obj).getFunctionDelegate());
            }
            MethodRecorder.o(20559);
            return zAreEqual;
        }

        @Override // kotlin.jvm.internal.FunctionAdapter
        @mg.l
        public final Function<?> getFunctionDelegate() {
            MethodRecorder.i(20558);
            Function1 function1 = this.f52792a;
            MethodRecorder.o(20558);
            return function1;
        }

        public final int hashCode() {
            MethodRecorder.i(20560);
            int iHashCode = getFunctionDelegate().hashCode();
            MethodRecorder.o(20560);
            return iHashCode;
        }

        @Override // androidx.lifecycle.x0
        public final /* synthetic */ void onChanged(Object obj) {
            this.f52792a.invoke(obj);
        }
    }

    /* JADX INFO: compiled from: r8-map-id-e5fa43fc72c2276b7092f19bc0a65c6ce555bde47f626d80f59eee9da9c45047 */
    public static final class e implements com.android.thememanager.theme.widget.g {
        e() {
        }

        @Override // com.android.thememanager.theme.widget.g
        public void a(Intent intent, com.android.thememanager.theme.main.home.model.d tabConfig, Bundle bundle) {
            MethodRecorder.i(21952);
            Intrinsics.checkNotNullParameter(tabConfig, "tabConfig");
            ThemeResourceTabActivity.this.h1(intent, tabConfig, bundle);
            MethodRecorder.o(21952);
        }
    }

    private final void L0() {
        MethodRecorder.i(21209);
        recreate();
        ((LaunchSourceAndKeyListenService) com.android.thememanager.basemodule.router.a.f59479a.a(this).p(LaunchSourceAndKeyListenService.class)).J(true);
        MethodRecorder.o(21209);
    }

    private final void M0() {
        MethodRecorder.i(21187);
        this.f52782a = (TextView) findViewById(R.id.downloaded_notification);
        this.f52785d = (BottomNavigationBarLayout) findViewById(R.id.bottom_container);
        List<com.android.thememanager.theme.main.home.model.d> listA = com.android.thememanager.theme.main.home.model.a.f78243a.a(T0());
        if (listA.isEmpty()) {
            h3.i(R.string.region_not_support, 1);
            Log.i("TabRevision", "region_not_support");
            finish();
            MethodRecorder.o(21187);
            return;
        }
        BottomNavigationBarLayout bottomNavigationBarLayout = this.f52785d;
        BottomNavigationBarLayout bottomNavigationBarLayout2 = null;
        if (bottomNavigationBarLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("bottomContainer");
            bottomNavigationBarLayout = null;
        }
        bottomNavigationBarLayout.removeAllViews();
        int size = listA.size();
        for (int i10 = 0; i10 < size; i10++) {
            BottomNavigationBarLayout bottomNavigationBarLayout3 = this.f52785d;
            if (bottomNavigationBarLayout3 == null) {
                Intrinsics.throwUninitializedPropertyAccessException("bottomContainer");
                bottomNavigationBarLayout3 = null;
            }
            bottomNavigationBarLayout3.H(listA.get(i10));
        }
        BottomNavigationBarLayout bottomNavigationBarLayout4 = this.f52785d;
        if (bottomNavigationBarLayout4 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("bottomContainer");
        } else {
            bottomNavigationBarLayout2 = bottomNavigationBarLayout4;
        }
        bottomNavigationBarLayout2.setOnTabItemClickListener(this.f52788g);
        s3.x0(findViewById(R.id.home_page));
        MethodRecorder.o(21187);
    }

    private final boolean N0(Intent intent) {
        MethodRecorder.i(21194);
        if (intent == null || ((VersionUpgradeResponse.UpdateData) intent.getSerializableExtra(l3.c.bI)) == null || !com.android.thememanager.basemodule.upgrade.f.INSTANCE.isUpgradePushV2()) {
            MethodRecorder.o(21194);
            return false;
        }
        com.android.thememanager.basemodule.router.c.k(this);
        intent.removeExtra(l3.c.bI);
        com.android.thememanager.theme.main.a.a();
        MethodRecorder.o(21194);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void O0() {
        MethodRecorder.i(21195);
        if (this.f52783b) {
            MethodRecorder.o(21195);
            return;
        }
        com.android.thememanager.basemodule.ui.c cVar = this.f52787f;
        if (cVar == null) {
            MethodRecorder.o(21195);
        } else if (cVar instanceof com.android.thememanager.mine.minev2.c) {
            MethodRecorder.o(21195);
        } else {
            com.android.thememanager.view.openscreen.g.c(this);
            MethodRecorder.o(21195);
        }
    }

    private final void P0(Intent intent, boolean z10) {
        MethodRecorder.i(21193);
        if (!s3.U(this)) {
            MethodRecorder.o(21193);
            return;
        }
        VersionUpgradeResponse.UpdateData updateData = (VersionUpgradeResponse.UpdateData) intent.getSerializableExtra(l3.c.bI);
        com.android.thememanager.basemodule.upgrade.f fVar = com.android.thememanager.basemodule.upgrade.f.INSTANCE;
        fVar.setOnUIRefreshListener(new b());
        fVar.checkOrShowUpdates(findViewById(R.id.home_page), updateData, z10);
        f1();
        MethodRecorder.o(21193);
    }

    private final void Q0() {
        MethodRecorder.i(21186);
        com.android.thememanager.theme.main.home.helper.s.f78198o.a().k(this, new d(new Function1() { // from class: com.android.thememanager.u
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return ThemeResourceTabActivity.R0(this.f78435a, (com.android.thememanager.theme.main.home.helper.i) obj);
            }
        }));
        V0().f78003l.k(this, new d(new Function1() { // from class: com.android.thememanager.v
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return ThemeResourceTabActivity.S0(this.f78875a, (com.android.thememanager.theme.main.home.helper.i) obj);
            }
        }));
        MethodRecorder.o(21186);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit R0(ThemeResourceTabActivity themeResourceTabActivity, com.android.thememanager.theme.main.home.helper.i type) {
        MethodRecorder.i(21214);
        Intrinsics.checkNotNullParameter(type, "type");
        BottomNavigationBarLayout bottomNavigationBarLayout = themeResourceTabActivity.f52785d;
        if (bottomNavigationBarLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("bottomContainer");
            bottomNavigationBarLayout = null;
        }
        bottomNavigationBarLayout.N(type);
        Unit unit = Unit.INSTANCE;
        MethodRecorder.o(21214);
        return unit;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit S0(ThemeResourceTabActivity themeResourceTabActivity, com.android.thememanager.theme.main.home.helper.i type) {
        MethodRecorder.i(21215);
        Intrinsics.checkNotNullParameter(type, "type");
        BottomNavigationBarLayout bottomNavigationBarLayout = themeResourceTabActivity.f52785d;
        if (bottomNavigationBarLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("bottomContainer");
            bottomNavigationBarLayout = null;
        }
        bottomNavigationBarLayout.N(type);
        Unit unit = Unit.INSTANCE;
        MethodRecorder.o(21215);
        return unit;
    }

    private final com.android.thememanager.theme.main.home.helper.f T0() {
        MethodRecorder.i(21188);
        com.android.thememanager.theme.main.home.helper.f fVar = com.android.thememanager.theme.main.home.helper.f.NORMAL;
        if (!f1.n()) {
            fVar = com.android.thememanager.theme.main.home.helper.f.NONE;
        }
        MethodRecorder.o(21188);
        return fVar;
    }

    private final String U0(Intent intent, Bundle bundle) {
        String stringExtra;
        MethodRecorder.i(21205);
        V0().F(true);
        if (intent == null || !intent.hasExtra(l3.c.gH)) {
            if (bundle != null) {
                V0().F(false);
            }
            stringExtra = null;
        } else {
            stringExtra = intent.getStringExtra(l3.c.gH);
            V0().F(false);
        }
        MethodRecorder.o(21205);
        return stringExtra;
    }

    private final com.android.thememanager.theme.main.c V0() {
        MethodRecorder.i(21180);
        com.android.thememanager.theme.main.c cVar = (com.android.thememanager.theme.main.c) this.f52784c.getValue();
        MethodRecorder.o(21180);
        return cVar;
    }

    private final void W0() {
        MethodRecorder.i(21183);
        Looper.myQueue().addIdleHandler(new MessageQueue.IdleHandler() { // from class: com.android.thememanager.w
            @Override // android.os.MessageQueue.IdleHandler
            public final boolean queueIdle() {
                return ThemeResourceTabActivity.X0(this.f85282a);
            }
        });
        MethodRecorder.o(21183);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean X0(final ThemeResourceTabActivity themeResourceTabActivity) {
        MethodRecorder.i(21213);
        new com.android.thememanager.basemodule.miuixcompat.e.b(themeResourceTabActivity, new n2(new Runnable() { // from class: com.android.thememanager.y
            @Override // java.lang.Runnable
            public final void run() {
                ThemeResourceTabActivity.Y0(this.f86325a);
            }
        })).d();
        com.android.thememanager.basemodule.utils.z.b(new Runnable() { // from class: com.android.thememanager.z
            @Override // java.lang.Runnable
            public final void run() {
                ThemeResourceTabActivity.Z0();
            }
        });
        MethodRecorder.o(21213);
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void Y0(ThemeResourceTabActivity themeResourceTabActivity) {
        MethodRecorder.i(21211);
        Intent intent = themeResourceTabActivity.getIntent();
        Intrinsics.checkNotNullExpressionValue(intent, "getIntent(...)");
        themeResourceTabActivity.P0(intent, true);
        MethodRecorder.o(21211);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void Z0() {
        MethodRecorder.i(21212);
        com.android.thememanager.util.a0.n();
        if (com.android.thememanager.basemodule.privacy.a.a()) {
            com.android.thememanager.appwidget.a.c();
        }
        if (com.android.thememanager.basemodule.utils.wallpaper.n.f61060r.a().D()) {
            z3.i.f();
        }
        com.android.thememanager.push.local.b.f77295m.a().C();
        MethodRecorder.o(21212);
    }

    private final void a1(Bundle bundle) {
        MethodRecorder.i(21184);
        e1.k();
        w2.O(this, this.mResContext.getVolumeType());
        V0().y();
        z3.h.H0();
        Intent intent = getIntent();
        Intrinsics.checkNotNullExpressionValue(intent, "getIntent(...)");
        c1(intent);
        N0(getIntent());
        M0();
        e1(bundle, getIntent(), false);
        MethodRecorder.o(21184);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final com.android.thememanager.theme.main.c b1(ThemeResourceTabActivity themeResourceTabActivity) {
        MethodRecorder.i(21210);
        com.android.thememanager.theme.main.c cVar = (com.android.thememanager.theme.main.c) themeResourceTabActivity.getActivityScopeViewModel(com.android.thememanager.theme.main.c.class);
        MethodRecorder.o(21210);
        return cVar;
    }

    private final void c1(Intent intent) {
        Uri uriN;
        MethodRecorder.i(21201);
        String stringExtra = intent.getStringExtra("pushFrom");
        if (!TextUtils.isEmpty(stringExtra) && Intrinsics.areEqual("fcm", stringExtra) && (uriN = r1.n(intent.getStringExtra(l3.i.b.f177658c))) != null) {
            Intent intent2 = new Intent(com.android.thememanager.basemodule.resource.f.f59367m);
            intent2.setData(uriN);
            startActivity(intent2);
        }
        MethodRecorder.o(21201);
    }

    private final void d1() {
        MethodRecorder.i(21185);
        Intent intent = getIntent();
        if (intent != null) {
            this.f52783b = intent.getBooleanExtra(com.android.thememanager.basemodule.resource.f.f59355a, false);
        }
        MethodRecorder.o(21185);
    }

    private final void e1(Bundle bundle, Intent intent, boolean z10) {
        String stringExtra;
        Set<String> categories;
        MethodRecorder.i(21204);
        if (intent == null) {
            MethodRecorder.o(21204);
            return;
        }
        if (z10 && (categories = intent.getCategories()) != null && categories.contains("android.intent.category.LAUNCHER")) {
            z8.a.t("TabRevision", "start from launcher return", new Object[0]);
            MethodRecorder.o(21204);
            return;
        }
        if (bundle != null && !TextUtils.isEmpty(bundle.getString(f52780j))) {
            stringExtra = bundle.getString(f52780j, "home");
        } else if (!intent.hasExtra(l3.c.hH) || (stringExtra = intent.getStringExtra(l3.c.hH)) == null) {
            stringExtra = "home";
        }
        if (Intrinsics.areEqual(stringExtra, "home")) {
            String strU0 = U0(intent, bundle);
            z8.a.t("TabRevision", "outerTabId： " + stringExtra + ",innerTabId： " + strU0, new Object[0]);
            if (z10 && strU0 != null) {
                V0().f78004m.o(strU0);
            }
        }
        BottomNavigationBarLayout bottomNavigationBarLayout = this.f52785d;
        if (bottomNavigationBarLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("bottomContainer");
            bottomNavigationBarLayout = null;
        }
        bottomNavigationBarLayout.M(stringExtra, intent, bundle);
        MethodRecorder.o(21204);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void f1() {
        MethodRecorder.i(21196);
        if (z3.h.Y()) {
            BottomNavigationBarLayout bottomNavigationBarLayout = this.f52785d;
            if (bottomNavigationBarLayout == null) {
                Intrinsics.throwUninitializedPropertyAccessException("bottomContainer");
                bottomNavigationBarLayout = null;
            }
            bottomNavigationBarLayout.N(com.android.thememanager.theme.main.home.helper.i.VERSION);
        }
        MethodRecorder.o(21196);
    }

    private final void g1() {
        MethodRecorder.i(21207);
        if (com.android.thememanager.basemodule.privacy.a.d()) {
            MethodRecorder.o(21207);
            return;
        }
        androidx.localbroadcastmanager.content.a.b(this).c(this.f52789h, new IntentFilter(com.android.thememanager.basemodule.resource.constants.e.Kx));
        MethodRecorder.o(21207);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final void h1(Intent intent, com.android.thememanager.theme.main.home.model.d dVar, Bundle bundle) {
        Fragment fragmentA;
        MethodRecorder.i(21189);
        q0 q0VarU = getSupportFragmentManager().u();
        Intrinsics.checkNotNullExpressionValue(q0VarU, "beginTransaction(...)");
        Fragment fragmentS0 = getSupportFragmentManager().s0(dVar.g());
        com.android.thememanager.basemodule.ui.c cVar = this.f52787f;
        if (cVar != null) {
            q0VarU.u(cVar);
            q0VarU.K(cVar, androidx.lifecycle.a0.b.STARTED);
        }
        if (fragmentS0 == null) {
            String strG = dVar.g();
            if (Intrinsics.areEqual(strG, "category")) {
                fragmentA = com.android.thememanager.theme.main.category.j.A.a();
            } else if (Intrinsics.areEqual(strG, "mine")) {
                fragmentA = com.android.thememanager.mine.minev2.c.b2("");
                BottomNavigationBarLayout bottomNavigationBarLayout = this.f52785d;
                if (bottomNavigationBarLayout == null) {
                    Intrinsics.throwUninitializedPropertyAccessException("bottomContainer");
                    bottomNavigationBarLayout = null;
                }
                bottomNavigationBarLayout.N(com.android.thememanager.theme.main.home.helper.i.NONE);
                Intrinsics.checkNotNull(fragmentA);
            } else {
                fragmentA = com.android.thememanager.theme.main.home.e.f78142w.a(U0(intent, bundle));
            }
            fragmentS0 = fragmentA;
            Intrinsics.checkNotNull(fragmentS0);
            q0VarU.c(R.id.container, fragmentS0, dVar.g());
            q0VarU.K(fragmentS0, androidx.lifecycle.a0.b.RESUMED);
        } else {
            q0VarU.P(fragmentS0);
            q0VarU.K(fragmentS0, androidx.lifecycle.a0.b.RESUMED);
        }
        j1(fragmentS0);
        this.f52787f = (com.android.thememanager.basemodule.ui.c) fragmentS0;
        q0VarU.n();
        MethodRecorder.o(21189);
    }

    private final void j1(com.android.thememanager.basemodule.analysis.c cVar) {
        String strK;
        MethodRecorder.i(21190);
        k0 k0Var = this.f52787f;
        if (k0Var != null) {
            Intrinsics.checkNotNull(k0Var, "null cannot be cast to non-null type com.android.thememanager.basemodule.analysis.ITrackPage");
            strK = ((com.android.thememanager.basemodule.analysis.c) k0Var).k();
        } else {
            strK = "";
        }
        com.android.thememanager.theme.main.a.h(cVar.k(), strK, getEntranceSource());
        MethodRecorder.o(21190);
    }

    private final void k1() {
        MethodRecorder.i(21208);
        androidx.localbroadcastmanager.content.a.b(this).f(this.f52789h);
        MethodRecorder.o(21208);
    }

    @Override // com.android.thememanager.basemodule.ui.b
    protected int getContentViewResId() {
        MethodRecorder.i(21181);
        MethodRecorder.o(21181);
        return R.layout.home_page_layout;
    }

    @Override // com.android.thememanager.basemodule.ui.b
    @mg.l
    protected ResourceContext getCurrentResContext() {
        MethodRecorder.i(21197);
        com.android.thememanager.basemodule.ui.c cVar = this.f52787f;
        if (cVar != null) {
            Intrinsics.checkNotNull(cVar);
            if (cVar.F1() != null) {
                com.android.thememanager.basemodule.ui.c cVar2 = this.f52787f;
                Intrinsics.checkNotNull(cVar2);
                ResourceContext resourceContextF1 = cVar2.F1();
                Intrinsics.checkNotNullExpressionValue(resourceContextF1, "getResContext(...)");
                MethodRecorder.o(21197);
                return resourceContextF1;
            }
        }
        ResourceContext currentResContext = super.getCurrentResContext();
        Intrinsics.checkNotNullExpressionValue(currentResContext, "getCurrentResContext(...)");
        MethodRecorder.o(21197);
        return currentResContext;
    }

    public final void i1() {
        MethodRecorder.i(21206);
        com.android.thememanager.theme.main.a.b(V0().B());
        MethodRecorder.o(21206);
    }

    @Override // com.android.thememanager.basemodule.ui.b
    public boolean isHomePage() {
        MethodRecorder.i(21202);
        MethodRecorder.o(21202);
        return true;
    }

    @Override // com.android.thememanager.basemodule.ui.b
    public boolean isOnlinePage() {
        MethodRecorder.i(21203);
        MethodRecorder.o(21203);
        return true;
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.android.thememanager.basemodule.ui.b, miuix.appcompat.app.AppCompatActivity, androidx.fragment.app.q, androidx.activity.l, androidx.core.app.m, android.app.Activity
    public void onCreate(@mg.m Bundle bundle) {
        EventRecorder.a(2, "com/android/thememanager/ThemeResourceTabActivity", "onCreate");
        MethodRecorder.i(21182);
        LifeCycleRecorder.onTraceBegin(2, "com/android/thememanager/ThemeResourceTabActivity", "onCreate");
        r0.b(getIntent());
        d1();
        super.onCreate(bundle);
        W0();
        a1(bundle);
        Q0();
        g1();
        com.android.thememanager.basemodule.utils.wallpaper.a.f60935g0 = true;
        s3.z0(findViewById(R.id.home_page));
        LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/ThemeResourceTabActivity", "onCreate");
        MethodRecorder.o(21182);
    }

    @Override // com.android.thememanager.basemodule.ui.b, miuix.appcompat.app.AppCompatActivity, androidx.fragment.app.q, android.app.Activity
    protected void onDestroy() {
        EventRecorder.a(2, "com/android/thememanager/ThemeResourceTabActivity", "onDestroy");
        MethodRecorder.i(21198);
        LifeCycleRecorder.onTraceBegin(2, "com/android/thememanager/ThemeResourceTabActivity", "onDestroy");
        super.onDestroy();
        c4.j().f();
        com.android.thememanager.basemodule.upgrade.f.INSTANCE.removeUIRefreshListener();
        z3.h.G0(true);
        com.android.thememanager.basemodule.utils.device.d.b();
        j3.a.f174842a.e();
        k1();
        com.android.thememanager.basemodule.utils.wallpaper.a.f60935g0 = false;
        LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/ThemeResourceTabActivity", "onDestroy");
        MethodRecorder.o(21198);
    }

    @Override // com.android.thememanager.basemodule.ui.b, androidx.activity.l, android.app.Activity
    protected void onNewIntent(@mg.l Intent intent) {
        MethodRecorder.i(21200);
        Intrinsics.checkNotNullParameter(intent, "intent");
        super.onNewIntent(intent);
        r0.b(intent);
        e1(null, intent, true);
        c1(intent);
        refreshResourceContext(intent);
        if (!N0(intent)) {
            P0(intent, false);
        }
        MethodRecorder.o(21200);
    }

    @Override // androidx.fragment.app.q, android.app.Activity
    protected void onPause() {
        EventRecorder.a(2, "com/android/thememanager/ThemeResourceTabActivity", "onPause");
        MethodRecorder.i(21192);
        LifeCycleRecorder.onTraceBegin(2, "com/android/thememanager/ThemeResourceTabActivity", "onPause");
        super.onPause();
        c4.j().i();
        LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/ThemeResourceTabActivity", "onPause");
        MethodRecorder.o(21192);
    }

    @Override // com.android.thememanager.basemodule.ui.b, androidx.fragment.app.q, android.app.Activity
    protected void onResume() {
        EventRecorder.a(2, "com/android/thememanager/ThemeResourceTabActivity", "onResume");
        MethodRecorder.i(21191);
        LifeCycleRecorder.onTraceBegin(2, "com/android/thememanager/ThemeResourceTabActivity", "onResume");
        super.onResume();
        miuix.appcompat.app.r1.a(this);
        Window window = getWindow();
        if (window != null) {
            window.addFlags(134217728);
        }
        c4.j().r(this.f52782a);
        j3.a aVar = j3.a.f174842a;
        if (!aVar.c()) {
            aVar.g(true);
            aVar.d(this);
        }
        if (this.f52786e) {
            this.f52786e = false;
            L0();
        }
        if (isOnlinePage()) {
            com.android.thememanager.basemodule.utils.device.d.j();
        }
        LifeCycleRecorder.onTraceEnd(2, "com/android/thememanager/ThemeResourceTabActivity", "onResume");
        MethodRecorder.o(21191);
    }

    /* JADX INFO: Access modifiers changed from: protected */
    @Override // com.android.thememanager.basemodule.ui.b, miuix.appcompat.app.AppCompatActivity, androidx.activity.l, androidx.core.app.m, android.app.Activity
    public void onSaveInstanceState(@mg.l Bundle outState) {
        MethodRecorder.i(21199);
        Intrinsics.checkNotNullParameter(outState, "outState");
        BottomNavigationBarLayout bottomNavigationBarLayout = this.f52785d;
        BottomNavigationBarLayout bottomNavigationBarLayout2 = null;
        if (bottomNavigationBarLayout == null) {
            Intrinsics.throwUninitializedPropertyAccessException("bottomContainer");
            bottomNavigationBarLayout = null;
        }
        int selectedIndex = bottomNavigationBarLayout.getSelectedIndex();
        BottomNavigationBarLayout bottomNavigationBarLayout3 = this.f52785d;
        if (bottomNavigationBarLayout3 == null) {
            Intrinsics.throwUninitializedPropertyAccessException("bottomContainer");
        } else {
            bottomNavigationBarLayout2 = bottomNavigationBarLayout3;
        }
        com.android.thememanager.theme.main.home.model.d dVarL = bottomNavigationBarLayout2.L(selectedIndex);
        if (selectedIndex >= 0 && dVarL != null) {
            String strG = dVarL.g();
            outState.putString(f52780j, strG);
            z8.a.t("TabRevision", "onSaveInstanceState outerTabId: " + strG, new Object[0]);
        }
        super.onSaveInstanceState(outState);
        MethodRecorder.o(21199);
    }
}
