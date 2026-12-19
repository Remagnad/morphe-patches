package com.samsung.app.honeyspace.edge.cocktailsettings;

import a4.i;
import android.app.ActivityManager;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.os.Bundle;
import android.os.Handler;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.Log;
import android.view.Menu;
import android.view.MenuItem;
import android.widget.LinearLayout;
import android.widget.Toast;
import androidx.appcompat.app.a;
import androidx.appcompat.widget.SeslSwitchBar;
import androidx.appcompat.widget.Toolbar;
import com.airbnb.lottie.LottieAnimationView;
import com.google.android.material.appbar.AppBarLayout;
import com.google.android.material.appbar.CollapsingToolbarLayout;
import com.samsung.app.honeyspace.edge.cocktailsettings.fragment.EdgeScreenSettingsMainFragment;
import com.samsung.app.honeyspace.edge.cocktailsettings.widget.RoundedCornerRelativeLayout;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingConstants;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import com.sec.android.app.launcher.R;
import f.b;
import gi.k;
import hk.y;
import java.util.Iterator;
import java.util.List;
import q4.b0;
import y0.g;
import y3.j;
import y3.m;

/* JADX INFO: loaded from: classes2.dex */
public class EdgeScreenSettingsMain extends a {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final /* synthetic */ int f7864n = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f7865e = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f7866h = null;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public EdgeScreenSettingsMainFragment f7867i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public SeslSwitchBar f7868j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public g f7869k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public LottieAnimationView f7870l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public d1.a f7871m;

