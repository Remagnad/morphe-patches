package com.samsung.app.honeyspace.edge.controller;

import android.content.BroadcastReceiver;
import android.content.ComponentCallbacks;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.database.ContentObserver;
import android.graphics.Insets;
import android.os.Bundle;
import android.os.Handler;
import android.os.PowerManager;
import android.os.Trace;
import android.provider.Settings;
import android.util.Log;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowInsets;
import android.view.animation.AlphaAnimation;
import android.widget.FrameLayout;
import android.widget.RemoteViews;
import com.samsung.android.cocktailbar.Cocktail;
import com.samsung.android.cocktailbar.CocktailBarManager;
import com.samsung.android.cocktailbar.CocktailBarStateInfo;
import com.samsung.android.cocktailbar.CocktailInfo;
import com.samsung.android.sdk.cover.ScoverState;
import com.samsung.android.view.SemWindowManager;
import com.samsung.app.honeyspace.edge.controller.blur.CocktailBlurManager;
import com.samsung.app.honeyspace.edge.controller.panelcontainer.PanelContainerController;
import com.samsung.app.honeyspace.edge.controller.traystate.TrayStateController;
import com.samsung.app.honeyspace.edge.settings.CheckForUpdateProvider;
import com.samsung.app.honeyspace.edge.ui.view.TriggerView;
import com.sec.android.app.launcher.R;
import el.b;
import hk.f;
import hk.j;
import hk.p;
import hk.y;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Locale;
import q0.n;
import wk.c;
import wk.d;
import wk.e;
import wk.h;
import wk.i;
import wk.k;
import wk.l;
import wk.m;
import wk.o;
import wk.q;
import y0.y0;
import zj.a;

/* JADX INFO: loaded from: classes2.dex */
public class CocktailBarUiController implements a {
    private static final String EXTRA_BOOLEAN_IS_VISIBLE_WINDOW = "AxT9IME.isVisibleWindow";
    private static final int FADE_IN_DURATION_MS = 360;
    private static final int ON_TRIM_THRESHOLD_MS = 180000;
    private static final String RESPONSE_AXT9INFO = "ResponseAxT9Info";
    private static final String TAG = "Edge.CocktailBarUiController";
    private final CocktailHostController mCocktailHostController;
    private final CocktailUpdateHandler mCocktailUpdateHandler;
    private final ComponentCallbacks mComponentCallbacks;
    private final Context mContext;
    private final c mCoverStateChanged;
    private final e mDeviceStateManager;
    private final l mDisplayStateChanged;
    private final SemWindowManager.FoldStateListener mFoldStateListener;
    private final CocktailBarUiHandler mHandler;
    private boolean mIsMainWindowCreated;
    private final i mPanelManager;
    private final m mPositionManager;
    private ScreenStateBrRegister mScreenStateBrRegister;
    private final TrayStateController mTrayStateController;
    public b mTriggerContainer;
    private TriggerView mTriggerLayout;
    private final d mUserSetupListener;
    private Window mWindow;
    private boolean mEnable = true;
    private boolean isNeedToDefaultOnStartUp = true;
    private boolean mIsRestoreLastPanel = true;
    private PanelContainerController mPanelContainerController = null;
    private int mLatestAction = 1;
    private CocktailBarManager.CocktailBarStateListener mCocktailBarWindowVisibilityStateListener = null;
    private CocktailBarManager.SystemUiVisibilityListener mSystemUiVisibilityListener = null;
    private OneHandReceiver mOneHandReceiver = null;
    private KeyboardShowReceiver mKeyboardShowReceiver = null;
    private TaskbarReceiver mTaskbarReceiver = null;
    private ContentObserver mEnabledA11yServicesContentObserver = null;
    private ContentObserver mRemoveAnimationObserver = null;
    private PreferredBrReceiver mPreferredBrReceiver = null;
    private long mPrevOnTrimTime = 0;

    public class KeyboardShowReceiver extends BroadcastReceiver {
        public /* synthetic */ KeyboardShowReceiver(CocktailBarUiController cocktailBarUiController, int i6) {
            this();
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            String action = intent.getAction();
            if (CocktailBarUiController.RESPONSE_AXT9INFO.equals(action)) {
                CocktailBarUiController.this.mHandler.sendSipStatusChanged(action, intent.getBooleanExtra(CocktailBarUiController.EXTRA_BOOLEAN_IS_VISIBLE_WINDOW, false));
            }
        }

        private KeyboardShowReceiver() {
        }
    }

    public class OneHandReceiver extends BroadcastReceiver {
        public /* synthetic */ OneHandReceiver(CocktailBarUiController cocktailBarUiController, int i6) {
            this();
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            if ("com.samsung.android.app.cocktailbarservice.OPEN_EDGE_PANEL".equals(intent.getAction())) {
                CocktailBarUiController.this.mCocktailUpdateHandler.sendShowCocktail(-1, CocktailBarUiController.this.isExpandableTray(), 1);
            }
        }

        private OneHandReceiver() {
        }
    }

    public class TaskbarReceiver extends BroadcastReceiver {
        public /* synthetic */ TaskbarReceiver(CocktailBarUiController cocktailBarUiController, int i6) {
            this();
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            String action = intent.getAction();
            if ("com.samsung.android.launcher.TASKBAR_PERFORMED".equals(action)) {
                android.support.v4.media.e.y("onReceive: action = ", action, CocktailBarUiController.TAG);
                CocktailBarUiController.this.mTrayStateController.setUiState(0);
            }
        }

        private TaskbarReceiver() {
        }
    }

