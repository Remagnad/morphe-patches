package com.sec.android.app.launcher.search;

import android.content.ContentResolver;
import android.content.Intent;
import android.content.res.Configuration;
import android.graphics.drawable.ColorDrawable;
import android.os.Bundle;
import android.provider.Settings;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import androidx.activity.result.d;
import androidx.fragment.app.n0;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwnerKt;
import com.android.systemui.surfaceeffects.turbulencenoise.TurbulenceNoiseAnimationConfig;
import com.honeyspace.common.Rune;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.common.utils.ViewExtensionKt;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.FinderScreen;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.HoneyScreen;
import com.honeyspace.sdk.HoneySpaceManager;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.entity.HoneySpaceUIComponent;
import com.honeyspace.ui.common.wrapper.RoleManagerWrapper;
import com.samsung.android.emergencymode.SemEmergencyManager;
import com.sec.android.app.launcher.R;
import com.sec.android.app.launcher.search.dex.SearchService;
import dagger.hilt.android.AndroidEntryPoint;
import f9.p1;
import gi.k;
import h8.y2;
import java.io.FileDescriptor;
import java.io.PrintWriter;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import n0.f;
import r9.n;
import sl.c;
import y8.b;

/* JADX INFO: loaded from: classes2.dex */
@AndroidEntryPoint
public final class SearchActivity extends c implements LogTag {

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public static final /* synthetic */ int f8179t = 0;

    @Inject
    public BackgroundManager backgroundManager;

    @Inject
    public GlobalSettingsDataSource globalSettingsDataSource;

    @Inject
    public y2 honeySpaceManagerContainer;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f8180j = "SearchActivity";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public n f8181k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final d f8182l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public um.c f8183m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final String f8184n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final String f8185o;

    @Inject
    public b oneUiSpaceAccessor;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final String f8186p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final String f8187q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final String f8188r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final n0 f8189s;

    @Inject
    public p1 searchableManager;

    public SearchActivity() {
        d dVarRegisterForActivityResult = registerForActivityResult(new c.c(), new f(23, this));
        k.l(dVarRegisterForActivityResult, "registerForActivityResul…allback?.invoke(it)\n    }");
        this.f8182l = dVarRegisterForActivityResult;
        this.f8184n = "VerificationLog";
        this.f8185o = "launch_mode";
        this.f8186p = "launch_activity";
        this.f8187q = "com.sec.android.dexsystemui";
        this.f8188r = "com.sec.android.app.desktoplauncher";
        this.f8189s = new n0(1, this);
    }

    public final void d() {
        n nVar = this.f8181k;
        if (nVar != null) {
            View decorView = getWindow().getDecorView();
            k.l(decorView, "window.decorView");
            ViewExtensionKt.removeView(decorView, nVar.getView());
            nVar.preHide();
            nVar.hide();
            nVar.onDestroy();
        }
        finish();
    }

    @Override // android.app.Activity
    public final void dump(String str, FileDescriptor fileDescriptor, PrintWriter printWriter, String[] strArr) {
        k.m(str, "prefix");
        k.m(printWriter, "writer");
        boolean z2 = true;
        if (strArr != null) {
            if (!(strArr.length == 0)) {
                z2 = false;
            }
        }
        if (z2 || !k.d(strArr[0], "--gcim")) {
            super.dump(str, fileDescriptor, printWriter, strArr);
            return;
        }
        p1 p1Var = this.searchableManager;
        if (p1Var != null) {
            new sl.b(p1Var).a(this, printWriter);
        } else {
            k.Z("searchableManager");
            throw null;
        }
    }

    public final void e() {
        Intent flags = new Intent("android.intent.action.MAIN").addCategory("android.intent.category.HOME").setFlags(268435456);
        k.l(flags, "Intent(Intent.ACTION_MAI…t.FLAG_ACTIVITY_NEW_TASK)");
        startActivity(flags.putExtra(HoneySpaceUIComponent.ENTER_SEARCH_SCREEN, true));
    }

    public final boolean f(ContentResolver contentResolver) {
        int i6;
        try {
            i6 = Settings.System.getInt(contentResolver, "minimal_battery_use", 0);
        } catch (Exception e3) {
            LogTagBuildersKt.errorInfo(this, "e : " + e3);
            i6 = 0;
        }
        return i6 == 1;
    }

    public final boolean g() throws IllegalAccessException {
        boolean z2 = false;
        if (!Rune.Companion.getSUPPORT_DESKTOP_MODE()) {
            return false;
        }
        Class<?> cls = getBaseContext().getResources().getConfiguration().getClass();
        LogTagBuildersKt.info(this, "isNewDex : " + cls.getField("DEX_MODE_NEXT_GEN").getInt(cls));
        if (cls.getField("DEX_MODE_NEXT_GEN").getInt(cls) == cls.getField("dexMode").getInt(getBaseContext().getResources().getConfiguration())) {
            return false;
        }
        y3.c cVar = new y3.c(this);
        if (cVar.d() || (cVar.b() && cVar.c())) {
            z2 = true;
        }
        Intent intent = getIntent();
        Intent intent2 = intent != null ? new Intent(intent) : new Intent();
        intent2.setClass(this, SearchService.class);
        if (z2) {
            setVisible(true);
            startService(intent2);
            finish();
        }
        return z2;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f8180j;
    }

