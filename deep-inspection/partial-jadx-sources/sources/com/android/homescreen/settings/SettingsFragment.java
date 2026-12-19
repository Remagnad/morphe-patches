package com.android.homescreen.settings;

import android.app.Activity;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.ActivityInfo;
import android.content.pm.PackageManager;
import android.content.pm.ResolveInfo;
import android.icu.number.NumberFormatter;
import android.os.Bundle;
import android.os.SemSystemProperties;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import androidx.fragment.app.d0;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.preference.b;
import androidx.recyclerview.widget.RecyclerView;
import androidx.recyclerview.widget.k1;
import androidx.recyclerview.widget.r;
import com.honeyspace.common.Rune;
import com.honeyspace.common.di.HoneyGeneratedComponentManager;
import com.honeyspace.common.di.HoneySpaceComponent;
import com.honeyspace.common.di.HoneySpaceInfo;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.CoverSyncHelper;
import com.honeyspace.sdk.ComponentConstants;
import com.honeyspace.sdk.GlobalSettingKeys;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.sdk.source.DeviceStatusSource;
import com.honeyspace.sdk.source.GlobalSettingsDataSource;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.sdk.source.entity.SettingsKey;
import com.honeyspace.transition.data.AppTransitionParams;
import com.sec.android.app.launcher.R;
import dagger.hilt.EntryPoints;
import dagger.hilt.android.AndroidEntryPoint;
import dn.n;
import gi.k;
import gl.q;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.Locale;
import javax.inject.Inject;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineDispatcher;
import mm.j;
import q4.a0;
import q4.a1;
import q4.b1;
import q4.l0;
import q4.m0;
import q4.q0;
import q4.r0;
import q4.s0;

/* JADX INFO: loaded from: classes.dex */
@AndroidEntryPoint
public final class SettingsFragment extends Hilt_SettingsFragment {
    public static final /* synthetic */ int T = 0;
    public HoneySpaceInfo E;
    public boolean F;
    public boolean G;
    public PreferenceDataSource I;
    public CoverSyncHelper J;
    public final j L;
    public final LinkedHashMap M;
    public final String[] N;
    public final String[] O;
    public final ArrayList P;
    public ImageView Q;
    public TextView R;
    public Locale S;

    @Inject
    public CommonSettingsDataSource commonSettingsDataSource;

    @Inject
    public DeviceStatusSource deviceStatusSource;

    @Inject
    public HoneyGeneratedComponentManager<HoneySpaceComponent> generatedComponentManager;

    @Inject
    public GlobalSettingsDataSource globalSettingsDataSource;

    @Inject
    public CoroutineDispatcher ioDispatcher;

    @Inject
    public SALogging saLogging;
    public final String C = "SettingsFragment";
    public final String D = "extra_enter_hide_apps";
    public final boolean H = Rune.Companion.getSUPPORT_FOLDABLE_COVER_HOME();
    public final j K = k.G(new r0(this));