    public CocktailBarUiController(Context context) {
        c cVar = new c() { // from class: com.samsung.app.honeyspace.edge.controller.CocktailBarUiController.1
            @Override // wk.c
            public void onCoverStateChanged(boolean z2) {
                Log.i(CocktailBarUiController.TAG, "onCoverStateChanged: cover closed : " + z2 + " ui state : " + CocktailBarUiController.this.mTrayStateController.getCurrentUiState());
                if (z2 && CocktailBarUiController.this.mTrayStateController.getCurrentUiState() == 1) {
                    CocktailBarUiController.this.collapseTray(0);
                }
                CocktailBarUiController.this.mTrayStateController.setCoverState(!z2);
            }
        };
        this.mCoverStateChanged = cVar;
        l lVar = new l() { // from class: com.samsung.app.honeyspace.edge.controller.CocktailBarUiController.2
            @Override // wk.l
            public void onReversedDisplay() {
                Log.i(CocktailBarUiController.TAG, "onReverseDisplay");
                CocktailBarUiController.this.mTrayStateController.setUiState(0);
                p.a(CocktailBarUiController.this.mContext);
                CocktailBarUiController.this.mTrayStateController.updateDisplayCutout();
            }
        };
        this.mDisplayStateChanged = lVar;
        d dVar = new d() { // from class: com.samsung.app.honeyspace.edge.controller.CocktailBarUiController.3
            @Override // wk.d
            public void onUserSetupChanged(boolean z2) {
                CocktailBarUiController.this.mHandler.sendUserSetupChanged(z2);
            }
        };
        this.mUserSetupListener = dVar;
        ComponentCallbacks componentCallbacks = new ComponentCallbacks() { // from class: com.samsung.app.honeyspace.edge.controller.CocktailBarUiController.8
            private void configurationChanged(Configuration configuration) {
                Configuration configuration2;
                if (y.i(CocktailBarUiController.this.mContext)) {
                    Log.i(CocktailBarUiController.TAG, "callOnConfigurationChanged: skip by dex");
                    if ((!xj.a.f25723i || y.k(configuration)) && configuration.orientation == 2) {
                        CocktailBarUiController.this.mTrayStateController.setUiState(2);
                        return;
                    }
                    return;
                }
                boolean z2 = hk.e.a().f13864a != configuration.orientation;
                boolean z3 = hk.e.a().f13866c != configuration.smallestScreenWidthDp;
                boolean z9 = hk.e.a().f13865b != configuration.densityDpi;
                boolean z10 = hk.e.a().f13871h != y.l(CocktailBarUiController.this.mContext);
                boolean z11 = hk.e.a().f13870g != (Settings.Global.getInt(CocktailBarUiController.this.mContext.getContentResolver(), "navigation_bar_gesture_while_hidden", 0) == 1);
                boolean z12 = hk.e.a().f13867d != configuration.screenHeightDp;
                boolean z13 = hk.e.a().f13868e != configuration.screenWidthDp;
                int i6 = hk.e.a().f13873j;
                if (tm.a.f23330o == null) {
                    tm.a.f23330o = new bk.a(5);
                }
                boolean z14 = i6 != tm.a.f23330o.a(configuration);
                boolean z15 = hk.e.a().f13869f != configuration.fontWeightAdjustment;
                boolean z16 = (hk.e.a().f13874k == y.k(configuration) || !hi.a.r0(CocktailBarUiController.this.mContext) || hi.a.l0(CocktailBarUiController.this.mContext)) ? false : true;
                boolean z17 = z9 || z3 || z10 || z11 || (!z2 && z13) || z14 || z15 || z16;
                if (!(z2 || z17) && z12 && CocktailBarUiController.this.isTaskbarHideWithTouchHold(Math.abs(hk.e.a().f13867d - configuration.screenHeightDp))) {
                    Log.i(CocktailBarUiController.TAG, "TaskbarHideWithTouchHold is executed");
                    CocktailBarUiController.this.setNewConfigration(configuration);
                    CocktailBarUiController.this.setLocale(configuration);
                    return;
                }
                boolean z18 = z17 || (!z2 && z12);
                boolean z19 = z2 || z18;
                if (z10) {
                    CocktailBlurManager.getInstance(CocktailBarUiController.this.mContext).onNightModeChanged();
                    SharedPreferences.Editor editorEdit = CocktailBarUiController.this.mContext.getSharedPreferences("appsedge_pref", 0).edit();
                    editorEdit.putBoolean("reload_icon_cache", true);
                    editorEdit.apply();
                }
                if (z19) {
                    StringBuilder sb2 = new StringBuilder("onConfigurationChanged : orientation = ");
                    sb2.append(z2);
                    sb2.append(" densityDpi = ");
                    sb2.append(z9);
                    sb2.append(" sw = ");
                    i4.e.v(sb2, z3, " darkMode = ", z10, " navigation = ");
                    i4.e.v(sb2, z11, " h = ", z12, " w = ");
                    i4.e.v(sb2, z13, " fontWeight = ", z15, " folded in smartview = ");
                    sb2.append(z16);
                    Log.i(CocktailBarUiController.TAG, sb2.toString());
                    if (z18 || xj.a.f25723i) {
                        f.b().c(CocktailBarUiController.this.mContext);
                        k9.c.l0(CocktailBarUiController.this.mContext, z3);
                        k9.c.j0(CocktailBarUiController.this.mContext);
                        p.a(CocktailBarUiController.this.mContext);
                        k9.c.P0(CocktailBarUiController.this.mContext);
                    }
                    if (z18) {
                        CocktailBarUiController.this.remakePanelViews();
                        configuration2 = configuration;
                    } else {
                        configuration2 = configuration;
                        if (configuration2.orientation == 1 || xj.a.f25723i) {
                            CocktailBarUiController.this.mHandler.initSipValues();
                            CocktailBarUiController.this.mHandler.sendPanelConfigChanged(configuration2, 300);
                            if (CocktailBarUiController.this.mTrayStateController.getCurrentUiState() != 1) {
                                CocktailBarUiController.this.initTriggerContainer();
                            }
                            CocktailBarUiController.this.initView();
                            CocktailBarUiController.this.mPanelContainerController.updateActivatePanelView();
                        }
                    }
                } else {
                    configuration2 = configuration;
                    i iVar = CocktailBarUiController.this.mPanelManager;
                    dl.c cVar2 = iVar.f25093d;
                    if (cVar2 != null) {
                        int i10 = cVar2.f9094i;
                        ArrayList arrayList = iVar.f25092c;
                        int size = arrayList.size();
                        for (int i11 = 0; i11 < size; i11++) {
                            cl.d dVar2 = (cl.d) arrayList.get(i11);
                            if (dVar2 != null && dVar2.getCocktail() != null) {
                                if (i10 == i11) {
                                    dVar2.y(configuration2);
                                } else {
                                    iVar.f25097h.a(dVar2, configuration2);
                                }
                            }
                        }
                    }
                    if (CocktailBarUiController.this.mPanelContainerController != null) {
                        CocktailBarUiController.this.mPanelContainerController.onConfigurationChanged();
                    }
                }
                CocktailBarUiController.this.mTrayStateController.onConfigurationChanged(configuration2);
                if (z19) {
                    CocktailBarUiController.this.setNewConfigration(configuration2);
                } else {
                    CocktailBarUiController.this.mHandler.sendPanelConfigChanged(configuration2, 0);
                }
                CocktailBarUiController.this.setLocale(configuration2);
            }

            @Override // android.content.ComponentCallbacks
            public void onConfigurationChanged(Configuration configuration) {
                if (j.j(CocktailBarUiController.this.mContext)) {
                    return;
                }
                try {
                    Trace.beginSection("Edge.CocktailBarUiController:onConfigurationChanged");
                    configurationChanged(configuration);
                } finally {
                    Trace.endSection();
                }
            }

            @Override // android.content.ComponentCallbacks
            public void onLowMemory() {
            }
        };
        this.mComponentCallbacks = componentCallbacks;
        this.mFoldStateListener = new SemWindowManager.FoldStateListener() { // from class: com.samsung.app.honeyspace.edge.controller.CocktailBarUiController.10
            public void onFoldStateChanged(boolean z2) {
                i4.e.t("onFoldStateChanged ", z2, CocktailBarUiController.TAG);
                CocktailBarUiController.this.mTrayStateController.onFoldStateChanged(z2);
            }

            public void onTableModeChanged(boolean z2) {
            }
        };
        this.mContext = context;
        i iVarE = wk.a.e(context);
        this.mPanelManager = iVarE;
        iVarE.f25091b = context;
        iVarE.f25097h = new o(iVarE.f25091b.getMainLooper());
        iVarE.f25098i = new q(iVarE.f25091b.getMainLooper(), iVarE);
        iVarE.f25093d = new dl.c(iVarE.f25091b);
        Log.i("Edge.CocktailBarPanelManager", "updateInitPolicyState");
        iVarE.r(new ArrayList(iVarE.f25096g.c(2)));
        iVarE.z();
        h hVar = iVarE.f25094e;
        if (hVar != null) {
            hVar.onDataSetChanged();
        }
        iVarE.r(new ArrayList(iVarE.f25096g.c(2)));
        e eVarB = wk.a.b(context);
        this.mDeviceStateManager = eVarB;
        eVarB.c();
        m mVar = wk.a.c(context).f25074f;
        this.mPositionManager = mVar;
        TrayStateController trayStateController = new TrayStateController(context);
        this.mTrayStateController = trayStateController;
        CocktailUpdateHandler cocktailUpdateHandler = new CocktailUpdateHandler(context.getMainLooper(), this, iVarE);
        this.mCocktailUpdateHandler = cocktailUpdateHandler;
        CocktailBarUiHandler cocktailBarUiHandler = new CocktailBarUiHandler(context.getMainLooper(), context, this, trayStateController, iVarE, eVarB);
        this.mHandler = cocktailBarUiHandler;
        this.mCocktailHostController = new CocktailHostController(context, this, cocktailBarUiHandler, iVarE, trayStateController, cocktailUpdateHandler);
        if (eVarB.f25077b == null) {
            eVarB.f25077b = new ArrayList();
        }
        eVarB.f25077b.add(cVar);
        eVarB.f25082g = dVar;
        if (xj.a.f25724j && xj.a.f25723i) {
            if (mVar.f25112e == null) {
                k kVar = new k(mVar);
                mVar.f25112e = kVar;
                mVar.f25111d.registerDisplayListener(kVar, null);
            }
            if (mVar.f25109b == null) {
                mVar.f25109b = new ArrayList();
            }
            mVar.f25109b.add(lVar);
        }
        context.registerComponentCallbacks(componentCallbacks);
        this.mScreenStateBrRegister = new ScreenStateBrRegister();
    }

