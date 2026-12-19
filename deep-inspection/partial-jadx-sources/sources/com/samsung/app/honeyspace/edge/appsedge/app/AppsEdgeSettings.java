package com.samsung.app.honeyspace.edge.appsedge.app;

import android.app.ActionBar;
import android.app.ActivityOptions;
import android.content.Context;
import android.content.Intent;
import android.content.res.Configuration;
import android.content.res.Resources;
import android.os.Bundle;
import android.os.Handler;
import android.view.LayoutInflater;
import android.view.Menu;
import android.view.MenuItem;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.CompoundButton;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.Switch;
import androidx.activity.o;
import androidx.activity.p;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.fragment.app.o0;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.lifecycle.ViewModelLazy;
import bi.e;
import bi.f;
import bi.g;
import bi.h;
import bi.i;
import bi.j;
import bi.t;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALoggingUtils;
import com.honeyspace.common.reflection.ActivityOptionsReflection;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.sdk.HoneyFactory;
import com.honeyspace.sdk.HoneyInfo;
import com.honeyspace.sdk.HoneySharedDataKt;
import com.honeyspace.sdk.HoneySystemSource;
import com.honeyspace.sdk.HoneyType;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.ui.common.ModelFeature;
import com.samsung.app.honeyspace.edge.appsedge.app.viewmodel.AppsEdgeSettingViewModel;
import com.samsung.app.honeyspace.edge.appsedge.common.ui.TabStrip;
import com.sec.android.app.launcher.R;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.AndroidEntryPoint;
import gi.a;
import gl.q;
import java.util.LinkedHashMap;
import javax.inject.Inject;
import ki.c;
import ki.d;
import kotlin.jvm.internal.a0;
import kotlinx.coroutines.flow.Flow;
import kotlinx.coroutines.flow.FlowKt;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.MutableStateFlow;
import oj.b;
import pf.e0;
import pi.k;

/* JADX INFO: loaded from: classes2.dex */
@AndroidEntryPoint
public final class AppsEdgeSettings extends t implements LogTag {

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final /* synthetic */ int f7693v = 0;

    @Inject
    public a appLauncher;

    @Inject
    public HoneyGeneratedComponentManager<HoneySpaceComponent> generatedComponentManager;

    @Inject
    public GlobalSettingsDataSource globalSettingsDataSource;

    @Inject
    public HoneySystemSource honeySystemSource;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final ViewModelLazy f7695k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public e f7696l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public Honey f7697m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Honey f7698n;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public b f7700p;

    @Inject
    public wi.a preferencesHelper;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public ei.a f7702r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f7703s;

    @Inject
    public k settingUtils;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f7704t;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final String f7694j = "AppsEdge.AppsEdgeSettings";

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f7699o = true;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final gi.b f7701q = new gi.b();

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public int f7705u = -1;

    public AppsEdgeSettings() {
        int i6 = 1;
        this.f7695k = new ViewModelLazy(a0.a(AppsEdgeSettingViewModel.class), new j(this, i6), new j(this, 0), new e0(i6, null, this));
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f7694j;
    }

