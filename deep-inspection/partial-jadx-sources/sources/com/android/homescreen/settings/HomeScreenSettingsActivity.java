package com.android.homescreen.settings;

import android.content.ActivityNotFoundException;
import android.content.ComponentName;
import android.content.Intent;
import android.os.Bundle;
import android.view.KeyEvent;
import android.view.Menu;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import androidx.appcompat.widget.Toolbar;
import cl.i;
import com.android.homescreen.settings.HomeScreenSettingsActivity;
import com.google.android.material.appbar.CollapsingToolbarLayout;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.HoneyScreenManager;
import com.honeyspace.ui.common.SPayHandler;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.AndroidEntryPoint;
import f.b;
import f6.d;
import g1.y;
import gi.k;
import gl.q;
import javax.inject.Inject;
import mm.j;
import mm.n;
import oc.a;
import q4.t;
import q4.x;
import q4.z;
import y3.m;

/* JADX INFO: loaded from: classes.dex */
@AndroidEntryPoint
public final class HomeScreenSettingsActivity extends t implements LogTag {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public static final /* synthetic */ int f4791s = 0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f4792m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f4793n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public i f4794o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final j f4795p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f4796q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final j f4797r;

    @Inject
    public SALogging saLogging;

    public HomeScreenSettingsActivity() {
        super(2);
        this.f4792m = "SettingsActivity";
        this.f4795p = k.G(new x(this));
        this.f4797r = k.G(new y(10, this));
    }

    @Override // androidx.appcompat.app.a, n0.m, android.app.Activity, android.view.Window.Callback
    public final boolean dispatchKeyEvent(KeyEvent keyEvent) {
        boolean z2 = false;
        if (!(keyEvent != null && keyEvent.getKeyCode() == 84)) {
            if (keyEvent != null && keyEvent.isCtrlPressed()) {
                z2 = true;
            }
            if (!z2 || keyEvent.getKeyCode() != 34) {
                return super.dispatchKeyEvent(keyEvent);
            }
        }
        try {
            startActivity(new Intent("android.settings.APP_SEARCH_SETTINGS"));
        } catch (Exception unused) {
            LogTagBuildersKt.info(this, "Unable to launch. Settings Search");
        }
        return true;
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f4792m;
    }

    public final void k() {
        Intent intent = new Intent();
        intent.setFlags(335544320);
        intent.setComponent(new ComponentName("com.android.settings", "com.android.settings.Settings"));
        intent.putExtra(":settings:show_fragment", "com.android.settings.DisplaySettings");
        try {
            startActivity(intent);
        } catch (ActivityNotFoundException unused) {
            LogTagBuildersKt.info(this, "Unable to launch intent= " + intent);
        }
        this.f4793n = false;
    }

    @Override // androidx.fragment.app.d0, androidx.activity.i, android.app.Activity
    public final void onActivityResult(int i6, int i10, Intent intent) {
        super.onActivityResult(i6, i10, intent);
        if (i10 == -1 && i6 == 10) {
            finish();
        }
    }

    @Override // androidx.activity.i, android.app.Activity
    public final void onBackPressed() {
        HoneyScreenManager honeyScreenManager = ((q) ((z) this.f4795p.getValue())).getHoneyScreenManager();
        if (isInMultiWindowMode()) {
            if (this.f4796q) {
                finish();
            } else {
                super.onBackPressed();
            }
        } else if (this.f4793n) {
            if (this.f4796q) {
                finish();
                k();
            } else {
                honeyScreenManager.gotoScreen(honeyScreenManager.getPreviousState());
            }
        } else if (isInMultiWindowMode() || getIntent().getBooleanExtra("StartEdit", false)) {
            setResult(0);
        }
        honeyScreenManager.resetState();
        super.onBackPressed();
    }