    public SettingsFragment() {
        k.G(new s0(this, 0));
        this.L = k.G(new s0(this, 1));
        this.M = new LinkedHashMap();
        this.N = new String[]{"pref_category_basic_settings", "pref_category_additional_settings", "pref_category_about_home", "pref_home_screen_mode", "pref_home_screen_grid", "pref_apps_screen_grid", PreferenceDataSource.Constants.KEY_FOLDER_GRID, CommonSettingsDataSource.Constants.KEY_MEDIA_PAGE, CommonSettingsDataSource.Constants.KEY_DISCOVER_ENABLED, PreferenceDataSource.Constants.KEY_APPS_BUTTON_SETTING, CommonSettingsDataSource.Constants.KEY_APP_ICON_BADGES, CommonSettingsDataSource.Constants.KEY_ADD_ICON_TO_HOME, CommonSettingsDataSource.Constants.KEY_NOTIFICATION_PANEL_SETTING, CommonSettingsDataSource.Constants.KEY_QUICK_ACCESS_FINDER, CommonSettingsDataSource.Constants.KEY_SUPPORT_LANDSCAPE_MODE, CommonSettingsDataSource.Constants.KEY_LOCK_SCREEN_LAYOUT, "pref_hide_apps", "pref_contact_us", "pref_about_page", CommonSettingsDataSource.Constants.KEY_COVER_MAIN_SYNC};
        this.O = new String[]{"3X4", "4X4"};
        this.P = new ArrayList();
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:152:0x03d2 A[Catch: NameNotFoundException -> 0x03e9, TryCatch #0 {NameNotFoundException -> 0x03e9, blocks: (B:150:0x03c6, B:152:0x03d2, B:153:0x03df), top: B:482:0x03c6 }] */
    /* JADX WARN: Code duplicated, block: B:153:0x03df A[Catch: NameNotFoundException -> 0x03e9, TRY_LEAVE, TryCatch #0 {NameNotFoundException -> 0x03e9, blocks: (B:150:0x03c6, B:152:0x03d2, B:153:0x03df), top: B:482:0x03c6 }] */
    /* JADX WARN: Code duplicated, block: B:155:0x03e9  */
    /* JADX WARN: Code duplicated, block: B:157:0x03ec  */
    /* JADX WARN: Code duplicated, block: B:159:0x03f6  */
    /* JADX WARN: Code duplicated, block: B:294:0x0667  */
    /* JADX WARN: Code duplicated, block: B:296:0x066d  */
    /* JADX WARN: Code duplicated, block: B:298:0x0671  */
    /* JADX WARN: Code duplicated, block: B:300:0x0677  */
    /* JADX WARN: Code duplicated, block: B:301:0x0686  */
    /* JADX WARN: Code duplicated, block: B:304:0x068b  */
    /* JADX WARN: Code duplicated, block: B:306:0x0691  */
    /* JADX WARN: Code duplicated, block: B:307:0x06a0  */
    /* JADX WARN: Code duplicated, block: B:309:0x06a6  */
    /* JADX WARN: Code duplicated, block: B:311:0x06ab  */
    /* JADX WARN: Code duplicated, block: B:313:0x06b0  */
    /* JADX WARN: Code duplicated, block: B:315:0x06b4  */
    /* JADX WARN: Code duplicated, block: B:317:0x06ba  */
    /* JADX WARN: Code duplicated, block: B:318:0x06c9  */
    /* JADX WARN: Code duplicated, block: B:31:0x0065  */
    /* JADX WARN: Code duplicated, block: B:321:0x06ce  */
    /* JADX WARN: Code duplicated, block: B:323:0x06d4  */
    /* JADX WARN: Code duplicated, block: B:324:0x06e3  */
    /* JADX WARN: Code duplicated, block: B:328:0x06f6  */
    /* JADX WARN: Code duplicated, block: B:330:0x06fb  */
    /* JADX WARN: Code duplicated, block: B:384:0x07ed  */
    /* JADX WARN: Code duplicated, block: B:386:0x07f3  */
    /* JADX WARN: Code duplicated, block: B:388:0x07f7  */
    /* JADX WARN: Code duplicated, block: B:390:0x07fd  */
    /* JADX WARN: Code duplicated, block: B:391:0x080c  */
    /* JADX WARN: Code duplicated, block: B:394:0x0811  */
    /* JADX WARN: Code duplicated, block: B:396:0x0817  */
    /* JADX WARN: Code duplicated, block: B:397:0x0826  */
    /* JADX WARN: Code duplicated, block: B:399:0x082c  */
    /* JADX WARN: Code duplicated, block: B:401:0x0831  */
    /* JADX WARN: Code duplicated, block: B:403:0x0836  */
    /* JADX WARN: Code duplicated, block: B:405:0x083a  */
    /* JADX WARN: Code duplicated, block: B:407:0x0840  */
    /* JADX WARN: Code duplicated, block: B:408:0x084f  */
    /* JADX WARN: Code duplicated, block: B:411:0x0854  */
    /* JADX WARN: Code duplicated, block: B:413:0x085a  */
    /* JADX WARN: Code duplicated, block: B:414:0x0869  */
    /* JADX WARN: Code duplicated, block: B:418:0x087c  */
    /* JADX WARN: Code duplicated, block: B:420:0x0881  */
    /* JADX WARN: Code duplicated, block: B:478:0x0992  */
    /* JADX WARN: Code duplicated, block: B:482:0x03c6 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /*  JADX ERROR: JadxRuntimeException in pass: IfRegionVisitor
        jadx.core.utils.exceptions.JadxRuntimeException: Can't remove SSA var: r8v6 android.content.ComponentName, still in use, count: 2, list:
          (r8v6 android.content.ComponentName) from 0x03b8: INVOKE (r8v6 android.content.ComponentName) VIRTUAL call: android.content.ComponentName.getPackageName():java.lang.String A[MD:():java.lang.String (c), WRAPPED]
          (r8v6 android.content.ComponentName) from 0x03c4: PHI (r8 I:??) = (r8v3 android.content.ComponentName), (r8v6 android.content.ComponentName) binds: [B:148:0x03c3, B:486:0x03c4] A[DONT_GENERATE, DONT_INLINE]
        	at jadx.core.utils.InsnRemover.removeSsaVar(InsnRemover.java:164)
        	at jadx.core.utils.InsnRemover.unbindResult(InsnRemover.java:129)
        	at jadx.core.utils.InsnRemover.unbindInsn(InsnRemover.java:93)
        	at jadx.core.dex.visitors.regions.TernaryMod.makeTernaryInsn(TernaryMod.java:132)
        	at jadx.core.dex.visitors.regions.TernaryMod.processRegion(TernaryMod.java:67)
        	at jadx.core.dex.visitors.regions.TernaryMod.enterRegion(TernaryMod.java:50)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverseInternal(DepthRegionTraversal.java:96)
        	at jadx.core.dex.visitors.regions.DepthRegionTraversal.traverse(DepthRegionTraversal.java:27)
        	at jadx.core.dex.visitors.regions.TernaryMod.process(TernaryMod.java:36)
        	at jadx.core.dex.visitors.regions.IfRegionVisitor.process(IfRegionVisitor.java:44)
        	at jadx.core.dex.visitors.regions.IfRegionVisitor.visit(IfRegionVisitor.java:30)
        */
    public static final java.lang.Boolean q(final com.android.homescreen.settings.SettingsFragment r21, androidx.preference.Preference r22) {
        /*
            Method dump skipped, instruction units count: 2564
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: com.android.homescreen.settings.SettingsFragment.q(com.android.homescreen.settings.SettingsFragment, androidx.preference.Preference):java.lang.Boolean");
    }

    public static void u(SettingsFragment settingsFragment, ContextWrapper contextWrapper, String str, String str2, long j10, LinkedHashMap linkedHashMap, int i6) {
        if ((i6 & 8) != 0) {
            j10 = -1;
        }
        long j11 = j10;
        String str3 = (i6 & 16) != 0 ? "" : null;
        if ((i6 & 32) != 0) {
            linkedHashMap = new LinkedHashMap();
        }
        LinkedHashMap linkedHashMap2 = linkedHashMap;
        if (contextWrapper == null) {
            settingsFragment.getClass();
            return;
        }
        SALogging sALogging = settingsFragment.saLogging;
        if (sALogging != null) {
            sALogging.insertEventLog(contextWrapper, str, str2, j11, str3, linkedHashMap2);
        } else {
            k.Z("saLogging");
            throw null;
        }
    }

    public final String A(int i6) {
        Locale locale = this.S;
        if (locale == null) {
            k.Z("locale");
            throw null;
        }
        String string = NumberFormatter.withLocale(locale).format(Integer.valueOf(i6)).toString();
        k.l(string, "withLocale(locale).format(number).toString()");
        return string;
    }

    @Override // androidx.preference.PreferenceFragmentCompat
    public final void l(String str) {
    }

    @Override // androidx.preference.PreferenceFragmentCompat, androidx.fragment.app.Fragment
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager = this.generatedComponentManager;
        if (honeyGeneratedComponentManager == null) {
            k.Z("generatedComponentManager");
            throw null;
        }
        HoneySpaceInfo honeySpaceInfo = ((q) ((a0) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(honeyGeneratedComponentManager, 0, 1, null), a0.class))).f12337a;
        this.E = honeySpaceInfo;
        if (honeySpaceInfo == null) {
            k.Z("spaceInfo");
            throw null;
        }
        this.F = honeySpaceInfo.isHomeOnlySpace();
        HoneySpaceInfo honeySpaceInfo2 = this.E;
        if (honeySpaceInfo2 == null) {
            k.Z("spaceInfo");
            throw null;
        }
        this.G = honeySpaceInfo2.isEasySpace();
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager2 = this.generatedComponentManager;
        if (honeyGeneratedComponentManager2 == null) {
            k.Z("generatedComponentManager");
            throw null;
        }
        this.I = ((q) ((l0) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(honeyGeneratedComponentManager2, 0, 1, null), l0.class))).f12349d;
        HoneyGeneratedComponentManager<HoneySpaceComponent> honeyGeneratedComponentManager3 = this.generatedComponentManager;
        if (honeyGeneratedComponentManager3 == null) {
            k.Z("generatedComponentManager");
            throw null;
        }
        this.J = ((q) ((l0) EntryPoints.get(HoneyGeneratedComponentManager.DefaultImpls.generatedComponent$default(honeyGeneratedComponentManager3, 0, 1, null), l0.class))).getCoverSyncHelper();
        k(R.xml.settings_preferences);
        Locale locale = requireContext().getResources().getConfiguration().getLocales().get(0);
        k.l(locale, "requireContext().resourc…figuration.locales.get(0)");
        this.S = locale;
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new a1(this, null), 3, null);
    }

    /* JADX WARN: Code duplicated, block: B:55:0x0181  */
    /* JADX WARN: Code duplicated, block: B:62:0x0191  */
    @Override // androidx.preference.PreferenceFragmentCompat, androidx.fragment.app.Fragment
    public final View onCreateView(LayoutInflater layoutInflater, ViewGroup viewGroup, Bundle bundle) {
        boolean z2;
        boolean zD;
        ActivityInfo activityInfo;
        TextView textView;
        k.m(layoutInflater, "inflater");
        View viewOnCreateView = super.onCreateView(layoutInflater, viewGroup, bundle);
        if (this.G) {
            Object value = this.L.getValue();
            k.l(value, "<get-sharedPrefs>(...)");
            if (!((SharedPreferences) value).contains("home_setting_show_easy_mode_tips")) {
                String str = SemSystemProperties.get("ro.build.flavor");
                k.l(str, "get(\"ro.build.flavor\")");
                if (!(n.h0(str, "a10eu", false) && k.d("KDI", SemSystemProperties.getSalesCode()) && k.d("QDS", SemSystemProperties.get("ro.omc.multi_csc")))) {
                    ViewGroup viewGroup2 = (ViewGroup) viewOnCreateView;
                    View viewInflate = layoutInflater.inflate(R.layout.homescreen_settings_easy_mode_layout, viewGroup, false);
                    k.k(viewInflate, "null cannot be cast to non-null type android.widget.LinearLayout");
                    LinearLayout linearLayout = (LinearLayout) viewInflate;
                    viewGroup2.addView(linearLayout, 0);
                    View viewFindViewById = viewGroup2.findViewById(R.id.homesetting_easy_mode_summary);
                    k.l(viewFindViewById, "root.findViewById(R.id.h…etting_easy_mode_summary)");
                    this.Q = (ImageView) viewGroup2.findViewById(R.id.easy_mode_delete_button);
                    this.R = (TextView) viewGroup2.findViewById(R.id.easy_mode_setting_button);
                    x((TextView) viewFindViewById, R.dimen.home_settings_easy_mode_tips_button_text_size);
                    x(this.R, R.dimen.home_settings_easy_mode_tips_button_text_size);
                    Integer num = (Integer) s().get(new SettingsKey(SettingsKey.Type.SYSTEM, "show_button_background", SettingsKey.Data.INT, 0)).getValue();
                    if ((num == null || num.intValue() != 0) && (textView = this.R) != null) {
                        textView.setBackgroundResource(R.drawable.tw_text_action_btn_material_light);
                    }
                    ImageView imageView = this.Q;
                    if (imageView != null) {
                        imageView.setOnClickListener(new m0(viewGroup2, linearLayout, this));
                    }
                    TextView textView2 = this.R;
                    if (textView2 != null) {
                        ImageView imageView2 = this.Q;
                        if (imageView2 != null) {
                            imageView2.setColorFilter(textView2.getCurrentTextColor());
                        }
                        textView2.setOnClickListener(new m0(this, viewGroup2, linearLayout));
                    }
                }
            }
        }
        RecyclerView recyclerView = this.f3025i;
        if (recyclerView != null) {
            recyclerView.seslSetLastRoundedCorner(false);
            recyclerView.setItemAnimator(new r());
        }
        if (Rune.Companion.getHOME_SUPPORT_TASKBAR()) {
            Context contextRequireContext = requireContext();
            k.l(contextRequireContext, "requireContext()");
            String str2 = null;
            View viewInflate2 = getLayoutInflater().inflate(R.layout.relative_link_view, (ViewGroup) null);
            k.l(viewInflate2, "layoutInflater.inflate(R…relative_link_view, null)");
            Intent intent = new Intent();
            intent.setClassName("com.android.settings", "com.android.settings.Settings$TaskBarSettingsActivity");
            RelativeViewPreference relativeViewPreference = new RelativeViewPreference(contextRequireContext, viewInflate2, intent);
            relativeViewPreference.O(Integer.MAX_VALUE);
            this.f3024h.f21922g.X(relativeViewPreference);
            if (!this.G) {
                DeviceStatusSource deviceStatusSource = this.deviceStatusSource;
                if (deviceStatusSource == null) {
                    k.Z("deviceStatusSource");
                    throw null;
                }
                if (!DeviceStatusSource.DefaultImpls.isCoverState$default(deviceStatusSource, false, 1, null)) {
                    PackageManager packageManager = requireActivity().getPackageManager();
                    Intent intent2 = new Intent("android.intent.action.MAIN");
                    intent2.addCategory("android.intent.category.HOME");
                    ResolveInfo resolveInfoResolveActivity = packageManager.resolveActivity(intent2, AppTransitionParams.TransitionParams.FLAG_WIDGET);
                    if (resolveInfoResolveActivity == null || resolveInfoResolveActivity.activityInfo != null) {
                        if (resolveInfoResolveActivity != null && (activityInfo = resolveInfoResolveActivity.activityInfo) != null) {
                            str2 = activityInfo.packageName;
                        }
                        Context context = getContext();
                        if (context != null) {
                            zD = k.d(context.getPackageName(), str2);
                        } else {
                            zD = false;
                        }
                    } else {
                        zD = false;
                    }
                    z2 = zD && !w();
                }
            }
            relativeViewPreference.T(z2);
        }
        return viewOnCreateView;
    }

    @Override // androidx.fragment.app.Fragment
    public final void onResume() {
        Intent intent;
        String stringExtra;
        super.onResume();
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new b1(this, null), 3, null);
        d0 activity = getActivity();
        if (activity == null || (intent = activity.getIntent()) == null || (stringExtra = intent.getStringExtra(ComponentConstants.SETTINGS_FRAGMENT_ARGS_KEY)) == null) {
            return;
        }
        k1 adapter = this.f3025i.getAdapter();
        k.k(adapter, "null cannot be cast to non-null type androidx.preference.PreferenceGroup.PreferencePositionCallback");
        int iD = ((b) adapter).d(stringExtra);
        this.f3025i.scrollToPosition(iD);
        RecyclerView recyclerView = this.f3025i;
        k.l(recyclerView, "listView");
        BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(this), null, null, new q0(recyclerView, iD, this, null), 3, null);
    }

    public final CommonSettingsDataSource r() {
        CommonSettingsDataSource commonSettingsDataSource = this.commonSettingsDataSource;
        if (commonSettingsDataSource != null) {
            return commonSettingsDataSource;
        }
        k.Z("commonSettingsDataSource");
        throw null;
    }

    public final GlobalSettingsDataSource s() {
        GlobalSettingsDataSource globalSettingsDataSource = this.globalSettingsDataSource;
        if (globalSettingsDataSource != null) {
            return globalSettingsDataSource;
        }
        k.Z("globalSettingsDataSource");
        throw null;
    }

    public final CoroutineDispatcher t() {
        CoroutineDispatcher coroutineDispatcher = this.ioDispatcher;
        if (coroutineDispatcher != null) {
            return coroutineDispatcher;
        }
        k.Z("ioDispatcher");
        throw null;
    }

    public final boolean v() {
        Locale locale = this.S;
        if (locale != null) {
            String language = locale.getLanguage();
            return language.equals("ar") || language.equals("fa");
        }
        k.Z("locale");
        throw null;
    }

    public final boolean w() {
        Integer num = (Integer) s().get(GlobalSettingKeys.INSTANCE.getSYSTEM_SETTINGS_NEW_DEX()).getValue();
        return num != null && num.intValue() == 1;
    }

    public final void x(TextView textView, int i6) {
        if (textView != null) {
            float dimension = getResources().getDimension(R.dimen.home_settings_easy_mode_tips_button_text_size);
            float f10 = getResources().getConfiguration().fontScale;
            float f11 = dimension / f10;
            if (f10 > 1.3f) {
                textView.setTextSize(0, f11 * 1.3f);
            }
        }
    }

    public final Intent y() {
        Intent intent = new Intent();
        DeviceStatusSource deviceStatusSource = this.deviceStatusSource;
        if (deviceStatusSource == null) {
            k.Z("deviceStatusSource");
            throw null;
        }
        if (DeviceStatusSource.DefaultImpls.isCoverState$default(deviceStatusSource, false, 1, null)) {
            Bundle bundle = new Bundle();
            bundle.putString(ComponentConstants.SETTINGS_FRAGMENT_ARGS_KEY, "easy_mode");
            intent.putExtra(":settings:show_fragment_args", bundle);
            intent.setClassName("com.android.settings", "com.android.settings.Settings$DisplaySettingsActivity");
        } else {
            intent.setClassName("com.android.settings", "com.android.settings.Settings$EasyModeAppActivity");
        }
        return intent;
    }

    public final void z(Activity activity, Intent intent, int i6) {
        try {
            activity.startActivityForResult(intent, i6);
        } catch (ActivityNotFoundException unused) {
            Toast.makeText(activity, R.string.app_disabled, 0).show();
        } catch (SecurityException e3) {
            Toast.makeText(activity, R.string.app_disabled, 0).show();
            Log.e(this.C, "Launcher does not have the permission to launch " + intent + ". Make sure to create a MAIN intent-filter for the corresponding activity or use the exported attribute for this activity.", e3);
        }
    }
}
