package com.honeyspace.search.ui.setting;

import android.content.Intent;
import android.content.res.Configuration;
import android.os.Bundle;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.fragment.app.a;
import androidx.fragment.app.x0;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwnerKt;
import ca.k;
import ca.t;
import ca.v;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.ComponentConstants;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.sec.android.app.launcher.R;
import da.c;
import dagger.hilt.android.AndroidEntryPoint;
import f.b;
import f9.s;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
@AndroidEntryPoint
public final class SearchMainSettingActivity extends k implements LogTag {

    @Inject
    public BackgroundManager backgroundManager;

    @Inject
    public s foldStateManager;

    @Inject
    public GlobalSettingsDataSource globalSettingsDataSource;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public c f6373j;

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "SearchMainSettingActivity";
    }

    @Override // androidx.appcompat.app.a, androidx.activity.i, android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        gi.k.m(configuration, "newConfig");
        super.onConfigurationChanged(configuration);
        TypedValue typedValue = new TypedValue();
        TypedValue typedValue2 = new TypedValue();
        getResources().getValue(R.dimen.tablet_side_weight, typedValue, true);
        getResources().getValue(R.dimen.tablet_content_weight, typedValue2, true);
        float f10 = typedValue.getFloat();
        float f11 = typedValue2.getFloat();
        c cVar = this.f6373j;
        if (cVar == null) {
            gi.k.Z("binding");
            throw null;
        }
        ViewGroup.LayoutParams layoutParams = cVar.f8630i.getLayoutParams();
        gi.k.k(layoutParams, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
        LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) layoutParams;
        layoutParams2.weight = f10;
        c cVar2 = this.f6373j;
        if (cVar2 == null) {
            gi.k.Z("binding");
            throw null;
        }
        cVar2.f8630i.setLayoutParams(layoutParams2);
        c cVar3 = this.f6373j;
        if (cVar3 == null) {
            gi.k.Z("binding");
            throw null;
        }
        ViewGroup.LayoutParams layoutParams3 = cVar3.f8628e.getLayoutParams();
        gi.k.k(layoutParams3, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
        LinearLayout.LayoutParams layoutParams4 = (LinearLayout.LayoutParams) layoutParams3;
        layoutParams4.weight = f10;
        c cVar4 = this.f6373j;
        if (cVar4 == null) {
            gi.k.Z("binding");
            throw null;
        }
        cVar4.f8628e.setLayoutParams(layoutParams4);
        c cVar5 = this.f6373j;
        if (cVar5 == null) {
            gi.k.Z("binding");
            throw null;
        }
        ViewGroup.LayoutParams layoutParams5 = cVar5.f8629h.getLayoutParams();
        gi.k.k(layoutParams5, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
        LinearLayout.LayoutParams layoutParams6 = (LinearLayout.LayoutParams) layoutParams5;
        layoutParams6.weight = f11;
        layoutParams6.width = getResources().getDimensionPixelSize(R.dimen.setting_content_body_width);
        c cVar6 = this.f6373j;
        if (cVar6 != null) {
            cVar6.f8629h.setLayoutParams(layoutParams6);
        } else {
            gi.k.Z("binding");
            throw null;
        }
    }

    @Override // androidx.fragment.app.d0, androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        String stringExtra;
        super.onCreate(bundle);
        i9.c.f14208e.i("2001", "SETTING_MAIN");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new t(this, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new v(this, null), 3, null);
        ViewDataBinding contentView = DataBindingUtil.setContentView(this, R.layout.activity_main_settings_layout);
        gi.k.l(contentView, "setContentView(this, R.l…ity_main_settings_layout)");
        c cVar = (c) contentView;
        this.f6373j = cVar;
        cVar.f8632k.setBackgroundColor(0);
        c cVar2 = this.f6373j;
        if (cVar2 == null) {
            gi.k.Z("binding");
            throw null;
        }
        setSupportActionBar(cVar2.f8632k);
        b supportActionBar = getSupportActionBar();
        if (supportActionBar != null) {
            supportActionBar.n(true);
        }
        getWindow().setNavigationBarColor(getColor(R.color.settings_background_color));
        c cVar3 = this.f6373j;
        if (cVar3 == null) {
            gi.k.Z("binding");
            throw null;
        }
        cVar3.f8631j.semSetRoundedCorners(12);
        c cVar4 = this.f6373j;
        if (cVar4 == null) {
            gi.k.Z("binding");
            throw null;
        }
        TypedValue typedValue = new TypedValue();
        getTheme().resolveAttribute(R.attr.roundedCornerColor, typedValue, true);
        cVar4.f8631j.semSetRoundedCornerColor(12, typedValue.resourceId <= 0 ? 0 : getResources().getColor(typedValue.resourceId, null));
        Intent intent = getIntent();
        if (intent != null) {
            stringExtra = intent.getStringExtra(ComponentConstants.SETTINGS_FRAGMENT_ARGS_KEY);
            if (!intent.getBooleanExtra("from_settings", false)) {
                "com.sec.android.intent.action.SEC_APPLICATION_SETTINGS".equals(intent.getAction());
            }
        } else {
            stringExtra = null;
        }
        Rune.Companion companion = Rune.Companion;
        if (companion.getSUPPORT_TABLET_TYPE() && companion.getSUPPORT_CAPTURED_BLUR()) {
            BackgroundManager backgroundManager = this.backgroundManager;
            if (backgroundManager == null) {
                gi.k.Z("backgroundManager");
                throw null;
            }
            View rootView = getWindow().getDecorView().getRootView();
            gi.k.k(rootView, "null cannot be cast to non-null type android.view.ViewGroup");
            Lifecycle lifecycle = getLifecycle();
            gi.k.l(lifecycle, "lifecycle");
            backgroundManager.addViews(this, (ViewGroup) rootView, lifecycle);
        }
        Bundle bundle2 = new Bundle();
        bundle2.putBoolean(":is_from_settings", !TextUtils.isEmpty(stringExtra));
        SettingsPreferenceFragment settingsPreferenceFragment = new SettingsPreferenceFragment();
        settingsPreferenceFragment.setArguments(bundle2);
        x0 supportFragmentManager = getSupportFragmentManager();
        supportFragmentManager.getClass();
        a aVar = new a(supportFragmentManager);
        aVar.d(settingsPreferenceFragment, R.id.content_new);
        aVar.g();
        if (Settings.System.getString(getContentResolver(), "current_sec_active_themepackage") != null) {
            c cVar5 = this.f6373j;
            if (cVar5 == null) {
                gi.k.Z("binding");
                throw null;
            }
            cVar5.f8631j.setBackgroundResource(R.color.theme_tablet_background_color);
            c cVar6 = this.f6373j;
            if (cVar6 != null) {
                cVar6.f8629h.setBackgroundResource(R.color.theme_winset_background_color);
            } else {
                gi.k.Z("binding");
                throw null;
            }
        }
    }

    @Override // android.app.Activity
    public final boolean onOptionsItemSelected(MenuItem menuItem) {
        gi.k.m(menuItem, ParserConstants.TAG_ITEM);
        if (menuItem.getItemId() == 16908332) {
            onBackPressed();
        }
        return super.onOptionsItemSelected(menuItem);
    }
}