    /* JADX WARN: Code duplicated, block: B:10:0x0020  */
    @Override // androidx.activity.i, android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        gi.k.m(configuration, "newConfig");
        super.onConfigurationChanged(configuration);
        b bVar = this.f7700p;
        if (bVar != null) {
            bVar.dismiss();
        }
        if (d.f16553b) {
            boolean z2 = c.f16551a;
            if (ki.b.a()) {
                setRequestedOrientation(1);
            } else {
                setRequestedOrientation(2);
            }
        } else {
            setRequestedOrientation(1);
        }
        Honey honey = this.f7698n;
        if (honey != null) {
            honey.updateData(new HoneyData(0, uh.a.O("config_changed"), null, null, 13, null));
        }
        Honey honey2 = this.f7697m;
        if (honey2 != null) {
            honey2.updateData(new HoneyData(0, uh.a.O("config_changed"), null, null, 13, null));
        }
    }

    @Override // androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        Flow flowOnEach;
        Flow flowOnEach2;
        LogTagBuildersKt.info(this, "onCreate()");
        super.onCreate(bundle);
        int i6 = 0;
        if (isInMultiWindowMode()) {
            GlobalSettingsDataSource globalSettingsDataSource = this.globalSettingsDataSource;
            if (globalSettingsDataSource == null) {
                gi.k.Z("globalSettingsDataSource");
                throw null;
            }
            Integer num = (Integer) globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getSYSTEM_SETTINGS_NEW_DEX()).getValue();
            if (num != null && num.intValue() == 0) {
                finish();
                a aVar = this.appLauncher;
                if (aVar == null) {
                    gi.k.Z("appLauncher");
                    throw null;
                }
                Context applicationContext = getApplicationContext();
                gi.k.l(applicationContext, "this.applicationContext");
                Intent intentC = aVar.c();
                ActivityOptions activityOptionsMakeBasic = ActivityOptions.makeBasic();
                activityOptionsMakeBasic.setLaunchDisplayId(0);
                new ActivityOptionsReflection().setForceLaunchWindowingMode(activityOptionsMakeBasic, 1);
                new ActivityOptionsReflection().setSplashscreenStyle(activityOptionsMakeBasic, 1);
                applicationContext.startActivity(intentC, activityOptionsMakeBasic.toBundle());
            }
        }
        if (getIntent() != null) {
            this.f7699o = getIntent().getBooleanExtra("FromPanel", false);
        }
        if (this.preferencesHelper == null) {
            gi.k.Z("preferencesHelper");
            throw null;
        }
        Context baseContext = getBaseContext();
        gi.k.l(baseContext, "baseContext");
        if (baseContext.getSharedPreferences("appsedge_pref", 0).getBoolean("reload_icon_cache", false)) {
            HoneySystemSource honeySystemSource = this.honeySystemSource;
            if (honeySystemSource == null) {
                gi.k.Z("honeySystemSource");
                throw null;
            }
            honeySystemSource.getIconSource().reload(this.f7694j + " changing UI_NIGHT_MODE");
            if (this.preferencesHelper == null) {
                gi.k.Z("preferencesHelper");
                throw null;
            }
            Context baseContext2 = getBaseContext();
            gi.k.l(baseContext2, "baseContext");
            wi.a.a(baseContext2, "reload_icon_cache", Boolean.FALSE);
        }
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager = this.generatedComponentManager;
        if (honeyGeneratedComponentManager == null) {
            gi.k.Z("generatedComponentManager");
            throw null;
        }
        Object obj = EntryPoints.get(honeyGeneratedComponentManager.generatedComponent(0), e.class);
        gi.k.l(obj, "get(\n            generat…int::class.java\n        )");
        e eVar = (e) obj;
        this.f7696l = eVar;
        HoneyFactory honeyFactory = ((q) eVar).getHoneyFactory();
        this.f7697m = honeyFactory.create(new HoneyInfo(null, getPackageName(), HoneyType.APPSEDGE.getType()), new HoneyData(-1, uh.a.O(1), null, null, 8, null), this);
        this.f7698n = honeyFactory.create(new HoneyInfo(null, getPackageName(), HoneyType.VERTICAL_APPLIST.getType()), new HoneyData(-1, null, null, null, 8, null), this);
        LayoutInflater layoutInflater = getLayoutInflater();
        int i10 = ei.a.f9840l;
        ei.a aVar2 = (ei.a) ViewDataBinding.inflateInternal(layoutInflater, R.layout.settings_apps_edge_floating, null, false, DataBindingUtil.getDefaultComponent());
        gi.k.l(aVar2, "inflate(layoutInflater)");
        this.f7702r = aVar2;
        aVar2.c((AppsEdgeSettingViewModel) this.f7695k.getValue());
        ei.a aVar3 = this.f7702r;
        if (aVar3 == null) {
            gi.k.Z("binding");
            throw null;
        }
        setActionBar(aVar3.f9844j);
        ActionBar actionBar = getActionBar();
        if (actionBar != null) {
            actionBar.setTitle(getResources().getString(R.string.settings_apps_edge));
            actionBar.setDisplayHomeAsUpEnabled(!this.f7699o);
            actionBar.setHomeActionContentDescription(getResources().getString(R.string.navigate_up));
        }
        LinearLayout linearLayout = aVar2.f9843i;
        gi.k.l(linearLayout, "panelContainer");
        ViewGroup.LayoutParams layoutParams = linearLayout.getLayoutParams();
        gi.k.k(layoutParams, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
        LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) layoutParams;
        Resources resources = getResources();
        gi.k.l(resources, "resources");
        boolean z2 = c.f16551a;
        layoutParams2.setMarginEnd(ki.b.c() ? resources.getDimensionPixelSize(R.dimen.settings_floating_panel_margin_tab) : resources.getDimensionPixelSize(R.dimen.settings_floating_panel_margin_phone));
        linearLayout.addOnLayoutChangeListener(new f(i6, this));
        Honey honey = this.f7697m;
        linearLayout.addView(honey != null ? honey.getView() : null);
        Honey honey2 = this.f7698n;
        aVar2.f9842h.addView(honey2 != null ? honey2.getView() : null);
        aVar2.setLifecycleOwner(this);
        p onBackPressedDispatcher = getOnBackPressedDispatcher();
        o0 o0Var = new o0(this);
        onBackPressedDispatcher.f663b.add(o0Var);
        o0Var.f654b.add(new o(onBackPressedDispatcher, o0Var));
        onBackPressedDispatcher.c();
        o0Var.f655c = onBackPressedDispatcher.f664c;
        ei.a aVar4 = this.f7702r;
        if (aVar4 == null) {
            gi.k.Z("binding");
            throw null;
        }
        setContentView(aVar4.getRoot());
        e eVar2 = this.f7696l;
        if (eVar2 == null) {
            gi.k.Z("honeySpaceEntryPoints");
            throw null;
        }
        MutableStateFlow state = HoneySharedDataKt.getState(((q) eVar2).getHoneySharedData(), "FavoriteCount");
        if (state != null && (flowOnEach2 = FlowKt.onEach(state, new h(this, null))) != null) {
            FlowKt.launchIn(flowOnEach2, LifecycleOwnerKt.getLifecycleScope(this));
        }
        SALoggingUtils.INSTANCE.sendEvent((ModelFeature.Companion.isFoldModel() && ki.b.a()) ? "EG_202_S1" : "EG_202", (12 & 2) != 0 ? "" : null, (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : null);
        if (!d.f16553b || ki.b.a()) {
            setRequestedOrientation(1);
        } else {
            setRequestedOrientation(2);
        }
        e eVar3 = this.f7696l;
        if (eVar3 == null) {
            gi.k.Z("honeySpaceEntryPoints");
            throw null;
        }
        MutableSharedFlow event = HoneySharedDataKt.getEvent(((q) eVar3).getHoneySharedData(), "ShowSearchMode");
        if (event == null || (flowOnEach = FlowKt.onEach(event, new i(this, null))) == null) {
            return;
        }
        FlowKt.launchIn(flowOnEach, LifecycleOwnerKt.getLifecycleScope(this));
    }

    @Override // android.app.Activity
    public final boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.apps_edge_settings_menu, menu);
        return true;
    }

    @Override // android.app.Activity
    public final void onDestroy() {
        super.onDestroy();
        Honey honey = this.f7697m;
        if (honey != null) {
            honey.onDestroy();
        }
        Honey honey2 = this.f7698n;
        if (honey2 != null) {
            honey2.onDestroy();
        }
        this.f7697m = null;
        this.f7698n = null;
        if (this.f7703s) {
            new Handler().postDelayed(new g(this, 0), 50L);
            this.f7703s = false;
        }
    }

    @Override // androidx.activity.i, android.app.Activity
    public final void onMultiWindowModeChanged(boolean z2, Configuration configuration) {
        gi.k.m(configuration, "newConfig");
        super.onMultiWindowModeChanged(z2, configuration);
        LogTagBuildersKt.info(this, "onMultiWindowModeChanged: isInMultiWindowMode " + z2);
        GlobalSettingsDataSource globalSettingsDataSource = this.globalSettingsDataSource;
        if (globalSettingsDataSource == null) {
            gi.k.Z("globalSettingsDataSource");
            throw null;
        }
        Integer num = (Integer) globalSettingsDataSource.get(GlobalSettingKeys.INSTANCE.getSYSTEM_SETTINGS_NEW_DEX()).getValue();
        if (num != null && num.intValue() == 1) {
            LogTagBuildersKt.info(this, "onMultiWindowModeChanged: new dex mode");
            return;
        }
        this.f7703s = z2;
        if (z2) {
            finish();
        }
    }

    @Override // android.app.Activity
    public final boolean onOptionsItemSelected(MenuItem menuItem) {
        gi.k.m(menuItem, ParserConstants.TAG_ITEM);
        int itemId = menuItem.getItemId();
        final int i6 = 1;
        if (itemId == 16908332) {
            finish();
            return true;
        }
        if (itemId != R.id.open_in_split_view) {
            return super.onOptionsItemSelected(menuItem);
        }
        if (this.f7700p == null) {
            GlobalSettingsDataSource globalSettingsDataSource = this.globalSettingsDataSource;
            if (globalSettingsDataSource == null) {
                gi.k.Z("globalSettingsDataSource");
                throw null;
            }
            final b bVar = new b(this, globalSettingsDataSource);
            this.f7700p = bVar;
            SettingsKey<Integer> system_settings_new_dex = GlobalSettingKeys.INSTANCE.getSYSTEM_SETTINGS_NEW_DEX();
            GlobalSettingsDataSource globalSettingsDataSource2 = bVar.f19418h;
            Integer num = (Integer) globalSettingsDataSource2.get(system_settings_new_dex).getValue();
            final int i10 = 0;
            if (num != null && num.intValue() == 1) {
                LinearLayout linearLayout = bVar.f19420j;
                if (linearLayout != null) {
                    linearLayout.setVisibility(8);
                }
            } else {
                LinearLayout linearLayout2 = bVar.f19420j;
                if (linearLayout2 != null) {
                    linearLayout2.setVisibility(0);
                }
                Integer num2 = (Integer) globalSettingsDataSource2.get(ki.a.f16546g).getValue();
                if (num2 != null && num2.intValue() == 1) {
                    RadioButton radioButton = bVar.f19424n;
                    if (radioButton != null) {
                        radioButton.setChecked(true);
                    }
                    RadioButton radioButton2 = bVar.f19423m;
                    if (radioButton2 != null) {
                        radioButton2.setChecked(false);
                    }
                } else {
                    RadioButton radioButton3 = bVar.f19423m;
                    if (radioButton3 != null) {
                        radioButton3.setChecked(true);
                    }
                    RadioButton radioButton4 = bVar.f19424n;
                    if (radioButton4 != null) {
                        radioButton4.setChecked(false);
                    }
                }
                LinearLayout linearLayout3 = bVar.f19421k;
                e2.a aVar = bVar.f19429s;
                if (linearLayout3 != null) {
                    linearLayout3.setOnClickListener(aVar);
                }
                LinearLayout linearLayout4 = bVar.f19422l;
                if (linearLayout4 != null) {
                    linearLayout4.setOnClickListener(aVar);
                }
            }
            Switch r10 = bVar.f19425o;
            if (r10 != null) {
                Integer num3 = (Integer) globalSettingsDataSource2.get(ki.a.f16547h).getValue();
                r10.setChecked(num3 != null && num3.intValue() == 1);
                bVar.a(r10, r10.isChecked());
            }
            Switch r11 = bVar.f19425o;
            if (r11 != null) {
                r11.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: oj.a
                    @Override // android.widget.CompoundButton.OnCheckedChangeListener
                    public final void onCheckedChanged(CompoundButton compoundButton, boolean z2) {
                        int i11 = i6;
                        b bVar2 = bVar;
                        switch (i11) {
                            case 0:
                                gi.k.m(bVar2, "this$0");
                                Switch r12 = bVar2.f19426p;
                                gi.k.j(r12);
                                bVar2.a(r12, z2);
                                bVar2.f19418h.put(ki.a.f16545f, Integer.valueOf(z2 ? 1 : 0));
                                break;
                            default:
                                gi.k.m(bVar2, "this$0");
                                Switch r13 = bVar2.f19425o;
                                gi.k.j(r13);
                                bVar2.a(r13, z2);
                                bVar2.f19418h.put(ki.a.f16547h, Integer.valueOf(z2 ? 1 : 0));
                                break;
                        }
                    }
                });
            }
            Switch r12 = bVar.f19426p;
            if (r12 != null) {
                Integer num4 = (Integer) globalSettingsDataSource2.get(ki.a.f16545f).getValue();
                r12.setChecked(num4 != null && num4.intValue() == 1);
                bVar.a(r12, r12.isChecked());
            }
            Switch r13 = bVar.f19426p;
            if (r13 != null) {
                r13.setOnCheckedChangeListener(new CompoundButton.OnCheckedChangeListener() { // from class: oj.a
                    @Override // android.widget.CompoundButton.OnCheckedChangeListener
                    public final void onCheckedChanged(CompoundButton compoundButton, boolean z2) {
                        int i11 = i10;
                        b bVar2 = bVar;
                        switch (i11) {
                            case 0:
                                gi.k.m(bVar2, "this$0");
                                Switch r14 = bVar2.f19426p;
                                gi.k.j(r14);
                                bVar2.a(r14, z2);
                                bVar2.f19418h.put(ki.a.f16545f, Integer.valueOf(z2 ? 1 : 0));
                                break;
                            default:
                                gi.k.m(bVar2, "this$0");
                                Switch r15 = bVar2.f19425o;
                                gi.k.j(r15);
                                bVar2.a(r15, z2);
                                bVar2.f19418h.put(ki.a.f16547h, Integer.valueOf(z2 ? 1 : 0));
                                break;
                        }
                    }
                });
            }
            TabStrip tabStrip = bVar.f19427q;
            Context context = bVar.f19417e;
            if (tabStrip != null) {
                Object obj = n0.g.f17990a;
                tabStrip.setDividerColor(o0.c.a(context, R.color.settings_dialog_divider_color));
            }
            TabStrip tabStrip2 = bVar.f19428r;
            if (tabStrip2 != null) {
                Object obj2 = n0.g.f17990a;
                tabStrip2.setDividerColor(o0.c.a(context, R.color.settings_dialog_divider_color));
            }
            Window window = bVar.getWindow();
            if (window != null) {
                window.getAttributes().windowAnimations = 0;
                window.requestFeature(1);
            }
            LinearLayout linearLayout5 = bVar.f19419i;
            if (linearLayout5 != null) {
                bVar.setContentView(linearLayout5);
            }
        }
        b bVar2 = this.f7700p;
        if (bVar2 != null) {
            bVar2.b(bVar2.getWindow());
            bVar2.show();
        }
        return true;
    }

    @Override // android.app.Activity
    public final void onRestoreInstanceState(Bundle bundle) {
        Honey honey;
        gi.k.m(bundle, "savedInstanceState");
        super.onRestoreInstanceState(bundle);
        if (!bundle.getBoolean("KEY_IS_SEARCH_MODE", false) || (honey = this.f7698n) == null) {
            return;
        }
        honey.updateData(new HoneyData(0, null, bundle, null, 11, null));
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0018  */
    @Override // android.app.Activity
    public final void onResume() {
        String str;
        super.onResume();
        SALoggingUtils sALoggingUtils = SALoggingUtils.INSTANCE;
        if (ModelFeature.Companion.isFoldModel()) {
            boolean z2 = c.f16551a;
            if (ki.b.a()) {
                str = "EG_202_S1";
            } else {
                str = "EG_202";
            }
        } else {
            str = "EG_202";
        }
        sALoggingUtils.sendEvent(str, (12 & 2) != 0 ? "" : null, (12 & 4) == 0 ? null : "", (12 & 8) != 0 ? -1L : 0L, (12 & 16) != 0 ? new LinkedHashMap() : null);
    }

    @Override // androidx.activity.i, n0.m, android.app.Activity
    public final void onSaveInstanceState(Bundle bundle) {
        gi.k.m(bundle, "savedInstanceState");
        super.onSaveInstanceState(bundle);
        bundle.putBoolean("KEY_IS_SEARCH_MODE", this.f7704t);
    }
}
