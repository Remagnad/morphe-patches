package com.android.homescreen.settings;

import android.content.Context;
import android.content.res.Configuration;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatButton;
import androidx.appcompat.widget.AppCompatRadioButton;
import cl.i;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.OpenThemeDataSource;
import com.honeyspace.ui.common.ModelFeature;
import com.samsung.android.sdk.cover.ScoverState;
import com.sec.android.app.launcher.R;
import dagger.hilt.android.AndroidEntryPoint;
import f.b;
import gi.k;
import javax.inject.Inject;
import jl.f;
import mm.j;
import mm.n;
import q4.t;
import q4.u;

/* JADX INFO: loaded from: classes.dex */
@AndroidEntryPoint
public final class HomeModeChangeActivity extends t implements View.OnClickListener, LogTag {

    @Inject
    public DeviceStatusSource deviceStatusSource;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f4784m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public f f4785n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final i f4786o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final j f4787p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f4788q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final j f4789r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public Bundle f4790s;

    public HomeModeChangeActivity() {
        super(1);
        this.f4784m = "HomeModeChangeActivity";
        this.f4786o = new i();
        this.f4787p = k.G(new u(this, 0));
        this.f4789r = k.G(new u(this, 1));
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f4784m;
    }

    public final int k(boolean z2) {
        Context applicationContext = getApplicationContext();
        k.l(applicationContext, "applicationContext");
        if (m(applicationContext)) {
            return z2 ? R.drawable.home_mode_settings_home_only_preview_image_dark : R.drawable.home_mode_settings_home_and_apps_preview_image_dark;
        }
        return z2 ? R.drawable.home_mode_settings_home_only_preview_image : R.drawable.home_mode_settings_home_apps_preview_image;
    }