    private void animateFadeIn(View view) {
        AlphaAnimation alphaAnimation = new AlphaAnimation(0.0f, 1.0f);
        alphaAnimation.setDuration(360L);
        view.setVisibility(0);
        view.startAnimation(alphaAnimation);
    }

    private void checkScreenState() {
        PowerManager powerManager = (PowerManager) this.mContext.getSystemService("power");
        setScreenState(powerManager != null && powerManager.isInteractive());
    }

    private int getTaskbarHeightDp() {
        return (int) (y.g(this.mContext) / (this.mContext.getResources().getDisplayMetrics().densityDpi / 160.0f));
    }

    private void goDefaultOnStartUp(Cocktail cocktail) {
        cl.d dVarD = this.mPanelManager.d(cocktail.getCocktailId());
        if (dVarD == null || dVarD.getPanelOrder() != 0.0f) {
            return;
        }
        this.mCocktailUpdateHandler.sendShowCocktail(cocktail.getCocktailId(), false, 0);
        this.isNeedToDefaultOnStartUp = false;
    }

    private void init() {
        e eVar = this.mDeviceStateManager;
        if (eVar.f25082g != null) {
            Context context = eVar.f25076a;
            if (Settings.Secure.getInt(context.getContentResolver(), "user_setup_complete", 0) != 0) {
                eVar.f25082g.onUserSetupChanged(true);
            } else {
                eVar.f25081f = new d1.a(eVar, null, 6);
                context.getContentResolver().registerContentObserver(Settings.Secure.getUriFor("user_setup_complete"), false, eVar.f25081f);
                eVar.f25082g.onUserSetupChanged(false);
            }
        }
        checkScreenState();
        Context context2 = this.mContext;
        if (hk.i.f13887b == null) {
            hk.i.f13887b = new hk.i(context2);
        }
        registerCocktailBarWindowStateListener();
        registerSystemUiVisibilityListener();
        wk.a.f(this.mContext).f(2);
        initView();
        this.mTrayStateController.requestTrayVisibility();
        hk.e eVarA = hk.e.a();
        Context context3 = this.mContext;
        eVarA.getClass();
        Configuration configuration = context3.getResources().getConfiguration();
        eVarA.f13864a = configuration.orientation;
        eVarA.f13865b = configuration.densityDpi;
        eVarA.f13866c = configuration.smallestScreenWidthDp;
        eVarA.f13870g = Settings.Global.getInt(context3.getContentResolver(), "navigation_bar_gesture_while_hidden", 0) == 1;
        eVarA.f13871h = y.l(context3);
        eVarA.f13869f = configuration.fontWeightAdjustment;
        eVarA.f13872i = configuration.getLocales().get(0);
        if (tm.a.f23330o == null) {
            tm.a.f23330o = new bk.a(5);
        }
        eVarA.f13873j = tm.a.f23330o.a(configuration);
    }

