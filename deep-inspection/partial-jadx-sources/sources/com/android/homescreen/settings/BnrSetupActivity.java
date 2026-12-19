package com.android.homescreen.settings;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Resources;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RadioButton;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.android.homescreen.settings.BnrSetupActivity;
import com.honeyspace.common.Rune;
import com.honeyspace.common.constants.HoneySpaceConstants;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.di.SingletonEntryPoint;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.ui.window.WindowBounds;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.common.utils.ContextExtensionKt;
import com.honeyspace.common.utils.HoneySpaceUtility;
import com.honeyspace.ui.common.ModelFeature;
import com.sec.android.app.launcher.R;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.AndroidEntryPoint;
import f.o;
import gi.k;
import i7.a;
import i7.b;
import javax.inject.Inject;
import mm.j;
import q4.l;
import q4.s;

/* JADX INFO: loaded from: classes.dex */
@AndroidEntryPoint
public final class BnrSetupActivity extends s implements LogTag {
    public static final /* synthetic */ int A = 0;

    @Inject
    public HoneyGeneratedComponentManager<HoneySpaceComponent> generatedComponentManager;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f4764m = "BnrSetupActivity";

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final j f4765n = k.G(new l(this));

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public RadioButton f4766o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public RadioButton f4767p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public RelativeLayout f4768q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public LinearLayout f4769r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public LinearLayout f4770s;