    public final void l() {
        n nVar;
        f fVar = this.f4785n;
        if (fVar == null) {
            k.Z("binding");
            throw null;
        }
        ScrollView scrollView = fVar.f15737h;
        k.l(scrollView, "binding.homeScreenModeView");
        this.f4786o.getClass();
        i.a(this, scrollView);
        f fVar2 = this.f4785n;
        if (fVar2 == null) {
            k.Z("binding");
            throw null;
        }
        setTitle(R.string.home_screen_layout);
        setSupportActionBar(fVar2.f15733d);
        b supportActionBar = getSupportActionBar();
        if (supportActionBar != null) {
            supportActionBar.n(true);
        }
        int fraction = (int) getResources().getFraction(R.fraction.home_mode_setting_preview_image_bottom_padding, getResources().getDisplayMetrics().heightPixels, 1);
        fVar2.f15736g.getLayoutParams().height = fraction;
        fVar2.f15732c.getLayoutParams().height = fraction;
        LinearLayout linearLayout = fVar2.f15738i;
        k.l(linearLayout, "homeScreenPreview");
        j(linearLayout);
        LinearLayout linearLayout2 = fVar2.f15735f;
        k.l(linearLayout2, "homeScreenMode");
        j(linearLayout2);
        Bundle bundle = this.f4790s;
        AppCompatRadioButton appCompatRadioButton = fVar2.f15740k;
        AppCompatRadioButton appCompatRadioButton2 = fVar2.f15747r;
        if (bundle != null) {
            if (bundle.getInt("SelectedMode") == 0) {
                appCompatRadioButton.setChecked(true);
            } else {
                appCompatRadioButton2.setChecked(true);
            }
            nVar = n.f17980a;
        } else {
            nVar = null;
        }
        j jVar = this.f4787p;
        if (nVar == null) {
            if (((Boolean) jVar.getValue()).booleanValue()) {
                appCompatRadioButton2.setChecked(true);
            } else {
                appCompatRadioButton.setChecked(true);
            }
        }
        f fVar3 = this.f4785n;
        if (fVar3 == null) {
            k.Z("binding");
            throw null;
        }
        boolean z2 = fVar3.f15747r.isChecked() != ((Boolean) jVar.getValue()).booleanValue();
        AppCompatButton appCompatButton = fVar2.f15731b;
        appCompatButton.setEnabled(z2);
        appCompatButton.getBackground().setAlpha(102);
        appCompatButton.setWidth(appCompatButton.getResources().getDimensionPixelSize(R.dimen.home_mode_setting_apply_button_width));
        boolean z3 = getApplicationContext().getResources().getConfiguration().orientation == 2;
        this.f4788q = z3;
        fVar2.f15742m.setPadding(0, (!z3 || isInMultiWindowMode()) ? fraction : 0, 0, 0);
        if (!((OpenThemeDataSource) this.f4789r.getValue()).isDefaultTheme()) {
            appCompatRadioButton.setButtonTintMode(null);
            appCompatRadioButton2.setButtonTintMode(null);
        }
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isFoldModel()) {
            linearLayout.getLayoutParams().height = (int) getResources().getDimension(R.dimen.home_mode_setting_preview_image_container_height);
        }
        Context applicationContext = getApplicationContext();
        k.l(applicationContext, "applicationContext");
        if (m(applicationContext)) {
            ImageView imageView = fVar2.f15748s;
            ViewGroup.LayoutParams layoutParams = imageView.getLayoutParams();
            layoutParams.width = (int) getResources().getDimension(R.dimen.home_mode_setting_preview_layout_width);
            layoutParams.height = (int) getResources().getDimension(R.dimen.home_mode_setting_preview_layout_height);
            imageView.setLayoutParams(layoutParams);
        }
        if (this.f4788q && companion.isTabletModel()) {
            View view = fVar2.f15734e;
            if (view != null) {
                view.setVisibility(0);
                view.getLayoutParams().height = fraction;
            }
            LinearLayout linearLayout3 = fVar2.f15743n;
            if (linearLayout3 != null) {
                linearLayout3.setVisibility(8);
            }
        }
        f fVar4 = this.f4785n;
        if (fVar4 == null) {
            k.Z("binding");
            throw null;
        }
        fVar4.f15739j.setOnClickListener(this);
        f fVar5 = this.f4785n;
        if (fVar5 == null) {
            k.Z("binding");
            throw null;
        }
        fVar5.f15746q.setOnClickListener(this);
        f fVar6 = this.f4785n;
        if (fVar6 != null) {
            fVar6.f15731b.setOnClickListener(this);
        } else {
            k.Z("binding");
            throw null;
        }
    }

    public final boolean m(Context context) {
        return (context.getResources().getConfiguration().uiMode & 48) == 32;
    }

    public final void n(boolean z2) {
        f fVar = this.f4785n;
        if (fVar == null) {
            k.Z("binding");
            throw null;
        }
        fVar.f15747r.setChecked(z2);
        f fVar2 = this.f4785n;
        if (fVar2 == null) {
            k.Z("binding");
            throw null;
        }
        fVar2.f15740k.setChecked(!z2);
        o(z2);
    }

    public final void o(boolean z2) {
        int iK;
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isFoldModel()) {
            DeviceStatusSource deviceStatusSource = this.deviceStatusSource;
            if (deviceStatusSource == null) {
                k.Z("deviceStatusSource");
                throw null;
            }
            if (DeviceStatusSource.DefaultImpls.isMainState$default(deviceStatusSource, false, 1, null)) {
                Context applicationContext = getApplicationContext();
                k.l(applicationContext, "applicationContext");
                if (m(applicationContext)) {
                    iK = z2 ? R.drawable.home_mode_settings_fold_main_preview_home_only_dark : R.drawable.home_mode_settings_fold_main_preview_home_and_apps_dark;
                } else {
                    iK = z2 ? R.drawable.home_mode_settings_fold_main_preview_home_only : R.drawable.home_mode_settings_fold_main_preview_home_and_apps;
                }
            } else {
                iK = k(z2);
            }
        } else if (companion.isTabletModel()) {
            iK = z2 ? R.drawable.home_mode_settings_home_only_preview_image_tablet : R.drawable.home_mode_settings_home_apps_preview_image_tablet;
        } else {
            iK = k(z2);
        }
        f fVar = this.f4785n;
        if (fVar == null) {
            k.Z("binding");
            throw null;
        }
        fVar.f15748s.setImageDrawable(getResources().getDrawable(iK, null));
        f fVar2 = this.f4785n;
        if (fVar2 == null) {
            k.Z("binding");
            throw null;
        }
        fVar2.f15741l.setText(z2 ? getString(R.string.home_screen_mode_home_only_body_text) : getString(R.string.home_screen_mode_home_apps_body_text));
        if (this.f4788q && companion.isTabletModel()) {
            f fVar3 = this.f4785n;
            if (fVar3 == null) {
                k.Z("binding");
                throw null;
            }
            LinearLayout linearLayout = fVar3.f15744o;
            if (linearLayout != null) {
                linearLayout.setVisibility(0);
            }
            f fVar4 = this.f4785n;
            if (fVar4 == null) {
                k.Z("binding");
                throw null;
            }
            TextView textView = fVar4.f15745p;
            if (textView != null) {
                textView.setText(z2 ? getString(R.string.home_screen_mode_home_only_body_text) : getString(R.string.home_screen_mode_home_apps_body_text));
            }
        }
        boolean z3 = z2 != ((Boolean) this.f4787p.getValue()).booleanValue();
        f fVar5 = this.f4785n;
        if (fVar5 == null) {
            k.Z("binding");
            throw null;
        }
        fVar5.f15731b.setEnabled(z3);
        int i6 = z3 ? ScoverState.TYPE_NFC_SMART_COVER : 102;
        f fVar6 = this.f4785n;
        if (fVar6 != null) {
            fVar6.f15731b.getBackground().setAlpha(i6);
        } else {
            k.Z("binding");
            throw null;
        }
    }

    @Override // android.view.View.OnClickListener
    public void onClick(View view) {
        Integer numValueOf = view != null ? Integer.valueOf(view.getId()) : null;
        if (numValueOf != null && numValueOf.intValue() == R.id.mode_apps) {
            n(false);
            return;
        }
        if (numValueOf != null && numValueOf.intValue() == R.id.mode_home_only) {
            n(true);
            return;
        }
        if (numValueOf != null && numValueOf.intValue() == R.id.home_mode_apply_button) {
            f fVar = this.f4785n;
            if (fVar == null) {
                k.Z("binding");
                throw null;
            }
            boolean zIsChecked = fVar.f15747r.isChecked();
            LogTagBuildersKt.info(this, "change space to home only : " + zIsChecked);
            getApplicationContext().getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit().putString(HoneySpaceConstants.CURRENT_SPACE_NAME_PREFERENCE_KEY, zIsChecked ? HoneySpaceConstants.DEFAULT_HOME_ONLY_SPACE_NAME : HoneySpaceConstants.DEFAULT_ONE_UI_HOME_SPACE_NAME).apply();
            setResult(-1);
            finish();
        }
    }

    @Override // androidx.appcompat.app.a, androidx.activity.i, android.app.Activity, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        k.m(configuration, "newConfig");
        if (this.f4790s == null) {
            this.f4790s = new Bundle();
        }
        Bundle bundle = this.f4790s;
        if (bundle != null) {
            onSaveInstanceState(bundle);
        }
        super.onConfigurationChanged(configuration);
        this.f4785n = f.a(getLayoutInflater());
        l();
        f fVar = this.f4785n;
        if (fVar == null) {
            k.Z("binding");
            throw null;
        }
        setContentView(fVar.f15730a);
        f fVar2 = this.f4785n;
        if (fVar2 != null) {
            o(fVar2.f15747r.isChecked());
        } else {
            k.Z("binding");
            throw null;
        }
    }

    @Override // q4.i, androidx.fragment.app.d0, androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (this.f4790s != null) {
            this.f4790s = bundle;
        }
        this.f4785n = f.a(getLayoutInflater());
        l();
        f fVar = this.f4785n;
        if (fVar == null) {
            k.Z("binding");
            throw null;
        }
        setContentView(fVar.f15730a);
        f fVar2 = this.f4785n;
        if (fVar2 != null) {
            o(fVar2.f15747r.isChecked());
        } else {
            k.Z("binding");
            throw null;
        }
    }

    @Override // androidx.activity.i, n0.m, android.app.Activity
    public final void onSaveInstanceState(Bundle bundle) {
        k.m(bundle, "outState");
        super.onSaveInstanceState(bundle);
        f fVar = this.f4785n;
        if (fVar != null) {
            bundle.putInt("SelectedMode", !fVar.f15740k.isChecked() ? 1 : 0);
        } else {
            k.Z("binding");
            throw null;
        }
    }

    @Override // android.app.Activity, android.view.Window.Callback
    public final void onWindowFocusChanged(boolean z2) {
        f fVar = this.f4785n;
        if (fVar == null) {
            k.Z("binding");
            throw null;
        }
        o(fVar.f15747r.isChecked());
        super.onWindowFocusChanged(z2);
    }
}
