package com.samsung.app.honeyspace.edge.cocktailsettings.fragment;

import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.res.Configuration;
import android.net.Uri;
import android.os.Bundle;
import android.os.Handler;
import android.os.Looper;
import android.text.TextUtils;
import android.util.Log;
import androidx.fragment.app.d0;
import androidx.preference.DropDownPreference;
import androidx.preference.Preference;
import androidx.preference.PreferenceCategory;
import androidx.preference.PreferenceFragmentCompat;
import androidx.preference.b;
import androidx.recyclerview.widget.RecyclerView;
import com.android.systemui.plugins.subscreen.PluginSubScreen;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.transition.data.AppTransitionParams;
import com.samsung.app.honeyspace.edge.cocktailsettings.CheckUpdate;
import com.samsung.app.honeyspace.edge.cocktailsettings.EdgePanels;
import com.samsung.app.honeyspace.edge.cocktailsettings.HandleSettings;
import com.samsung.app.honeyspace.edge.cocktailsettings.widget.RelativeLinkPreference;
import com.samsung.app.honeyspace.edge.common.logging.SALoggingId;
import com.sec.android.app.launcher.R;
import gi.k;
import hi.a;
import java.util.ArrayList;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import n0.f;
import s2.j;
import tk.c;

/* JADX INFO: loaded from: classes2.dex */
public class EdgeScreenSettingsMainFragment extends PreferenceFragmentCompat implements j {
    public static final /* synthetic */ int S = 0;
    public Preference A;
    public DropDownPreference B;
    public Preference C;
    public boolean D;
    public String E;
    public String F;
    public String G;
    public String H;
    public String I;
    public String J;
    public String K;
    public String L;
    public int P;
    public Handler Q;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public Context f7938x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public c f7939y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public Preference f7940z;
    public int M = 0;
    public boolean N = false;
    public String O = null;
    public final ExecutorService R = Executors.newSingleThreadExecutor();

    @Override // s2.j
    public final boolean d(Preference preference) {
        Intent intent;
        String str = preference.f2984s;
        if (this.H.equals(str)) {
            intent = new Intent(getContext(), (Class<?>) CheckUpdate.class);
            k.O(this.f7938x, SALoggingId.EdgeScreenSettings.SCREEN_ID, SALoggingId.EdgeScreenSettings.ABOUT_EDGE_SCREEN_ENTER);
        } else if (this.E.equals(str)) {
            intent = new Intent(getContext(), (Class<?>) EdgePanels.class);
        } else if (this.F.equals(str)) {
            intent = new Intent(getContext(), (Class<?>) HandleSettings.class);
            intent.putExtra("FromPanel", this.N);
            intent.addFlags(268435456);
            intent.addFlags(AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);
        } else {
            if (this.I.equals(str) && getActivity() != null) {
                d0 activity = getActivity();
                Context context = this.f7938x;
                Intent intent2 = new Intent("android.intent.action.VIEW", Uri.parse("voc://view/contactUs"));
                intent2.putExtra(ParserConstants.ATTR_PACKAGE_NAME, "com.samsung.android.app.cocktailbarservice");
                intent2.putExtra("appId", "aaf6u9dhn8");
                intent2.putExtra("appName", context.getResources().getString(R.string.settings_edge_panels));
                intent2.putExtra("feedbackType", "ask");
                a.t0(activity, intent2, PluginSubScreen.BIOMETRIC_TYPE_FACE);
                k.O(this.f7938x, SALoggingId.EdgeScreenSettings.SCREEN_ID, SALoggingId.EdgeScreenSettings.OPTIONS_CONTACT_US);
            }
            intent = null;
        }
        if (intent == null) {
            return true;
        }
        try {
            startActivity(intent);
            return true;
        } catch (ActivityNotFoundException e3) {
            e3.printStackTrace();
            return true;
        }
    }

    @Override // androidx.preference.PreferenceFragmentCompat
    public final void l(String str) {
    }

    public final void o(String str) {
        RecyclerView recyclerView = this.f3025i;
        if (recyclerView == null || recyclerView.getAdapter() == null || TextUtils.isEmpty(str)) {
            return;
        }
        int iD = ((b) this.f3025i.getAdapter()).d(str);
        if (iD >= 0) {
            this.f3025i.smoothScrollToPosition(iD);
        }
        this.Q.postDelayed(new t2.a(this, str, iD, 3), 600L);
    }