    @Inject
    public SALogging saLogging;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public TextView f4771t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public TextView f4772u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public TextView f4773v;
    public TextView w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f4774x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public ImageView f4775y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public ImageView f4776z;

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return this.f4764m;
    }

    public final int h(String str, boolean z2) {
        int width;
        Resources resources = getResources();
        RelativeLayout relativeLayout = this.f4768q;
        if (relativeLayout == null) {
            k.Z("rootLayout");
            throw null;
        }
        int width2 = relativeLayout.getWidth();
        RelativeLayout relativeLayout2 = this.f4768q;
        if (relativeLayout2 == null) {
            k.Z("rootLayout");
            throw null;
        }
        LogTagBuildersKt.info(this, "getValueByFractionName width = " + width2 + ", height = " + relativeLayout2.getHeight());
        int identifier = resources.getIdentifier(str, "fraction", getPackageName());
        RelativeLayout relativeLayout3 = this.f4768q;
        if (z2) {
            if (relativeLayout3 == null) {
                k.Z("rootLayout");
                throw null;
            }
            width = relativeLayout3.getHeight();
        } else {
            if (relativeLayout3 == null) {
                k.Z("rootLayout");
                throw null;
            }
            width = relativeLayout3.getWidth();
        }
        return (int) resources.getFraction(identifier, width, 1);
    }

    public final int i(String str, boolean z2) {
        Resources resources = getResources();
        LogTagBuildersKt.info(this, "getValueByFractionNameTablet width = " + j().getWidth() + ", height = " + j().getHeight());
        int identifier = resources.getIdentifier(str, "fraction", getPackageName());
        WindowBounds windowBoundsJ = j();
        return (int) resources.getFraction(identifier, z2 ? windowBoundsJ.getHeight() : windowBoundsJ.getWidth(), 1);
    }

    public final WindowBounds j() {
        Context applicationContext = getApplicationContext();
        k.l(applicationContext, "applicationContext");
        HoneySpaceUtility honeySpaceUtility = ((SingletonEntryPoint) EntryPoints.get(ContextExtensionKt.getHomeAppContext(applicationContext), SingletonEntryPoint.class)).getHoneySpaceUtility();
        Context applicationContext2 = getApplicationContext();
        k.l(applicationContext2, "applicationContext");
        return honeySpaceUtility.getWindowBound(applicationContext2);
    }

    public final boolean k() {
        return Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME() && 5 != getResources().getConfiguration().semDisplayDeviceType;
    }

    public final void l(boolean z2) {
        RadioButton radioButton = this.f4766o;
        if (radioButton == null) {
            k.Z("homeAppsRadioButton");
            throw null;
        }
        radioButton.setChecked(!z2);
        RadioButton radioButton2 = this.f4767p;
        if (radioButton2 == null) {
            k.Z("homeOnlyRadioButton");
            throw null;
        }
        radioButton2.setChecked(z2);
        this.f4774x = z2;
        LogTagBuildersKt.info(this, "performOnClick : " + z2);
        SALogging sALogging = this.saLogging;
        if (sALogging == null) {
            k.Z("saLogging");
            throw null;
        }
        Context applicationContext = getApplicationContext();
        k.l(applicationContext, "applicationContext");
        SALogging.insertEventLog$default(sALogging, applicationContext, SALogging.Constants.Screen.SETTINGS_LAYOUT, this.f4774x ? SALogging.Constants.Event.SUW_HOME_SCREEN_LAYOUT_HOMEONLY : SALogging.Constants.Event.SUW_HOME_SCREEN_LAYOUT_HOMEANDAPPS, 0L, null, null, 56, null);
    }

    @Override // dm.b, androidx.fragment.app.d0, androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        LinearLayout linearLayout;
        Button button;
        LinearLayout linearLayout2;
        Button button2;
        super.onCreate(bundle);
        ModelFeature.Companion companion = ModelFeature.Companion;
        if (companion.isTabletModel()) {
            this.f9098h.setHeaderText(R.string.suw_bnr_setup_title_tablet);
        } else {
            this.f9098h.setHeaderText(R.string.suw_bnr_setup_title_phone);
        }
        this.f9098h.setIcon(getResources().getDrawable(R.drawable.suw_homescreen_icon, null));
        this.f9098h.getHeaderTextView();
        if (k()) {
            setContentView(R.layout.bnr_setup_layout_main_display);
        } else if (companion.isTabletModel()) {
            setContentView(R.layout.bnr_setup_layout_tablet);
        } else {
            setContentView(R.layout.bnr_setup_layout);
        }
        View viewFindViewById = findViewById(R.id.contents);
        k.l(viewFindViewById, "findViewById(R.id.contents)");
        this.f4768q = (RelativeLayout) viewFindViewById;
        View viewFindViewById2 = findViewById(R.id.suw_bnr_setup_description);
        k.l(viewFindViewById2, "findViewById(R.id.suw_bnr_setup_description)");
        this.f4773v = (TextView) viewFindViewById2;
        View viewFindViewById3 = findViewById(R.id.home_apps);
        k.l(viewFindViewById3, "findViewById(R.id.home_apps)");
        this.f4770s = (LinearLayout) viewFindViewById3;
        View viewFindViewById4 = findViewById(R.id.home_screen_only);
        k.l(viewFindViewById4, "findViewById(R.id.home_screen_only)");
        this.f4769r = (LinearLayout) viewFindViewById4;
        View viewFindViewById5 = findViewById(R.id.mode_home_apps_radio);
        k.l(viewFindViewById5, "findViewById(R.id.mode_home_apps_radio)");
        this.f4766o = (RadioButton) viewFindViewById5;
        View viewFindViewById6 = findViewById(R.id.mode_home_only_radio);
        k.l(viewFindViewById6, "findViewById(R.id.mode_home_only_radio)");
        this.f4767p = (RadioButton) viewFindViewById6;
        View viewFindViewById7 = findViewById(R.id.suw_home_only_text);
        k.l(viewFindViewById7, "findViewById(R.id.suw_home_only_text)");
        this.f4772u = (TextView) viewFindViewById7;
        View viewFindViewById8 = findViewById(R.id.suw_home_apps_text);
        k.l(viewFindViewById8, "findViewById(R.id.suw_home_apps_text)");
        this.f4771t = (TextView) viewFindViewById8;
        this.f4774x = ((HoneySpaceInfo) this.f4765n.getValue()).isHomeOnlySpace();
        View viewFindViewById9 = findViewById(R.id.home_apps_preview_image);
        k.l(viewFindViewById9, "findViewById(R.id.home_apps_preview_image)");
        this.f4775y = (ImageView) viewFindViewById9;
        View viewFindViewById10 = findViewById(R.id.home_only_preview_image);
        k.l(viewFindViewById10, "findViewById(R.id.home_only_preview_image)");
        this.f4776z = (ImageView) viewFindViewById10;
        LogTagBuildersKt.info(this, "homeOnlyMode : " + this.f4774x);
        final int i6 = 2;
        if (k()) {
            View viewFindViewById11 = findViewById(R.id.suw_bnr_home_screen_only_setup_description);
            k.l(viewFindViewById11, "findViewById(R.id.suw_bn…n_only_setup_description)");
            this.w = (TextView) viewFindViewById11;
            if (getResources().getConfiguration().orientation == 2) {
                TextView textView = this.w;
                if (textView == null) {
                    k.Z("homeOnlyDescText");
                    throw null;
                }
                textView.setVisibility(8);
            }
        }
        final int i10 = 0;
        final int i11 = 1;
        if (companion.isTabletModel()) {
            Context applicationContext = getApplicationContext();
            k.l(applicationContext, "applicationContext");
            if ((applicationContext.getResources().getConfiguration().uiMode & 48) == 32) {
                ImageView imageView = this.f4775y;
                if (imageView == null) {
                    k.Z("homeAppsImagePreview");
                    throw null;
                }
                imageView.setImageDrawable(getResources().getDrawable(R.drawable.suw_tab_dark_home_settings_home_apps_preview_image));
                ImageView imageView2 = this.f4776z;
                if (imageView2 == null) {
                    k.Z("homeOnlyImagePreview");
                    throw null;
                }
                imageView2.setImageDrawable(getResources().getDrawable(R.drawable.suw_tab_dark_home_settings_home_only_preview_image));
            } else {
                ImageView imageView3 = this.f4775y;
                if (imageView3 == null) {
                    k.Z("homeAppsImagePreview");
                    throw null;
                }
                imageView3.setImageDrawable(getResources().getDrawable(R.drawable.suw_tab_home_settings_home_apps_preview_image));
                ImageView imageView4 = this.f4776z;
                if (imageView4 == null) {
                    k.Z("homeOnlyImagePreview");
                    throw null;
                }
                imageView4.setImageDrawable(getResources().getDrawable(R.drawable.suw_tab_home_settings_home_only_preview_image));
            }
        }
        RadioButton radioButton = this.f4766o;
        if (radioButton == null) {
            k.Z("homeAppsRadioButton");
            throw null;
        }
        radioButton.setChecked(!this.f4774x);
        RadioButton radioButton2 = this.f4767p;
        if (radioButton2 == null) {
            k.Z("homeOnlyRadioButton");
            throw null;
        }
        radioButton2.setChecked(this.f4774x);
        LinearLayout linearLayout3 = this.f4770s;
        if (linearLayout3 == null) {
            k.Z("homeAppsLayout");
            throw null;
        }
        linearLayout3.setOnClickListener(new View.OnClickListener(this) { // from class: q4.k

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ BnrSetupActivity f20545h;

            {
                this.f20545h = this;
            }

            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                int i12 = i11;
                BnrSetupActivity bnrSetupActivity = this.f20545h;
                switch (i12) {
                    case 0:
                        int i13 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        SALogging sALogging = bnrSetupActivity.saLogging;
                        if (sALogging == null) {
                            gi.k.Z("saLogging");
                            throw null;
                        }
                        Context applicationContext2 = bnrSetupActivity.getApplicationContext();
                        gi.k.l(applicationContext2, "applicationContext");
                        SALogging.insertEventLog$default(sALogging, applicationContext2, SALogging.Constants.Screen.SETTINGS_LAYOUT, SALogging.Constants.Event.SUW_HOME_SCREEN_LAYOUT_APPLY, 0L, bnrSetupActivity.f4774x ? "2" : "1", null, 40, null);
                        boolean z2 = bnrSetupActivity.f4774x;
                        LogTagBuildersKt.info(bnrSetupActivity, "setHomeOnlySharedPreference : " + z2);
                        bnrSetupActivity.getApplicationContext().getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit().putBoolean(BnrUtils.IOS_HOME_MODE_KEY, z2).apply();
                        SharedPreferences.Editor editorEdit = bnrSetupActivity.getApplicationContext().getSharedPreferences(SALogging.HOME_SA_STATUS_SHARED_PREFS, 0).edit();
                        editorEdit.putInt(SALogging.Constants.Status.RESTORED_HOME_MODE, bnrSetupActivity.f4774x ? 2 : 1);
                        editorEdit.apply();
                        bnrSetupActivity.setResult(-1);
                        bnrSetupActivity.finish();
                        return;
                    case 1:
                        int i14 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        bnrSetupActivity.l(false);
                        return;
                    case 2:
                        int i15 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        bnrSetupActivity.l(true);
                        return;
                    case 3:
                        int i16 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        bnrSetupActivity.l(false);
                        return;
                    default:
                        int i17 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        bnrSetupActivity.l(true);
                        return;
                }
            }
        });
        LinearLayout linearLayout4 = this.f4769r;
        if (linearLayout4 == null) {
            k.Z("homeOnlyLayout");
            throw null;
        }
        linearLayout4.setOnClickListener(new View.OnClickListener(this) { // from class: q4.k

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ BnrSetupActivity f20545h;

            {
                this.f20545h = this;
            }

            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                int i12 = i6;
                BnrSetupActivity bnrSetupActivity = this.f20545h;
                switch (i12) {
                    case 0:
                        int i13 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        SALogging sALogging = bnrSetupActivity.saLogging;
                        if (sALogging == null) {
                            gi.k.Z("saLogging");
                            throw null;
                        }
                        Context applicationContext2 = bnrSetupActivity.getApplicationContext();
                        gi.k.l(applicationContext2, "applicationContext");
                        SALogging.insertEventLog$default(sALogging, applicationContext2, SALogging.Constants.Screen.SETTINGS_LAYOUT, SALogging.Constants.Event.SUW_HOME_SCREEN_LAYOUT_APPLY, 0L, bnrSetupActivity.f4774x ? "2" : "1", null, 40, null);
                        boolean z2 = bnrSetupActivity.f4774x;
                        LogTagBuildersKt.info(bnrSetupActivity, "setHomeOnlySharedPreference : " + z2);
                        bnrSetupActivity.getApplicationContext().getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit().putBoolean(BnrUtils.IOS_HOME_MODE_KEY, z2).apply();
                        SharedPreferences.Editor editorEdit = bnrSetupActivity.getApplicationContext().getSharedPreferences(SALogging.HOME_SA_STATUS_SHARED_PREFS, 0).edit();
                        editorEdit.putInt(SALogging.Constants.Status.RESTORED_HOME_MODE, bnrSetupActivity.f4774x ? 2 : 1);
                        editorEdit.apply();
                        bnrSetupActivity.setResult(-1);
                        bnrSetupActivity.finish();
                        return;
                    case 1:
                        int i14 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        bnrSetupActivity.l(false);
                        return;
                    case 2:
                        int i15 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        bnrSetupActivity.l(true);
                        return;
                    case 3:
                        int i16 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        bnrSetupActivity.l(false);
                        return;
                    default:
                        int i17 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        bnrSetupActivity.l(true);
                        return;
                }
            }
        });
        RadioButton radioButton3 = this.f4766o;
        if (radioButton3 == null) {
            k.Z("homeAppsRadioButton");
            throw null;
        }
        final int i12 = 3;
        radioButton3.setOnClickListener(new View.OnClickListener(this) { // from class: q4.k

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ BnrSetupActivity f20545h;

            {
                this.f20545h = this;
            }

            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                int i13 = i12;
                BnrSetupActivity bnrSetupActivity = this.f20545h;
                switch (i13) {
                    case 0:
                        int i14 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        SALogging sALogging = bnrSetupActivity.saLogging;
                        if (sALogging == null) {
                            gi.k.Z("saLogging");
                            throw null;
                        }
                        Context applicationContext2 = bnrSetupActivity.getApplicationContext();
                        gi.k.l(applicationContext2, "applicationContext");
                        SALogging.insertEventLog$default(sALogging, applicationContext2, SALogging.Constants.Screen.SETTINGS_LAYOUT, SALogging.Constants.Event.SUW_HOME_SCREEN_LAYOUT_APPLY, 0L, bnrSetupActivity.f4774x ? "2" : "1", null, 40, null);
                        boolean z2 = bnrSetupActivity.f4774x;
                        LogTagBuildersKt.info(bnrSetupActivity, "setHomeOnlySharedPreference : " + z2);
                        bnrSetupActivity.getApplicationContext().getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit().putBoolean(BnrUtils.IOS_HOME_MODE_KEY, z2).apply();
                        SharedPreferences.Editor editorEdit = bnrSetupActivity.getApplicationContext().getSharedPreferences(SALogging.HOME_SA_STATUS_SHARED_PREFS, 0).edit();
                        editorEdit.putInt(SALogging.Constants.Status.RESTORED_HOME_MODE, bnrSetupActivity.f4774x ? 2 : 1);
                        editorEdit.apply();
                        bnrSetupActivity.setResult(-1);
                        bnrSetupActivity.finish();
                        return;
                    case 1:
                        int i15 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        bnrSetupActivity.l(false);
                        return;
                    case 2:
                        int i16 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        bnrSetupActivity.l(true);
                        return;
                    case 3:
                        int i17 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        bnrSetupActivity.l(false);
                        return;
                    default:
                        int i18 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        bnrSetupActivity.l(true);
                        return;
                }
            }
        });
        RadioButton radioButton4 = this.f4767p;
        if (radioButton4 == null) {
            k.Z("homeOnlyRadioButton");
            throw null;
        }
        final int i13 = 4;
        radioButton4.setOnClickListener(new View.OnClickListener(this) { // from class: q4.k

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ BnrSetupActivity f20545h;

            {
                this.f20545h = this;
            }

            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                int i14 = i13;
                BnrSetupActivity bnrSetupActivity = this.f20545h;
                switch (i14) {
                    case 0:
                        int i15 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        SALogging sALogging = bnrSetupActivity.saLogging;
                        if (sALogging == null) {
                            gi.k.Z("saLogging");
                            throw null;
                        }
                        Context applicationContext2 = bnrSetupActivity.getApplicationContext();
                        gi.k.l(applicationContext2, "applicationContext");
                        SALogging.insertEventLog$default(sALogging, applicationContext2, SALogging.Constants.Screen.SETTINGS_LAYOUT, SALogging.Constants.Event.SUW_HOME_SCREEN_LAYOUT_APPLY, 0L, bnrSetupActivity.f4774x ? "2" : "1", null, 40, null);
                        boolean z2 = bnrSetupActivity.f4774x;
                        LogTagBuildersKt.info(bnrSetupActivity, "setHomeOnlySharedPreference : " + z2);
                        bnrSetupActivity.getApplicationContext().getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit().putBoolean(BnrUtils.IOS_HOME_MODE_KEY, z2).apply();
                        SharedPreferences.Editor editorEdit = bnrSetupActivity.getApplicationContext().getSharedPreferences(SALogging.HOME_SA_STATUS_SHARED_PREFS, 0).edit();
                        editorEdit.putInt(SALogging.Constants.Status.RESTORED_HOME_MODE, bnrSetupActivity.f4774x ? 2 : 1);
                        editorEdit.apply();
                        bnrSetupActivity.setResult(-1);
                        bnrSetupActivity.finish();
                        return;
                    case 1:
                        int i16 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        bnrSetupActivity.l(false);
                        return;
                    case 2:
                        int i17 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        bnrSetupActivity.l(true);
                        return;
                    case 3:
                        int i18 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        bnrSetupActivity.l(false);
                        return;
                    default:
                        int i19 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        bnrSetupActivity.l(true);
                        return;
                }
            }
        });
        View.OnClickListener onClickListener = new View.OnClickListener(this) { // from class: q4.k

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public final /* synthetic */ BnrSetupActivity f20545h;

            {
                this.f20545h = this;
            }

            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                int i14 = i10;
                BnrSetupActivity bnrSetupActivity = this.f20545h;
                switch (i14) {
                    case 0:
                        int i15 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        SALogging sALogging = bnrSetupActivity.saLogging;
                        if (sALogging == null) {
                            gi.k.Z("saLogging");
                            throw null;
                        }
                        Context applicationContext2 = bnrSetupActivity.getApplicationContext();
                        gi.k.l(applicationContext2, "applicationContext");
                        SALogging.insertEventLog$default(sALogging, applicationContext2, SALogging.Constants.Screen.SETTINGS_LAYOUT, SALogging.Constants.Event.SUW_HOME_SCREEN_LAYOUT_APPLY, 0L, bnrSetupActivity.f4774x ? "2" : "1", null, 40, null);
                        boolean z2 = bnrSetupActivity.f4774x;
                        LogTagBuildersKt.info(bnrSetupActivity, "setHomeOnlySharedPreference : " + z2);
                        bnrSetupActivity.getApplicationContext().getSharedPreferences(HoneySpaceConstants.HONEY_SHARED_PREFERENCES_KEY, 0).edit().putBoolean(BnrUtils.IOS_HOME_MODE_KEY, z2).apply();
                        SharedPreferences.Editor editorEdit = bnrSetupActivity.getApplicationContext().getSharedPreferences(SALogging.HOME_SA_STATUS_SHARED_PREFS, 0).edit();
                        editorEdit.putInt(SALogging.Constants.Status.RESTORED_HOME_MODE, bnrSetupActivity.f4774x ? 2 : 1);
                        editorEdit.apply();
                        bnrSetupActivity.setResult(-1);
                        bnrSetupActivity.finish();
                        return;
                    case 1:
                        int i16 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        bnrSetupActivity.l(false);
                        return;
                    case 2:
                        int i17 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        bnrSetupActivity.l(true);
                        return;
                    case 3:
                        int i18 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        bnrSetupActivity.l(false);
                        return;
                    default:
                        int i19 = BnrSetupActivity.A;
                        gi.k.m(bnrSetupActivity, "this$0");
                        bnrSetupActivity.l(true);
                        return;
                }
            }
        };
        b bVar = this.f9099i;
        dm.b bVar2 = this.f9097e;
        if (bVar == null) {
            this.f9099i = new b(bVar2.getString(R.string.button_next), onClickListener, 5);
        } else {
            bVar.f14103i = 0;
            o oVar = bVar.f14106l;
            if (oVar != null && (linearLayout2 = ((a) oVar.f10082h).f14089f) != null && (button2 = (Button) linearLayout2.findViewById(oVar.f10081e)) != null) {
                button2.setVisibility(0);
                ((a) oVar.f10082h).b();
            }
            b bVar3 = this.f9099i;
            bVar3.getClass();
            CharSequence text = bVar2.getText(R.string.button_next);
            bVar3.f14102h = text;
            o oVar2 = bVar3.f14106l;
            if (oVar2 != null && (linearLayout = ((a) oVar2.f10082h).f14089f) != null && (button = (Button) linearLayout.findViewById(oVar2.f10081e)) != null) {
                button.setText(text);
            }
            this.f9099i.f14105k = onClickListener;
        }
        ((a) this.f9098h.b(a.class)).l(this.f9099i);
    }

    @Override // dm.b, android.app.Activity, android.view.Window.Callback
    public final void onWindowFocusChanged(boolean z2) {
        int width;
        int i6;
        if (z2) {
            if (ModelFeature.Companion.isTabletModel()) {
                int i10 = i("suw_bnr_content_text_home_apps_mgl_ratio_tablet", false);
                int i11 = i("suw_bnr_content_text_home_apps_mgr_ratio_tablet", false);
                int i12 = i("suw_bnr_mode_home_apps_width_radio_tablet", false);
                int i13 = i("suw_bnr_content_text_home_apps_height_ratio", true);
                int i14 = i("suw_bnr_content_text_home_apps_text_height_ratio", true);
                int i15 = i("suw_bnr_mode_home_apps_mgr_radio_tablet", false);
                int i16 = i("suw_bnr_mode_home_only_mgt_radio_tablet", true);
                int i17 = i("suw_bnr_content_top_padding_ratio_main_display_tablet", true);
                int i18 = i("suw_bnr_mode_home_apps_mgt_radio_tablet", true);
                int i19 = i("suw_bnr_description_text_height_ratio", true);
                LinearLayout linearLayout = this.f4770s;
                if (linearLayout == null) {
                    k.Z("homeAppsLayout");
                    throw null;
                }
                ViewGroup.LayoutParams layoutParams = linearLayout.getLayoutParams();
                k.k(layoutParams, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
                LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) layoutParams;
                layoutParams2.leftMargin = i10;
                layoutParams2.rightMargin = i11;
                layoutParams2.height = i13;
                layoutParams2.topMargin = i18;
                LinearLayout linearLayout2 = this.f4770s;
                if (linearLayout2 == null) {
                    k.Z("homeAppsLayout");
                    throw null;
                }
                linearLayout2.setLayoutParams(layoutParams2);
                LinearLayout linearLayout3 = this.f4770s;
                if (linearLayout3 == null) {
                    k.Z("homeAppsLayout");
                    throw null;
                }
                linearLayout3.setPadding(0, i17, 0, i17);
                TextView textView = this.f4772u;
                if (textView == null) {
                    k.Z("homeAppsText");
                    throw null;
                }
                ViewGroup.LayoutParams layoutParams3 = textView.getLayoutParams();
                k.k(layoutParams3, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
                ((LinearLayout.LayoutParams) layoutParams3).height = i14;
                TextView textView2 = this.f4773v;
                if (textView2 == null) {
                    k.Z("descText");
                    throw null;
                }
                ViewGroup.LayoutParams layoutParams4 = textView2.getLayoutParams();
                k.k(layoutParams4, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
                ((LinearLayout.LayoutParams) layoutParams4).height = i19;
                LinearLayout linearLayout4 = this.f4769r;
                if (linearLayout4 == null) {
                    k.Z("homeOnlyLayout");
                    throw null;
                }
                ViewGroup.LayoutParams layoutParams5 = linearLayout4.getLayoutParams();
                k.k(layoutParams5, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
                LinearLayout.LayoutParams layoutParams6 = (LinearLayout.LayoutParams) layoutParams5;
                layoutParams6.leftMargin = i10;
                layoutParams6.rightMargin = i11;
                layoutParams6.topMargin = i16;
                layoutParams6.height = i13;
                LinearLayout linearLayout5 = this.f4769r;
                if (linearLayout5 == null) {
                    k.Z("homeOnlyLayout");
                    throw null;
                }
                linearLayout5.setPadding(0, i17, 0, i17);
                RadioButton radioButton = this.f4766o;
                if (radioButton == null) {
                    k.Z("homeAppsRadioButton");
                    throw null;
                }
                ViewGroup.LayoutParams layoutParams7 = radioButton.getLayoutParams();
                k.k(layoutParams7, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
                LinearLayout.LayoutParams layoutParams8 = (LinearLayout.LayoutParams) layoutParams7;
                layoutParams8.width = i12;
                layoutParams8.rightMargin = i15;
                RadioButton radioButton2 = this.f4767p;
                if (radioButton2 == null) {
                    k.Z("homeOnlyRadioButton");
                    throw null;
                }
                ViewGroup.LayoutParams layoutParams9 = radioButton2.getLayoutParams();
                k.k(layoutParams9, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
                LinearLayout.LayoutParams layoutParams10 = (LinearLayout.LayoutParams) layoutParams9;
                layoutParams10.width = i12;
                layoutParams10.rightMargin = i15;
                TextView textView3 = this.f4771t;
                if (textView3 == null) {
                    k.Z("homeOnlyText");
                    throw null;
                }
                ViewGroup.LayoutParams layoutParams11 = textView3.getLayoutParams();
                k.k(layoutParams11, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
                ((LinearLayout.LayoutParams) layoutParams11).height = i14;
            } else {
                int iH = k() ? h("suw_bnr_content_top_padding_ratio_main_display", true) : h("suw_bnr_content_top_padding_ratio", true);
                int iH2 = k() ? h("suw_bnr_text_top_padding_ratio_main_display", true) : h("suw_bnr_text_top_padding_ratio", true);
                if (k()) {
                    width = 0;
                } else {
                    RadioButton radioButton3 = this.f4767p;
                    if (radioButton3 == null) {
                        k.Z("homeOnlyRadioButton");
                        throw null;
                    }
                    width = radioButton3.getWidth();
                }
                int iH3 = h("suw_bnr_content_text_home_apps_width_ratio", false);
                int iH4 = h("suw_bnr_content_text_home_only_width_ratio", false);
                int iH5 = h("suw_bnr_content_left_padding_ratio", false);
                int iH6 = h("suw_bnr_content_right_padding_ratio", false);
                int iH7 = h("suw_bnr_content_gap_padding_ratio", false);
                int iH8 = h("suw_bnr_description_text_top_padding_ratio", true);
                int iH9 = h("suw_bnr_description_text_bottom_padding_ratio", true);
                if (k()) {
                    LinearLayout linearLayout6 = this.f4770s;
                    if (linearLayout6 == null) {
                        k.Z("homeAppsLayout");
                        throw null;
                    }
                    ViewGroup.LayoutParams layoutParams12 = linearLayout6.getLayoutParams();
                    k.k(layoutParams12, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
                    LinearLayout.LayoutParams layoutParams13 = (LinearLayout.LayoutParams) layoutParams12;
                    layoutParams13.width = iH3;
                    layoutParams13.topMargin = iH;
                    layoutParams13.rightMargin = iH7;
                    layoutParams13.leftMargin = iH5;
                    LinearLayout linearLayout7 = this.f4770s;
                    if (linearLayout7 == null) {
                        k.Z("homeAppsLayout");
                        throw null;
                    }
                    linearLayout7.setLayoutParams(layoutParams13);
                    LinearLayout linearLayout8 = this.f4769r;
                    if (linearLayout8 == null) {
                        k.Z("homeOnlyLayout");
                        throw null;
                    }
                    ViewGroup.LayoutParams layoutParams14 = linearLayout8.getLayoutParams();
                    k.k(layoutParams14, "null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams");
                    LinearLayout.LayoutParams layoutParams15 = (LinearLayout.LayoutParams) layoutParams14;
                    layoutParams15.width = iH4;
                    layoutParams15.topMargin = iH;
                    layoutParams15.rightMargin = iH6;
                    LinearLayout linearLayout9 = this.f4769r;
                    if (linearLayout9 == null) {
                        k.Z("homeOnlyLayout");
                        throw null;
                    }
                    linearLayout9.setLayoutParams(layoutParams15);
                    i6 = 0;
                } else {
                    LinearLayout linearLayout10 = this.f4769r;
                    if (linearLayout10 == null) {
                        k.Z("homeOnlyLayout");
                        throw null;
                    }
                    i6 = 0;
                    linearLayout10.setPadding(0, iH, 0, 0);
                    TextView textView4 = this.f4773v;
                    if (textView4 == null) {
                        k.Z("descText");
                        throw null;
                    }
                    textView4.setPadding(width, iH8, 0, iH9);
                }
                TextView textView5 = this.f4772u;
                if (textView5 == null) {
                    k.Z("homeAppsText");
                    throw null;
                }
                textView5.setPadding(width, iH2, i6, i6);
                TextView textView6 = this.f4771t;
                if (textView6 == null) {
                    k.Z("homeOnlyText");
                    throw null;
                }
                textView6.setPadding(width, iH2, i6, i6);
            }
        }
        super.onWindowFocusChanged(z2);
    }
}