    @Override // q4.i, androidx.fragment.app.d0, androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        n nVar;
        b supportActionBar;
        super.onCreate(bundle);
        Boolean boolValueOf = Boolean.valueOf(isInMultiWindowMode());
        n nVar2 = null;
        if (!boolValueOf.booleanValue()) {
            boolValueOf = null;
        }
        n nVar3 = n.f17980a;
        if (boolValueOf != null) {
            boolValueOf.booleanValue();
            setContentView(R.layout.settings_activity_popover);
            nVar = nVar3;
        } else {
            nVar = null;
        }
        if (nVar == null) {
            setContentView(R.layout.settings_activity);
        }
        View viewFindViewById = findViewById(R.id.toolbar);
        k.l(viewFindViewById, "findViewById(R.id.toolbar)");
        Toolbar toolbar = (Toolbar) viewFindViewById;
        k.l(getIntent(), "getIntent()");
        boolean booleanExtra = getIntent().getBooleanExtra("StartEdit", false);
        ((q) ((z) this.f4795p.getValue())).getHoneyScreenManager().setSettingsValue(booleanExtra);
        this.f4793n = booleanExtra;
        ((SPayHandler) this.f4797r.getValue()).updateSpayHandler(false, true);
        this.f4796q = getIntent().getBooleanExtra("BackFromGrid", false);
        this.f4794o = new i();
        View viewFindViewById2 = findViewById(R.id.screen_settings);
        if (this.f4794o == null) {
            k.Z("screenUtils");
            throw null;
        }
        k.l(viewFindViewById2, "view");
        i.a(this, viewFindViewById2);
        setSupportActionBar(toolbar);
        m mVar = (m) a.s(this).f25916a;
        mVar.getClass();
        y3.j jVar = mVar.f25937c;
        if (!(jVar != null ? ((y3.i) jVar).b(this) : false) && (supportActionBar = getSupportActionBar()) != null) {
            supportActionBar.n(true);
        }
        Boolean boolValueOf2 = Boolean.valueOf(this.f4793n);
        if (!boolValueOf2.booleanValue()) {
            boolValueOf2 = null;
        }
        if (boolValueOf2 != null) {
            boolValueOf2.booleanValue();
            setTitle(R.string.home_screen_global_setting_title);
            nVar2 = nVar3;
        }
        if (nVar2 == null) {
            setTitle(R.string.homes_screen_settings);
        }
        CollapsingToolbarLayout collapsingToolbarLayout = (CollapsingToolbarLayout) findViewById(R.id.collapsing_app_bar);
        if (collapsingToolbarLayout == null) {
            toolbar.setTitle(getTitle());
            return;
        }
        collapsingToolbarLayout.setTitle(getTitle());
        if (getResources().getConfiguration().orientation == 2) {
            int i6 = getResources().getConfiguration().screenHeightDp;
            if (!isInMultiWindowMode() && i6 < 480) {
                getWindow().setFlags(1024, 1024);
            }
            if (i6 < 580) {
                ViewGroup.LayoutParams layoutParams = toolbar.getLayoutParams();
                k.k(layoutParams, "null cannot be cast to non-null type com.google.android.material.appbar.CollapsingToolbarLayout.LayoutParams");
                d dVar = (d) layoutParams;
                ((FrameLayout.LayoutParams) dVar).topMargin = 0;
                toolbar.setLayoutParams(dVar);
            }
        }
    }

    @Override // android.app.Activity
    public final boolean onCreateOptionsMenu(Menu menu) {
        MenuItem menuItemAdd;
        if (isInMultiWindowMode()) {
            return super.onCreateOptionsMenu(menu);
        }
        if (menu != null && (menuItemAdd = menu.add(0, 0, 0, R.string.recents_app_search)) != null) {
            menuItemAdd.setIcon(R.drawable.sec_search_magnifier);
            menuItemAdd.setShowAsAction(2);
            menuItemAdd.setOnMenuItemClickListener(new MenuItem.OnMenuItemClickListener() { // from class: q4.w
                @Override // android.view.MenuItem.OnMenuItemClickListener
                public final boolean onMenuItemClick(MenuItem menuItem) {
                    int i6 = HomeScreenSettingsActivity.f4791s;
                    HomeScreenSettingsActivity homeScreenSettingsActivity = this.f20602e;
                    gi.k.m(homeScreenSettingsActivity, "this$0");
                    gi.k.m(menuItem, "<anonymous parameter 0>");
                    try {
                        homeScreenSettingsActivity.startActivity(new Intent("android.settings.APP_SEARCH_SETTINGS"));
                        return true;
                    } catch (Exception unused) {
                        LogTagBuildersKt.info(homeScreenSettingsActivity, "Unable to launch. Settings Search");
                        return true;
                    }
                }
            });
        }
        return super.onCreateOptionsMenu(menu);
    }

    @Override // q4.i, android.app.Activity
    public final boolean onOptionsItemSelected(MenuItem menuItem) {
        k.m(menuItem, ParserConstants.TAG_ITEM);
        if (menuItem.getItemId() != 16908332) {
            return super.onOptionsItemSelected(menuItem);
        }
        if (this.f4793n) {
            super.onOptionsItemSelected(menuItem);
        } else {
            k();
        }
        SALogging sALogging = this.saLogging;
        if (sALogging != null) {
            SALogging.insertEventLog$default(sALogging, this, SALogging.Constants.Screen.SETTINGS_LIST, SALogging.Constants.Event.CLICK_NAVIGATE_UP, 0L, null, null, 56, null);
            return true;
        }
        k.Z("saLogging");
        throw null;
    }
}