    @Override // androidx.fragment.app.Fragment
    public final void onAttach(Context context) {
        super.onAttach(context);
        this.f7938x = context;
    }

    @Override // androidx.preference.PreferenceFragmentCompat, androidx.fragment.app.Fragment, android.content.ComponentCallbacks
    public final void onConfigurationChanged(Configuration configuration) {
        super.onConfigurationChanged(configuration);
        int i6 = this.M;
        int i10 = configuration.orientation;
        if (i6 != i10) {
            this.M = i10;
        }
    }

    @Override // androidx.preference.PreferenceFragmentCompat, androidx.fragment.app.Fragment
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        this.Q = new Handler(Looper.getMainLooper());
        this.f7939y = new c(this.f7938x);
        Bundle arguments = getArguments();
        if (arguments != null) {
            this.N = arguments.getBoolean("FromPanel");
            this.O = arguments.getString("from_class");
        }
        k(R.xml.edge_screen_setting_main_preference);
        this.E = getString(R.string.pref_key_panels);
        this.F = getString(R.string.pref_key_handle);
        this.G = getString(R.string.pref_key_show_on);
        this.H = getString(R.string.prefs_key_about_page);
        this.I = getString(R.string.prefs_key_contact_us);
        this.K = getString(R.string.prefs_relative_link);
        this.L = getString(R.string.prefs_relative_link_category);
        this.J = getString(R.string.prefs_about_page_category);
    }

    @Override // androidx.fragment.app.Fragment
    public final void onDestroy() {
        c cVar = this.f7939y;
        if (cVar != null) {
            cVar.a();
            this.f7939y.m();
        }
        this.R.shutdownNow();
        super.onDestroy();
    }

    @Override // androidx.fragment.app.Fragment
    public final void onDetach() {
        this.f7938x = null;
        super.onDetach();
    }

    @Override // androidx.fragment.app.Fragment
    public final void onPause() {
        super.onPause();
    }

    @Override // androidx.fragment.app.Fragment
    public final void onResume() {
        super.onResume();
        boolean z2 = true;
        this.D = zn.a.I(this.f7938x) && a.g0(this.f7938x);
        Preference preferenceB = b(this.E);
        this.f7940z = preferenceB;
        if (preferenceB != null) {
            preferenceB.f2977l = this;
            preferenceB.F(3);
            p();
        }
        Preference preferenceB2 = b(this.F);
        this.A = preferenceB2;
        if (preferenceB2 != null) {
            preferenceB2.f2977l = this;
            if (preferenceB2 != null) {
                preferenceB2.H(this.D);
            }
        }
        this.P = k9.c.G(this.f7938x);
        DropDownPreference dropDownPreference = (DropDownPreference) b(this.G);
        this.B = dropDownPreference;
        if (dropDownPreference != null) {
            if (!xj.a.f25729o || xj.a.f25725k) {
                this.f3024h.f21922g.c0(dropDownPreference);
            } else {
                ArrayList arrayList = new ArrayList();
                ArrayList arrayList2 = new ArrayList();
                arrayList.add(getString(R.string.settings_main_and_cover_screens));
                arrayList.add(getString(R.string.settings_main_screen));
                arrayList.add(getString(R.string.settings_cover_screen));
                arrayList2.add(Integer.toString(0));
                arrayList2.add(Integer.toString(1));
                arrayList2.add(Integer.toString(2));
                CharSequence[] charSequenceArr = (CharSequence[]) arrayList.toArray(new CharSequence[arrayList.size()]);
                CharSequence[] charSequenceArr2 = (CharSequence[]) arrayList2.toArray(new CharSequence[arrayList.size()]);
                this.B.b0(charSequenceArr);
                DropDownPreference dropDownPreference2 = this.B;
                dropDownPreference2.f2948k0 = charSequenceArr2;
                dropDownPreference2.G(getResources().getColor(R.color.settings_edit_btn_color));
                this.B.f2976k = new f(15, this);
                q();
            }
        }
        try {
            PackageInfo packageInfo = this.f7938x.getPackageManager().getPackageInfo("com.samsung.android.voc", 1);
            if (packageInfo.versionCode < 170001000) {
                Log.e("Edge.PackageUtils", "com.samsung.android.voc version = " + packageInfo.versionCode);
                z2 = false;
            }
        } catch (PackageManager.NameNotFoundException e3) {
            Log.e("Edge.PackageUtils", e3.getMessage(), e3);
        }
        Preference preferenceB3 = b(this.H);
        this.C = preferenceB3;
        if (preferenceB3 != null) {
            preferenceB3.f2977l = this;
            if (!z2) {
                preferenceB3.F(12);
            }
        }
        Preference preferenceB4 = b(this.I);
        if (preferenceB4 != null) {
            preferenceB4.f2977l = this;
            PreferenceCategory preferenceCategory = (PreferenceCategory) b(this.J);
            if (!z2 && preferenceCategory != null) {
                preferenceCategory.c0(preferenceB4);
            }
        }
        RelativeLinkPreference relativeLinkPreference = (RelativeLinkPreference) b(this.K);
        Preference preferenceB5 = b(this.L);
        if (!xj.a.f25720f && relativeLinkPreference != null && preferenceB5 != null) {
            this.f3024h.f21922g.c0(preferenceB5);
        }
        if (this.N && !TextUtils.isEmpty(this.O) && a.Q0(hk.a.a(this.f7938x).f13843a)) {
            if ("EdgePanels".equals(this.O)) {
                o(this.E);
            } else if ("HandleSettings".equals(this.O)) {
                o(this.F);
            }
            this.O = null;
        }
        Log.i("Edge.EdgeScreenSettingsMainFragment", "requestCheckUpdateDependsOnRegion");
        boolean z3 = xj.a.f25716b;
        ExecutorService executorService = this.R;
        if (!z3) {
            executorService.execute(new com.honeyspace.ui.common.widget.a(26, this));
            return;
        }
        if (this.f7939y.b() || !this.f7939y.f()) {
            if (this.f7939y.b()) {
                Log.i("Edge.EdgeScreenSettingsMainFragment", "Already got agreement for data cost");
                executorService.execute(new com.honeyspace.ui.common.widget.a(26, this));
                return;
            }
            return;
        }
        AlertDialog alertDialogZ = k9.c.z(getContext(), new w6.f(10, this));
        if (alertDialogZ == null || alertDialogZ.isShowing()) {
            return;
        }
        alertDialogZ.show();
    }

    public final void p() {
        Preference preference = this.f7940z;
        if (preference == null) {
            return;
        }
        if (!this.D) {
            preference.Q("");
            this.f7940z.H(false);
            return;
        }
        tm.a.k0(this.f7938x);
        ArrayList arrayListI = tm.a.I(this.f7938x, 2);
        int size = arrayListI.size();
        StringBuilder sb2 = new StringBuilder();
        if (size == 0) {
            sb2.append("");
        } else if (size == 1) {
            sb2.append(((yj.b) arrayListI.get(0)).f26156n);
        } else if (size != 2) {
            sb2.append(getResources().getString(R.string.settings_edge_panels_summary_for_more_panels, ((yj.b) arrayListI.get(0)).f26156n, ((yj.b) arrayListI.get(1)).f26156n, Integer.valueOf(size - 2)));
        } else {
            sb2.append(getResources().getString(R.string.settings_edge_panels_summary_for_two_panels, ((yj.b) arrayListI.get(0)).f26156n, ((yj.b) arrayListI.get(1)).f26156n));
        }
        this.f7940z.Q(sb2.toString());
        this.f7940z.G(getResources().getColor(R.color.settings_edit_btn_color));
        this.f7940z.H(true);
    }

    public final void q() {
        DropDownPreference dropDownPreference = this.B;
        if (dropDownPreference == null) {
            return;
        }
        if (!xj.a.f25729o || xj.a.f25725k) {
            this.f3024h.f21922g.c0(dropDownPreference);
            return;
        }
        if (!this.D) {
            dropDownPreference.Q("");
            this.B.H(false);
            return;
        }
        dropDownPreference.c0(this.P);
        int i6 = this.P;
        if (i6 == 0) {
            this.B.Q(getString(R.string.settings_main_and_cover_screens));
        } else if (i6 == 1) {
            this.B.Q(getString(R.string.settings_main_screen));
        } else {
            this.B.Q(getString(R.string.settings_cover_screen));
        }
        this.B.G(getResources().getColor(R.color.settings_edit_btn_color));
        this.B.H(true);
    }
}
