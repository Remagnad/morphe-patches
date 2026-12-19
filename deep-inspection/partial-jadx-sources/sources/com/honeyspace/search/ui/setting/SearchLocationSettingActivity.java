package com.honeyspace.search.ui.setting;

import android.content.res.Configuration;
import android.os.Bundle;
import android.provider.Settings;
import android.util.TypedValue;
import android.view.MenuItem;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.fragment.app.x0;
import androidx.lifecycle.Lifecycle;
import androidx.lifecycle.LifecycleOwnerKt;
import ca.j;
import ca.o;
import ca.q;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.sdk.BackgroundManager;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.sec.android.app.launcher.R;
import da.a;
import dagger.hilt.android.AndroidEntryPoint;
import f.b;
import f9.s;
import gi.k;
import i9.c;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
@AndroidEntryPoint
public final class SearchLocationSettingActivity extends j implements LogTag {

    @Inject
    public BackgroundManager backgroundManager;

    @Inject
    public s foldStateManager;

    @Inject
    public GlobalSettingsDataSource globalSettingsDataSource;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public a f6372j;

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "SearchLocationSettingActivity";
    }

    @Override // androidx.appcompat.app.a, androidx.activity.i, android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        k.m(configuration, "newConfig");
        super.onConfigurationChanged(configuration);
        TypedValue typedValue = new TypedValue();
        TypedValue typedValue2 = new TypedValue();
        getResources().getValue(R.dimen.tablet_side_weight, typedValue, true);
        getResources().getValue(R.dimen.tablet_content_weight, typedValue2, true);
        float f10 = typedValue.getFloat();
        float f11 = typedValue2.getFloat();
        a aVar = this.f6372j;
        if (aVar == null) {
            k.Z("binding");
            throw null;
        }
        ViewGroup.LayoutParams layoutParams = aVar.f8623i.getLayoutParams();
        k.k(layoutParams, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
        LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) layoutParams;
        layoutParams2.weight = f10;
        a aVar2 = this.f6372j;
        if (aVar2 == null) {
            k.Z("binding");
            throw null;
        }
        aVar2.f8623i.setLayoutParams(layoutParams2);
        a aVar3 = this.f6372j;
        if (aVar3 == null) {
            k.Z("binding");
            throw null;
        }
        ViewGroup.LayoutParams layoutParams3 = aVar3.f8621e.getLayoutParams();
        k.k(layoutParams3, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
        LinearLayout.LayoutParams layoutParams4 = (LinearLayout.LayoutParams) layoutParams3;
        layoutParams4.weight = f10;
        a aVar4 = this.f6372j;
        if (aVar4 == null) {
            k.Z("binding");
            throw null;
        }
        aVar4.f8621e.setLayoutParams(layoutParams4);
        a aVar5 = this.f6372j;
        if (aVar5 == null) {
            k.Z("binding");
            throw null;
        }
        ViewGroup.LayoutParams layoutParams5 = aVar5.f8622h.getLayoutParams();
        k.k(layoutParams5, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
        LinearLayout.LayoutParams layoutParams6 = (LinearLayout.LayoutParams) layoutParams5;
        layoutParams6.weight = f11;
        layoutParams6.width = getResources().getDimensionPixelSize(R.dimen.setting_content_body_width);
        a aVar6 = this.f6372j;
        if (aVar6 != null) {
            aVar6.f8622h.setLayoutParams(layoutParams6);
        } else {
            k.Z("binding");
            throw null;
        }
    }

    @Override // androidx.fragment.app.d0, androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        c.f14208e.i("2002", "SETTING_LOCATION");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new o(this, null), 3, null);
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new q(this, null), 3, null);
        ViewDataBinding contentView = DataBindingUtil.setContentView(this, R.layout.activity_location_settings_layout);
        k.l(contentView, "setContentView(this, R.l…location_settings_layout)");
        a aVar = (a) contentView;
        this.f6372j = aVar;
        aVar.f8625k.setBackgroundColor(0);
        a aVar2 = this.f6372j;
        if (aVar2 == null) {
            k.Z("binding");
            throw null;
        }
        setSupportActionBar(aVar2.f8625k);
        b supportActionBar = getSupportActionBar();
        if (supportActionBar != null) {
            supportActionBar.n(true);
        }
        getWindow().setNavigationBarColor(getColor(R.color.settings_background_color));
        a aVar3 = this.f6372j;
        if (aVar3 == null) {
            k.Z("binding");
            throw null;
        }
        aVar3.f8624j.semSetRoundedCorners(12);
        a aVar4 = this.f6372j;
        if (aVar4 == null) {
            k.Z("binding");
            throw null;
        }
        TypedValue typedValue = new TypedValue();
        getTheme().resolveAttribute(R.attr.roundedCornerColor, typedValue, true);
        aVar4.f8624j.semSetRoundedCornerColor(12, typedValue.resourceId > 0 ? getResources().getColor(typedValue.resourceId, null) : 0);
        Rune.Companion companion = Rune.Companion;
        if (companion.getSUPPORT_TABLET_TYPE() && companion.getSUPPORT_CAPTURED_BLUR()) {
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
        }
        x0 supportFragmentManager = getSupportFragmentManager();
        supportFragmentManager.getClass();
        androidx.fragment.app.a aVar5 = new androidx.fragment.app.a(supportFragmentManager);
        aVar5.d(new CategoryPreferenceFragment(), R.id.content_new);
        aVar5.g();
        if (Settings.System.getString(getContentResolver(), "current_sec_active_themepackage") != null) {
            a aVar6 = this.f6372j;
            if (aVar6 == null) {
                k.Z("binding");
                throw null;
            }
            aVar6.f8624j.setBackgroundResource(R.color.theme_tablet_background_color);
            a aVar7 = this.f6372j;
            if (aVar7 != null) {
                aVar7.f8622h.setBackgroundResource(R.color.theme_winset_background_color);
            } else {
                k.Z("binding");
                throw null;
            }
        }
    }

    @Override // android.app.Activity
    public final boolean onOptionsItemSelected(MenuItem menuItem) {
        k.m(menuItem, ParserConstants.TAG_ITEM);
        if (menuItem.getItemId() == 16908332) {
            finish();
        }
        return super.onOptionsItemSelected(menuItem);
    }
}