    public final void f() {
        Configuration configuration = getBaseContext().getResources().getConfiguration();
        if (configuration.orientation != 2 || configuration.semIsPopOver()) {
            setContentView(R.layout.settings_edge_screen_fragment_main);
        } else {
            setContentView(R.layout.settings_edge_screen_fragment_main_land);
            LinearLayout linearLayout = (LinearLayout) findViewById(R.id.animation_area);
            LinearLayout linearLayout2 = (LinearLayout) findViewById(R.id.content_area);
            LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) linearLayout.getLayoutParams();
            LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) linearLayout2.getLayoutParams();
            if (!xj.a.f25724j || xj.a.f25729o) {
                layoutParams.weight = 49.5f;
                layoutParams2.weight = 50.5f;
            } else {
                layoutParams.weight = 56.0f;
                layoutParams2.weight = 44.0f;
            }
            linearLayout.setLayoutParams(layoutParams);
            linearLayout2.setLayoutParams(layoutParams2);
        }
        hi.a.a0(this);
        setSupportActionBar((Toolbar) findViewById(R.id.toolbar));
        b supportActionBar = getSupportActionBar();
        int i6 = 1;
        if (supportActionBar != null && !this.f7865e) {
            supportActionBar.n(true);
        }
        ((AppBarLayout) findViewById(R.id.appBarLayout)).h();
        CollapsingToolbarLayout collapsingToolbarLayout = (CollapsingToolbarLayout) findViewById(R.id.collapsing_toolbar);
        collapsingToolbarLayout.setTitle(getString(R.string.settings_edge_panels));
        collapsingToolbarLayout.setExpandedTitleColor(getColor(R.color.menu_icon_color));
        androidx.fragment.app.a aVarD = getSupportFragmentManager().d();
        this.f7867i = new EdgeScreenSettingsMainFragment();
        Bundle bundle = new Bundle();
        bundle.putBoolean("FromPanel", this.f7865e);
        bundle.putString("from_class", this.f7866h);
        this.f7867i.setArguments(bundle);
        aVarD.d(this.f7867i, R.id.setting_prefs_fragment_container);
        aVarD.e();
        aVarD.g();
        SeslSwitchBar seslSwitchBar = (SeslSwitchBar) findViewById(R.id.switch_bar);
        this.f7868j = seslSwitchBar;
        seslSwitchBar.a(new b0(this, i6));
        this.f7870l = (LottieAnimationView) findViewById(R.id.animation);
        RoundedCornerRelativeLayout.a(this, findViewById(R.id.chunk_container));
        if (zn.a.G(getBaseContext())) {
            return;
        }
        findViewById(R.id.help_animation_theme_bg).setVisibility(0);
    }

    public final void h() {
        if (y.l(getBaseContext())) {
            this.f7870l.setAnimation("help_edge_dark.json");
        } else {
            this.f7870l.setAnimation("help_edge.json");
        }
        LottieAnimationView lottieAnimationView = this.f7870l;
        lottieAnimationView.f4734t.add(i.PLAY_OPTION);
        lottieAnimationView.f4728n.i();
    }

    @Override // androidx.appcompat.app.a, androidx.activity.i, android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        f();
        h();
        this.f7868j.setChecked(zn.a.I(getBaseContext()));
        hi.a.f(this, getWindow());
    }

    @Override // androidx.fragment.app.d0, androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        Intent intent = getIntent();
        if (intent != null) {
            this.f7865e = intent.getBooleanExtra("FromPanel", false);
            this.f7866h = intent.getStringExtra("from_class");
        }
        if (xj.a.f25722h) {
            getContentResolver().call(SALoggingConstants.SA_LOGGING_CONTENT_URI, SALoggingConstants.UPDATE_STATUS_LOGGING_ITEM, (String) null, (Bundle) null);
        }
        this.f7869k = new g(this, getMainLooper(), 6);
        f();
        hi.a.f(this, getWindow());
    }

    @Override // android.app.Activity
    public final boolean onCreateOptionsMenu(Menu menu) {
        PackageInfo packageInfo;
        try {
            packageInfo = getBaseContext().getPackageManager().getPackageInfo("com.samsung.helphub", 0);
        } catch (PackageManager.NameNotFoundException e3) {
            Log.e("Edge.PackageUtils", e3.getMessage(), e3);
            packageInfo = null;
        }
        if (packageInfo != null) {
            menu.add(0, 0, menu.size(), R.string.settings_help);
            menu.getItem(menu.size() - 1).setShowAsAction(2);
        }
        return super.onCreateOptionsMenu(menu);
    }

    @Override // androidx.appcompat.app.a, androidx.fragment.app.d0, android.app.Activity
    public final void onDestroy() {
        g gVar = this.f7869k;
        if (gVar != null) {
            gVar.removeMessages(1);
        }
        super.onDestroy();
    }

    /* JADX WARN: Code duplicated, block: B:27:0x006c  */
    @Override // android.app.Activity
    public final boolean onOptionsItemSelected(MenuItem menuItem) {
        boolean z2;
        int itemId = menuItem.getItemId();
        if (itemId == 0) {
            Context baseContext = getBaseContext();
            Intent intent = new Intent("com.samsung.helphub.HELP");
            intent.putExtra("helphub:section", "cocktailbarservice");
            hi.a.v0(baseContext, intent);
        } else if (itemId == 16908332) {
            try {
                List<ActivityManager.RunningTaskInfo> runningTasks = ((ActivityManager) getBaseContext().getSystemService("activity")).getRunningTasks(1);
                if (runningTasks != null && !runningTasks.isEmpty()) {
                    Iterator<ActivityManager.RunningTaskInfo> it = runningTasks.iterator();
                    while (true) {
                        if (!it.hasNext()) {
                            z2 = false;
                            break;
                        }
                        if (TextUtils.equals("com.android.settings", it.next().baseActivity.getPackageName())) {
                            z2 = true;
                            break;
                        }
                    }
                } else {
                    z2 = false;
                    break;
                }
            } catch (RuntimeException e3) {
                Log.e("Edge.ActivityUtils", e3.getMessage(), e3);
            }
            if (z2) {
                m mVar = (m) oc.a.s(this).f25916a;
                mVar.getClass();
                j jVar = mVar.f25937c;
                if (jVar != null ? ((y3.i) jVar).b(this) : false) {
                    Intent intent2 = new Intent();
                    intent2.setClassName("com.android.settings", "com.android.settings.Settings$DisplaySettingsActivity");
                    intent2.addFlags(67108864);
                    startActivity(intent2);
                }
            } else {
                Intent intent3 = new Intent();
                intent3.setClassName("com.android.settings", "com.android.settings.Settings$DisplaySettingsActivity");
                intent3.addFlags(67108864);
                startActivity(intent3);
            }
            k.O(getBaseContext(), SALoggingId.EdgeScreenSettings.SCREEN_ID, SALoggingId.Common.NAVIGATE_UP);
            finish();
        }
        return true;
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public final void onPause() {
        if (this.f7871m != null) {
            getContentResolver().unregisterContentObserver(this.f7871m);
            this.f7871m = null;
        }
        super.onPause();
    }

    @Override // android.app.Activity
    public final boolean onPrepareOptionsMenu(Menu menu) {
        return super.onPrepareOptionsMenu(menu);
    }

    @Override // androidx.fragment.app.d0, android.app.Activity
    public final void onResume() {
        super.onResume();
        if (y.i(this)) {
            Toast.makeText(this, getString(R.string.can_not_use_in_dex, getString(R.string.settings_edge_panels)), 0).show();
            finish();
        } else {
            if (!hi.a.q0(this)) {
                Toast.makeText(this, getString(R.string.menu_not_available), 0).show();
                finish();
                return;
            }
            if (this.f7871m == null) {
                this.f7871m = new d1.a(this, new Handler(), 5);
                getContentResolver().registerContentObserver(Settings.Secure.getUriFor("edge_enable"), false, this.f7871m);
            }
            k.R(getBaseContext(), SALoggingId.EdgeScreenSettings.SCREEN_ID);
            this.f7868j.setChecked(zn.a.I(getBaseContext()));
            h();
        }
    }
}