    public final void h() {
        String str;
        String stringExtra = getIntent().getStringExtra("caller");
        String stringExtra2 = getIntent().getStringExtra("from");
        i9.c cVar = i9.c.f14208e;
        if ((stringExtra == null || stringExtra.length() == 0) || !k.d(stringExtra, this.f8187q)) {
            str = ((stringExtra2 == null || stringExtra2.length() == 0) || !k.d(stringExtra2, this.f8188r)) ? "ETC" : "DEX_APPS";
        } else {
            str = "DEX_TRAY";
        }
        cVar.f(SALogging.Constants.Screen.HOME_PAGE, str);
    }

    @Override // androidx.activity.i, android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        k.m(configuration, "newConfig");
        super.onConfigurationChanged(configuration);
        LogTagBuildersKt.info(this, "onConfigurationChanged");
        n nVar = this.f8181k;
        if (nVar != null) {
            nVar.configurationChanged(configuration, 0, false);
        }
    }

    @Override // androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        Log.i(this.f8184n, "onCreate");
        h();
        if (!SemEmergencyManager.isEmergencyMode(this)) {
            ContentResolver contentResolver = getContentResolver();
            k.l(contentResolver, "this.contentResolver");
            if (!f(contentResolver)) {
                y2 y2Var = this.honeySpaceManagerContainer;
                if (y2Var == null) {
                    k.Z("honeySpaceManagerContainer");
                    throw null;
                }
                boolean z2 = false;
                HoneySpaceManager honeySpaceManager$default = HoneySpaceUtility.DefaultImpls.getHoneySpaceManager$default(y2Var, 0, 1, null);
                LogTagBuildersKt.info(this, "onCreate");
                GlobalSettingsDataSource globalSettingsDataSource = this.globalSettingsDataSource;
                if (globalSettingsDataSource == null) {
                    k.Z("globalSettingsDataSource");
                    throw null;
                }
                Integer num = (Integer) globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getMINIMAL_BATTERY_USE()).getValue();
                boolean z3 = num != null && num.intValue() == 1;
                if (z3) {
                    getWindow().clearFlags(AppTransitionParams.TransitionParams.FLAG_WIDTH);
                    getWindow().setStatusBarColor(TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR);
                    getWindow().setBackgroundDrawable(new ColorDrawable(TurbulenceNoiseAnimationConfig.DEFAULT_BACKGROUND_COLOR));
                } else {
                    getWindow().addFlags(AppTransitionParams.TransitionParams.FLAG_WIDTH);
                    getWindow().setStatusBarColor(0);
                }
                setContentView(R.layout.search_activity);
                if (g()) {
                    return;
                }
                if (!dn.n.k0(this.f8186p, getIntent().getStringExtra(this.f8185o), true) && RoleManagerWrapper.INSTANCE.isDefaultHome(this)) {
                    z2 = true;
                }
                if (z2) {
                    LogTagBuildersKt.info(this, "gotoScreen: Finder by pot");
                    e();
                    finish();
                    return;
                }
                if (!z3) {
                    BackgroundManager backgroundManager = this.backgroundManager;
                    if (backgroundManager == null) {
                        k.Z("backgroundManager");
                        throw null;
                    }
                    View rootView = getWindow().getDecorView().getRootView();
                    k.k(rootView, "null cannot be cast to non-null type android.view.ViewGroup");
                    Lifecycle lifecycle = getLifecycle();
                    k.l(lifecycle, "lifecycle");
                    backgroundManager.addViews(this, (ViewGroup) rootView, lifecycle);
                    BackgroundManager backgroundManager2 = this.backgroundManager;
                    if (backgroundManager2 == null) {
                        k.Z("backgroundManager");
                        throw null;
                    }
                    backgroundManager2.checkAndUpdateBackgroundEffect(getResources(), hashCode(), FinderScreen.Normal.INSTANCE, true);
                }
                BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new sl.d(honeySpaceManager$default, this, null), 3, null);
                return;
            }
        }
        boolean zIsEmergencyMode = SemEmergencyManager.isEmergencyMode(this);
        ContentResolver contentResolver2 = getContentResolver();
        k.l(contentResolver2, "this.contentResolver");
        LogTagBuildersKt.info(this, "emergency : " + zIsEmergencyMode + ", " + f(contentResolver2));
        finish();
    }

    @Override // android.app.Activity
    public final void onDestroy() {
        LogTagBuildersKt.info(this, "onDestroy: searchHoney " + this.f8181k);
        d();
        super.onDestroy();
    }

    @Override // androidx.activity.i, android.app.Activity
    public final void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        LogTagBuildersKt.info(this, "onNewIntent: " + intent);
        h();
        if (g()) {
            return;
        }
        if (RoleManagerWrapper.INSTANCE.isDefaultHome(this)) {
            LogTagBuildersKt.info(this, "onNewIntent: gotoScreen Finder by pot");
            e();
            finish();
        } else {
            n nVar = this.f8181k;
            if (nVar != null) {
                HoneyScreen.DefaultImpls.show$default(nVar, FinderScreen.Normal.INSTANCE, false, null, 6, null);
                nVar.preShown(true);
                nVar.onShown();
            }
        }
    }

    @Override // android.app.Activity
    public final void onResume() {
        String str = this.f8184n;
        Log.i(str, "onResume");
        super.onResume();
        Log.i(str, "Executed");
    }
}