    private void initializeSettingBadgeCnt() {
        int iD = tk.c.d(this.mContext);
        Context context = this.mContext;
        if (iD < tm.a.O(context, context.getPackageName())) {
            tk.c.i(this.mContext, 0);
        }
    }

    private void initializeUpdateCheckTime() {
        Context context = this.mContext;
        boolean z2 = tk.c.f23265j;
        Bundle bundle = new Bundle();
        bundle.putLong("time", -1L);
        context.getContentResolver().call(CheckForUpdateProvider.f8062e, "updateTime", (String) null, bundle);
    }

    private boolean isStartOnTrimMemory() {
        TrayStateController trayStateController;
        dl.c cVar;
        return (j.f13890c || (trayStateController = this.mTrayStateController) == null || trayStateController.getCurrentUiState() == 1 || (cVar = this.mPanelManager.f25093d) == null || cVar.getCount() <= 1 || System.currentTimeMillis() - this.mPrevOnTrimTime <= 180000) ? false : true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean isTaskbarHideWithTouchHold(int i6) {
        if (!xj.a.f25729o || y.j(this.mContext)) {
            return false;
        }
        if (Settings.Global.getInt(this.mContext.getContentResolver(), "task_bar", -1) == 1) {
            return (Settings.Global.getInt(this.mContext.getContentResolver(), "taskbar_show_hide_on_hold_enabled", -1) == 1) && getTaskbarHeightDp() >= i6;
        }
        return false;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void lambda$onTrimMemory$1(Context context, int i6) {
        oc.a.r().getClass();
        oc.a.E(context, TAG, "onTrimMemory: level=" + i6, new vk.d());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ WindowInsets lambda$setWindow$0(View view, WindowInsets windowInsets) {
        return new WindowInsets.Builder(windowInsets).setStableInsets(Insets.of(windowInsets.getStableInsetLeft(), 0, windowInsets.getStableInsetRight(), windowInsets.getStableInsetBottom())).build();
    }

    private void postUpdatePanel(Cocktail cocktail) {
        if (this.mIsRestoreLastPanel && this.mPanelManager.m(cocktail.getCocktailId())) {
            this.mCocktailUpdateHandler.sendShowCocktail(cocktail.getCocktailId(), false, 0);
            this.isNeedToDefaultOnStartUp = false;
            this.mIsRestoreLastPanel = false;
        } else if (this.isNeedToDefaultOnStartUp) {
            goDefaultOnStartUp(cocktail);
        }
    }

    private void registerAccessibilityStateObserver() {
        if (this.mEnabledA11yServicesContentObserver == null) {
            this.mEnabledA11yServicesContentObserver = new ContentObserver(this.mHandler) { // from class: com.samsung.app.honeyspace.edge.controller.CocktailBarUiController.6
                @Override // android.database.ContentObserver
                public void onChange(boolean z2) {
                    i4.e.t("onChange() ", z2, CocktailBarUiController.TAG);
                    hk.a aVarA = hk.a.a(CocktailBarUiController.this.mContext);
                    aVarA.f13844b = hi.a.Q0(aVarA.f13843a);
                    hk.a aVarA2 = hk.a.a(CocktailBarUiController.this.mContext);
                    String string = Settings.Secure.getString(aVarA2.f13846d.getContentResolver(), "enabled_accessibility_services");
                    aVarA2.f13845c = string != null && string.contains("com.samsung.accessibility.universalswitch.UniversalSwitchService");
                    CocktailBarUiController.this.mTrayStateController.setTriggerClickListener();
                }
            };
            this.mContext.getContentResolver().registerContentObserver(Settings.Secure.getUriFor("enabled_accessibility_services"), false, this.mEnabledA11yServicesContentObserver);
        }
    }

    private void registerActiveAreaSetting() {
        hk.d.a().d(this.mContext.getContentResolver(), 2, "active_edge_area", Integer.class, 1, new hk.c(this.mHandler) { // from class: com.samsung.app.honeyspace.edge.controller.CocktailBarUiController.9
            @Override // hk.c
            public void onChange() {
                Log.i(CocktailBarUiController.TAG, "edgeAreaObserver : onChange");
                int iF = k9.c.F(CocktailBarUiController.this.mContext);
                CocktailBarUiController.this.mTrayStateController.setEdgeArea(iF);
                CocktailBarUiController.this.initView();
                CocktailBarUiController.this.mTrayStateController.requestUpdateVisible();
                CocktailBarManager.getInstance(CocktailBarUiController.this.mContext.getApplicationContext()).updateCocktailBarPosition(iF == 0 ? 1 : 2);
                wk.a.f(CocktailBarUiController.this.mContext).e();
            }
        });
    }

    private void registerCocktailBarWindowStateListener() {
        if (this.mCocktailBarWindowVisibilityStateListener == null) {
            this.mCocktailBarWindowVisibilityStateListener = new CocktailBarManager.CocktailBarStateListener() { // from class: com.samsung.app.honeyspace.edge.controller.CocktailBarUiController.4
                public void onCocktailBarStateChanged(CocktailBarStateInfo cocktailBarStateInfo) {
                    super.onCocktailBarStateChanged(cocktailBarStateInfo);
                    Log.i(CocktailBarUiController.TAG, "onCocktailBarStateChanged: flag=0x" + Integer.toHexString(cocktailBarStateInfo.changeFlag) + " vis=" + cocktailBarStateInfo.visibility + " bgType= showTimeout=" + cocktailBarStateInfo.showTimeout + " activate=" + cocktailBarStateInfo.activate);
                    if ((cocktailBarStateInfo.changeFlag & 64) != 0) {
                        CocktailBarUiController.this.setActivate(cocktailBarStateInfo.activate);
                    }
                    if ((cocktailBarStateInfo.changeFlag & 128) != 0) {
                        CocktailBarUiController.this.mTrayStateController.setWindowType(cocktailBarStateInfo.windowType);
                    }
                }
            };
            hi.a.D(this.mContext).registerListener(this.mCocktailBarWindowVisibilityStateListener);
        }
    }

    private void registerFoldStateListener() {
        SemWindowManager.getInstance().registerFoldStateListener(this.mFoldStateListener, (Handler) null);
    }

    private void registerKeyboardShowReceiver() {
        if (this.mKeyboardShowReceiver == null) {
            this.mKeyboardShowReceiver = new KeyboardShowReceiver(this, 0);
            this.mContext.registerReceiver(this.mKeyboardShowReceiver, new IntentFilter(RESPONSE_AXT9INFO), 2);
        }
    }

    private void registerOneHandReceiver() {
        if (this.mOneHandReceiver == null) {
            this.mOneHandReceiver = new OneHandReceiver(this, 0);
            this.mContext.registerReceiver(this.mOneHandReceiver, new IntentFilter("com.samsung.android.app.cocktailbarservice.OPEN_EDGE_PANEL"), "com.samsung.android.app.cocktailbarservice.permission.EDGE_HANDLER_STATE", null, 2);
        }
    }

    private void registerPreferredReceiver() {
        if (this.mPreferredBrReceiver == null) {
            this.mPreferredBrReceiver = new PreferredBrReceiver();
            this.mContext.registerReceiver(this.mPreferredBrReceiver, new IntentFilter("android.intent.action.ACTION_PREFERRED_ACTIVITY_CHANGED"), 2);
        }
    }

    private void registerRemoveAnimationObserver() {
        if (this.mRemoveAnimationObserver != null) {
            return;
        }
        this.mRemoveAnimationObserver = new ContentObserver(this.mHandler) { // from class: com.samsung.app.honeyspace.edge.controller.CocktailBarUiController.7
            @Override // android.database.ContentObserver
            public void onChange(boolean z2) {
                Log.i(CocktailBarUiController.TAG, "remove_animations value changed. remake panels");
                CocktailBarUiController.this.remakePanelViews();
            }
        };
        this.mContext.getContentResolver().registerContentObserver(Settings.System.getUriFor("remove_animations"), false, this.mRemoveAnimationObserver);
    }

    private void registerSystemUiVisibilityListener() {
        if (this.mSystemUiVisibilityListener == null) {
            this.mSystemUiVisibilityListener = new CocktailBarManager.SystemUiVisibilityListener() { // from class: com.samsung.app.honeyspace.edge.controller.CocktailBarUiController.5
                public void onSystemUiVisibilityChanged(int i6) {
                    CocktailBarUiController.this.mTrayStateController.systemUiVisibilityChanged(i6);
                }
            };
            hi.a.D(this.mContext).registerSystemUiVisibilityListener(this.mSystemUiVisibilityListener);
        }
    }

    private void registerTaskbarReceiver() {
        if (this.mTaskbarReceiver == null) {
            this.mTaskbarReceiver = new TaskbarReceiver(this, 0);
            this.mContext.registerReceiver(this.mTaskbarReceiver, new IntentFilter("com.samsung.android.launcher.TASKBAR_PERFORMED"), 2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void remakePanelViews() {
        cl.d dVarB;
        dl.c cVar = this.mPanelManager.f25093d;
        if (cVar != null && (dVarB = cVar.b()) != null) {
            dVarB.o(2);
        }
        this.mTrayStateController.setUiState(0);
        this.mTriggerContainer = null;
        initView();
        this.mHandler.sendRemakePanel();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setActivate(boolean z2) {
        i4.e.t("setActivate:", z2, TAG);
        if (this.mEnable == z2) {
            return;
        }
        if (z2) {
            getWindow().getDecorView().setVisibility(0);
        }
        this.mEnable = z2;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setLocale(Configuration configuration) {
        Locale locale = configuration.getLocales().get(0);
        if (locale.equals(hk.e.a().f13872i)) {
            return;
        }
        hk.e.a().f13872i = locale;
        f fVarB = f.b();
        Context context = fVarB.f13877b;
        if (context == null) {
            return;
        }
        Configuration configuration2 = context.getResources().getConfiguration();
        configuration2.setLocale(locale);
        fVarB.f13877b = fVarB.f13877b.createConfigurationContext(configuration2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setNewConfigration(Configuration configuration) {
        hk.e.a().f13864a = configuration.orientation;
        hk.e.a().f13865b = configuration.densityDpi;
        hk.e.a().f13866c = configuration.smallestScreenWidthDp;
        hk.e.a().f13867d = configuration.screenHeightDp;
        hk.e.a().f13868e = configuration.screenWidthDp;
        hk.e.a().f13871h = y.l(this.mContext);
        hk.e.a().f13870g = Settings.Global.getInt(this.mContext.getContentResolver(), "navigation_bar_gesture_while_hidden", 0) == 1;
        hk.e eVarA = hk.e.a();
        if (tm.a.f23330o == null) {
            tm.a.f23330o = new bk.a(5);
        }
        eVarA.f13873j = tm.a.f23330o.a(configuration);
        hk.e.a().f13869f = configuration.fontWeightAdjustment;
        hk.e.a().f13874k = y.k(configuration);
    }

    private void startListeningIfHelpFinished() {
        this.mCocktailHostController.createCocktailHost();
        CocktailHostController cocktailHostController = this.mCocktailHostController;
        boolean z2 = true;
        if (j.h(this.mContext) && this.mTrayStateController.getCurrentUiState() != 1) {
            z2 = false;
        }
        cocktailHostController.startListening(z2);
    }

    private void unRegisterKeyboardShowReceiver() {
        KeyboardShowReceiver keyboardShowReceiver = this.mKeyboardShowReceiver;
        if (keyboardShowReceiver != null) {
            this.mContext.unregisterReceiver(keyboardShowReceiver);
            this.mKeyboardShowReceiver = null;
        }
    }

    private void unRegisterOneHandReceiver() {
        OneHandReceiver oneHandReceiver = this.mOneHandReceiver;
        if (oneHandReceiver != null) {
            this.mContext.unregisterReceiver(oneHandReceiver);
            this.mOneHandReceiver = null;
        }
    }

    private void unRegisterPreferredReceiver() {
        PreferredBrReceiver preferredBrReceiver = this.mPreferredBrReceiver;
        if (preferredBrReceiver != null) {
            this.mContext.unregisterReceiver(preferredBrReceiver);
            this.mPreferredBrReceiver = null;
        }
    }

    private void unRegisterTaskbarReceiver() {
        TaskbarReceiver taskbarReceiver = this.mTaskbarReceiver;
        if (taskbarReceiver != null) {
            this.mContext.unregisterReceiver(taskbarReceiver);
            this.mTaskbarReceiver = null;
        }
    }

    private void unregisterAccessibilityStateObserver() {
        if (this.mEnabledA11yServicesContentObserver != null) {
            this.mContext.getContentResolver().unregisterContentObserver(this.mEnabledA11yServicesContentObserver);
            this.mEnabledA11yServicesContentObserver = null;
        }
    }

    private void unregisterCocktailBarWindowStateListener() {
        if (this.mCocktailBarWindowVisibilityStateListener != null) {
            hi.a.D(this.mContext).unregisterListener(this.mCocktailBarWindowVisibilityStateListener);
            this.mCocktailBarWindowVisibilityStateListener = null;
        }
    }

    private void unregisterFoldStateListener() {
        SemWindowManager.getInstance().unregisterFoldStateListener(this.mFoldStateListener);
    }

    private void unregisterRemoveAnimationObserver() {
        if (this.mRemoveAnimationObserver != null) {
            this.mContext.getContentResolver().unregisterContentObserver(this.mRemoveAnimationObserver);
            this.mRemoveAnimationObserver = null;
        }
    }

    private void unregisterSystemUiVisibilityListener() {
        if (this.mSystemUiVisibilityListener != null) {
            hi.a.D(this.mContext).unregisterSystemUiVisibilityListener(this.mSystemUiVisibilityListener);
            this.mSystemUiVisibilityListener = null;
        }
    }

    public void callOnConfigurationChanged(Configuration configuration) {
    }

    public void callOnCreate() {
        this.mTrayStateController.onCreate();
        initView();
        this.mScreenStateBrRegister.registerScreenStateBr(this.mContext);
        registerActiveAreaSetting();
        registerOneHandReceiver();
        registerKeyboardShowReceiver();
        registerTaskbarReceiver();
        registerPreferredReceiver();
        registerAccessibilityStateObserver();
        registerRemoveAnimationObserver();
        if (xj.a.f25729o || xj.a.f25730p) {
            registerFoldStateListener();
        }
        initializeUpdateCheckTime();
        initializeSettingBadgeCnt();
    }

    public void callOnDestroy() {
        this.mContext.unregisterComponentCallbacks(this.mComponentCallbacks);
        PanelContainerController panelContainerController = this.mPanelContainerController;
        if (panelContainerController != null) {
            panelContainerController.onDestroy();
        }
        e eVar = this.mDeviceStateManager;
        c cVar = this.mCoverStateChanged;
        ArrayList arrayList = eVar.f25077b;
        if (arrayList != null) {
            arrayList.remove(cVar);
        }
        this.mDeviceStateManager.f25082g = null;
        if (xj.a.f25724j && xj.a.f25723i) {
            m mVar = this.mPositionManager;
            l lVar = this.mDisplayStateChanged;
            ArrayList arrayList2 = mVar.f25109b;
            if (arrayList2 != null) {
                arrayList2.remove(lVar);
            }
            m mVar2 = this.mPositionManager;
            if (mVar2.f25112e != null) {
                Log.i("Edge.CocktailBarPositionManager", "unregisterDisplayListener");
                mVar2.f25111d.unregisterDisplayListener(mVar2.f25112e);
                mVar2.f25112e = null;
            }
        }
        this.mCocktailHostController.stopListening();
        this.mCocktailUpdateHandler.removeCallbacksAndMessages(null);
        this.mHandler.removeCallbacksAndMessages(null);
        PanelContainerController panelContainerController2 = this.mPanelContainerController;
        if (panelContainerController2 != null) {
            panelContainerController2.removeAllPanelView();
        }
        this.mTrayStateController.removeAllPanelDescriptionView();
        wk.a.e(this.mContext).s();
        wk.j jVarF = wk.a.f(this.mContext);
        jVarF.f25102b = null;
        jVarF.f25103c = 0;
        jVarF.f25106f.clear();
        jVarF.f25104d.clear();
        this.mTrayStateController.onDestroy();
        this.mScreenStateBrRegister.unregisterScreenStateBr(this.mContext);
        unRegisterOneHandReceiver();
        unregisterCocktailBarWindowStateListener();
        unregisterSystemUiVisibilityListener();
        unRegisterKeyboardShowReceiver();
        unRegisterTaskbarReceiver();
        unRegisterPreferredReceiver();
        unregisterAccessibilityStateObserver();
        unregisterRemoveAnimationObserver();
        if (xj.a.f25729o || xj.a.f25730p) {
            unregisterFoldStateListener();
        }
        this.mIsMainWindowCreated = false;
        hk.a aVarA = hk.a.a(this.mContext);
        aVarA.getClass();
        synchronized (hk.a.class) {
            hk.a.f13842e = null;
        }
        aVarA.f13843a = null;
        f fVarB = f.b();
        fVarB.getClass();
        synchronized (f.class) {
            f.f13875d = null;
        }
        fVarB.f13876a = null;
        fVarB.f13877b = null;
        hk.b.a(this.mContext).getClass();
        synchronized (hk.b.class) {
            hk.b.f13853d = null;
        }
    }

    public int callOnStartCommand() {
        if (isMainWindowCreated()) {
            Log.i(TAG, "onStartCommand : window create flag already checked, confirm after 10 sec");
        } else {
            Log.i(TAG, "onStartCommand : Creating window...");
            init();
        }
        startListeningIfHelpFinished();
        this.mTrayStateController.updateEdgeSetting();
        return 1;
    }

    @Override // zj.a
    public void collapseTray(int i6) {
        j.f13889b = true;
        this.mHandler.sendCollapseTray(i6);
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0051  */
    public boolean dispatchGenericMotionEvent(MotionEvent motionEvent) {
        if (motionEvent.getToolType(0) != 1) {
            return false;
        }
        if (this.mLatestAction == 12 && motionEvent.getActionMasked() == 9) {
            this.mLatestAction = motionEvent.getActionMasked();
            return false;
        }
        this.mLatestAction = motionEvent.getActionMasked();
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 7) {
            motionEvent.setAction(2);
        } else if (actionMasked != 9) {
            if (actionMasked != 10) {
                return false;
            }
            motionEvent.setAction(1);
        }
        if (this.mPanelContainerController.detectGesture(motionEvent)) {
            int action = motionEvent.getAction() & ScoverState.TYPE_NFC_SMART_COVER;
            if (action == 1) {
                motionEvent.setAction(3);
                Log.i(TAG, "Gesture Detect & Set ACTION_CANCEL");
            } else {
                if (action == 2) {
                    return true;
                }
                if (action == 6) {
                    motionEvent.setAction(3);
                    Log.i(TAG, "Gesture Detect & Set ACTION_CANCEL");
                }
            }
        }
        int actionMasked2 = motionEvent.getActionMasked();
        if (actionMasked2 == 0) {
            motionEvent.setAction(9);
        } else if (actionMasked2 == 1) {
            motionEvent.setAction(10);
        } else {
            if (actionMasked2 != 2) {
                return false;
            }
            motionEvent.setAction(7);
        }
        return false;
    }

    public boolean dispatchKeyEvent(KeyEvent keyEvent) {
        int keyCode = keyEvent.getKeyCode();
        if ((keyCode == 3 || keyCode == 4 || keyCode == 187) && keyEvent.getAction() == 1 && !keyEvent.isCanceled()) {
            this.mTrayStateController.collapseTray();
        }
        return keyEvent.getKeyCode() == 4;
    }

    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        return this.mTrayStateController.dispatchTouch(motionEvent);
    }

    public boolean dispatchTouchToChildContainer(MotionEvent motionEvent) {
        b bVar = this.mTriggerContainer;
        return bVar != null && bVar.dispatchTouchEvent(motionEvent);
    }

    public void dump(PrintWriter printWriter) {
        TrayStateController trayStateController = this.mTrayStateController;
        if (trayStateController != null) {
            trayStateController.dump(printWriter);
        }
    }

    @Override // zj.a
    public void expandTray() {
        if ((!xj.a.f25723i || y.j(this.mContext)) && this.mContext.getResources().getConfiguration().orientation == 2) {
            Log.i(TAG, "requestOpenTray: invalid on landscape");
            this.mTrayStateController.setUiState(2);
        } else if (!hi.a.f0(this.mContext)) {
            this.mTrayStateController.expandTray();
        } else {
            Log.i(TAG, "requestOpenTray: invalid on winner or smart view");
            this.mTrayStateController.setUiState(2);
        }
    }

    @Override // zj.a
    public int getEdgeArea() {
        return this.mTrayStateController.getEdgeArea();
    }

    public Handler getHandler() {
        return this.mHandler;
    }

    @Override // zj.a
    public int getUiState() {
        return this.mTrayStateController.getCurrentUiState();
    }

    public Window getWindow() {
        return this.mWindow;
    }

    public void handleUpdateCocktail(Cocktail cocktail) {
        i iVar;
        CocktailInfo cocktailInfo = cocktail.getCocktailInfo();
        RemoteViews contentView = cocktailInfo.getContentView();
        Bundle contentInfo = cocktailInfo.getContentInfo();
        ComponentName classInfo = cocktailInfo.getClassInfo();
        if ((contentView != null || contentInfo != null || classInfo != null) && (iVar = this.mPanelManager) != null) {
            iVar.B(cocktail);
            this.mTrayStateController.requestUpdateDescriptionLayout(cocktail);
            postUpdatePanel(cocktail);
            return;
        }
        Log.e(TAG, "CocktailUpdateHandler - invalid cocktailInfo: " + contentView + " " + contentInfo + " " + classInfo);
    }

    @Override // zj.a
    public void hidePanelView(String str) {
        oc.a.z(this.mTriggerContainer, 0.0f, (int) (this.mPanelContainerController.getPanelContainer().getWidth() * f.b().f13878c * (this.mTrayStateController.getEdgeArea() != 1 ? -1 : 1)));
        this.mTrayStateController.setVisibilitySettingView(8);
    }

    public void initTriggerContainer() {
        this.mTriggerContainer = null;
    }

    public void initView() {
        b bVar = this.mTriggerContainer;
        if (bVar == null) {
            b bVar2 = new b(this.mContext, this.mTrayStateController.getEdgeArea());
            this.mTriggerContainer = bVar2;
            this.mTriggerLayout = (TriggerView) bVar2.findViewById(R.id.trigger_layout);
            PanelContainerController panelContainerController = this.mPanelContainerController;
            if (panelContainerController != null) {
                panelContainerController.onDestroy();
            }
            PanelContainerController panelContainerController2 = new PanelContainerController(this.mContext);
            this.mPanelContainerController = panelContainerController2;
            panelContainerController2.initContainers(this.mTriggerContainer.getPanelContainerView());
        } else {
            bVar.setContainerGravityState(this.mTrayStateController.getEdgeArea());
        }
        if (this.mTriggerContainer.getParent() != null) {
            ((ViewGroup) this.mTriggerContainer.getParent()).removeView(this.mTriggerContainer);
        }
        this.mTrayStateController.setContainer(this.mTriggerContainer, this.mPanelContainerController, this.mTriggerLayout, (FrameLayout) this.mTriggerContainer.findViewById(R.id.panel_description_container));
        this.mPanelContainerController.initAdapter();
        getWindow().setContentView(this.mTriggerContainer);
        ViewGroup viewGroup = (ViewGroup) getWindow().getDecorView();
        int childCount = viewGroup.getChildCount();
        for (int i6 = 0; i6 < childCount; i6++) {
            viewGroup.getChildAt(i6).setFitsSystemWindows(false);
        }
        y0.k(viewGroup, this.mContext.getString(R.string.edge_window_title));
        getWindow().setBackgroundDrawableResource(android.R.color.transparent);
    }

    public boolean isExpandableTray() {
        return this.mTrayStateController.isTrayVisibleState();
    }

    public boolean isKeyguardShowingState() {
        return this.mTrayStateController.isKeyguardShowingState();
    }

    public boolean isMainUiInit() {
        return (this.mTrayStateController == null || this.mCocktailHostController.getCocktailHost() == null) ? false : true;
    }

    public boolean isMainWindowCreated() {
        return this.mIsMainWindowCreated;
    }

    public void onRotationChanged(Configuration configuration) {
        initView();
        this.mTrayStateController.onConfigurationChanged(configuration);
    }

    public void onTrimMemory(Context context, int i6) {
        int iC;
        if (!isStartOnTrimMemory()) {
            Log.i(TAG, "onTrimMemory is ignored");
            return;
        }
        hk.q.f13906a.execute(new n(i6, 7, context));
        this.mPrevOnTrimTime = System.currentTimeMillis();
        i iVar = this.mPanelManager;
        iVar.getClass();
        j.f13892e = true;
        if (iVar.f25093d == null || (iC = iVar.c()) == 0) {
            return;
        }
        iVar.t(iC);
    }

    public void prepareRemovePanel(int i6) {
        cl.d dVarD = this.mPanelManager.d(i6);
        if (dVarD == null) {
            return;
        }
        Cocktail cocktail = dVarD.getCocktail();
        TrayStateController trayStateController = this.mTrayStateController;
        if (trayStateController != null) {
            trayStateController.removeCachedDescriptionView(cocktail.getCocktailId());
        }
    }

    public void requestShowPanel(int i6) {
        this.mCocktailUpdateHandler.sendShowCocktail(i6, true, 0);
    }

    @Override // zj.a
    public void requestStartListeningIfNeeds() {
        if (j.h(this.mContext)) {
            this.mCocktailHostController.createCocktailHost();
            this.mCocktailHostController.startListening(true);
        }
    }

    public void requestStopListeningIfNeeds() {
        if (j.h(this.mContext)) {
            PanelContainerController panelContainerController = this.mPanelContainerController;
            if (panelContainerController != null) {
                panelContainerController.removeAllPanelView();
            }
            this.mTrayStateController.removeAllPanelDescriptionView();
            this.mCocktailUpdateHandler.removeCallbacksAndMessages(null);
            wk.a.e(this.mContext).s();
            wk.j jVarF = wk.a.f(this.mContext);
            jVarF.f25102b = null;
            jVarF.f25103c = 0;
            jVarF.f25106f.clear();
            jVarF.f25104d.clear();
            this.mCocktailHostController.stopListening();
        }
    }

    @Override // zj.a
    public void setAlphaSettingView(float f10) {
        this.mTrayStateController.setAlphaSettingView(f10);
    }

    @Override // zj.a
    public void setCollapseWindow(int i6) {
        j.f13889b = true;
        if (i6 == 0) {
            this.mTrayStateController.setCollapseWindow();
        } else {
            this.mHandler.sendSetCollapseWindow(i6);
        }
    }

    @Override // zj.a
    public void setFullScreenNavigationBar(boolean z2) {
        hi.a.h1(this.mContext, this.mWindow, z2);
    }

    public void setMainWindowCreated(boolean z2) {
        this.mIsMainWindowCreated = z2;
    }

    @Override // zj.a
    public void setMarginSettingView(int i6) {
        this.mTrayStateController.setMarginSettingView(i6);
    }

    @Override // zj.a
    public void setPanelViewVisible(String str) {
        this.mTriggerContainer.setTranslationX(0.0f);
    }

    public void setScreenState(boolean z2) {
        wk.j jVarF = wk.a.f(this.mContext);
        jVarF.h(jVarF.f25102b);
        this.mTrayStateController.screenTurnedOn(z2);
    }

    @Override // zj.a
    public void setVisibilitySettingView(int i6) {
        this.mTrayStateController.setVisibilitySettingView(i6);
    }

    public void setWindow(Window window) {
        if (window == null) {
            throw new IllegalStateException("The window is null");
        }
        this.mWindow = window;
        setFullScreenNavigationBar(this.mPanelManager.k());
        this.mWindow.getDecorView().setOnApplyWindowInsetsListener(new ci.a(1));
        this.mTrayStateController.setWindow(this.mWindow);
    }

    @Override // zj.a
    public void showPanelView(String str) {
        oc.a.z(this.mTriggerContainer, (int) (this.mPanelContainerController.getPanelContainer().getWidth() * f.b().f13878c * (this.mTrayStateController.getEdgeArea() != 1 ? -1 : 1)), 0.0f);
    }

    @Override // zj.a
    public void startResizePanelViewDown(String str) {
        cl.d dVarE = this.mPanelManager.e(str);
        if (dVarE == null) {
            return;
        }
        dVarE.findViewById(R.id.panel_rootview).setBackground(null);
        dVarE.findViewById(R.id.blur_screenshot_parent).setVisibility(4);
        Log.i(TAG, "startResizePanelViewDown (" + str + ")");
    }

    @Override // zj.a
    public void stopResizePanelViewDown(String str) {
        cl.d dVarE = this.mPanelManager.e(str);
        if (dVarE == null) {
            return;
        }
        dVarE.h();
        CocktailBlurManager.getInstance(this.mContext).onConfigurationChanged();
        animateFadeIn(dVarE.findViewById(R.id.blur_screenshot_parent));
        Log.i(TAG, "stopResizePanelViewDown (" + str + ")");
    }

    @Override // zj.a
    public void setScreenState(String str) {
        this.mHandler.sendScreenStateChanged(str);
    }
}
