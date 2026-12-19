package com.android.quickstep;

import android.content.Context;
import android.content.SharedPreferences;
import androidx.preference.Preference;
import androidx.preference.PreferenceCategory;
import androidx.preference.PreferenceFragmentCompat;
import androidx.preference.PreferenceScreen;
import androidx.preference.SwitchPreferenceCompat;
import com.honeyspace.common.utils.BnrUtils;
import com.honeyspace.sdk.source.PreferenceDataSource;
import com.honeyspace.ui.common.util.PackageUtils;
import com.sec.android.app.launcher.R;
import gi.k;
import mm.j;
import n0.f;
import q.a;
import s2.z;
import tf.d;
import x4.i;

/* JADX INFO: loaded from: classes.dex */
public final class RecentsSettingsFragment extends PreferenceFragmentCompat {
    public static final /* synthetic */ int A = 0;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public SwitchPreferenceCompat f4840x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public Preference f4841y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final j f4842z = k.G(a.C);

    /* JADX WARN: Code duplicated, block: B:47:0x00e7  */
    @Override // androidx.preference.PreferenceFragmentCompat
    public final void l(String str) {
        Boolean boolValueOf;
        boolean z2;
        PreferenceScreen preferenceScreen;
        n(R.xml.recents_settings_preferences, str);
        z zVar = this.f3024h;
        zVar.f21921f = BnrUtils.RECENTS_SHARED_PREF_KEY;
        zVar.f21918c = null;
        Preference preferenceB = b(PreferenceDataSource.Constants.KEY_SUGGESTED_APPS);
        k.j(preferenceB);
        this.f4840x = (SwitchPreferenceCompat) preferenceB;
        Preference preferenceB2 = b("pref_contact_us");
        k.j(preferenceB2);
        this.f4841y = preferenceB2;
        Context context = getContext();
        if (context != null) {
            o().a(context);
        }
        if (o().f25163e) {
            PreferenceScreen preferenceScreen2 = this.f3024h.f21922g;
            if (preferenceScreen2 != null) {
                SwitchPreferenceCompat switchPreferenceCompat = this.f4840x;
                if (switchPreferenceCompat == null) {
                    k.Z("prefSuggestedApps");
                    throw null;
                }
                preferenceScreen2.c0(switchPreferenceCompat);
            }
        } else {
            if (o().f25164h) {
                SwitchPreferenceCompat switchPreferenceCompat2 = this.f4840x;
                if (switchPreferenceCompat2 == null) {
                    k.Z("prefSuggestedApps");
                    throw null;
                }
                switchPreferenceCompat2.H(false);
            }
            SwitchPreferenceCompat switchPreferenceCompat3 = this.f4840x;
            if (switchPreferenceCompat3 == null) {
                k.Z("prefSuggestedApps");
                throw null;
            }
            z zVar2 = switchPreferenceCompat3.f2973h;
            SharedPreferences sharedPreferencesC = zVar2 != null ? zVar2.c() : null;
            if (sharedPreferencesC != null) {
                SwitchPreferenceCompat switchPreferenceCompat4 = this.f4840x;
                if (switchPreferenceCompat4 == null) {
                    k.Z("prefSuggestedApps");
                    throw null;
                }
                boolValueOf = Boolean.valueOf(sharedPreferencesC.getBoolean(switchPreferenceCompat4.f2984s, true));
            } else {
                boolValueOf = null;
            }
            Context contextRequireContext = requireContext();
            k.l(contextRequireContext, "requireContext()");
            k.j(boolValueOf);
            Object[] objArr = {Integer.valueOf(boolValueOf.booleanValue() ? 1 : 0)};
            d dVar = new d(contextRequireContext);
            tf.a aVar = new tf.a();
            aVar.f23049a = "Suggested apps setting";
            aVar.f23050b = objArr;
            d.a(dVar, aVar);
            SwitchPreferenceCompat switchPreferenceCompat5 = this.f4840x;
            if (switchPreferenceCompat5 == null) {
                k.Z("prefSuggestedApps");
                throw null;
            }
            switchPreferenceCompat5.X(boolValueOf.booleanValue());
            SwitchPreferenceCompat switchPreferenceCompat6 = this.f4840x;
            if (switchPreferenceCompat6 == null) {
                k.Z("prefSuggestedApps");
                throw null;
            }
            switchPreferenceCompat6.f2976k = new f(1, this);
        }
        Context context2 = getContext();
        if (context2 != null) {
            PackageUtils packageUtils = PackageUtils.INSTANCE;
            z2 = packageUtils.isAppEnabled(context2, "com.samsung.android.voc") && packageUtils.getVersionCode(context2, "com.samsung.android.voc") >= 170001000;
        }
        if (z2) {
            Preference preference = this.f4841y;
            if (preference != null) {
                preference.f2977l = new i(this, 0);
                return;
            } else {
                k.Z("prefContactUs");
                throw null;
            }
        }
        PreferenceCategory preferenceCategory = (PreferenceCategory) b("pref_category_recents_options_menu_contactus");
        if (preferenceCategory == null || (preferenceScreen = this.f3024h.f21922g) == null) {
            return;
        }
        preferenceScreen.c0(preferenceCategory);
    }

    public final x4.j o() {
        return (x4.j) this.f4842z.getValue();
    }

    @Override // androidx.fragment.app.Fragment
    public final void onResume() {
        boolean z2;
        PreferenceScreen preferenceScreen;
        super.onResume();
        Context context = getContext();
        if (context != null) {
            o().a(context);
        }
        if (o().f25163e) {
            PreferenceScreen preferenceScreen2 = this.f3024h.f21922g;
            if (preferenceScreen2 != null) {
                SwitchPreferenceCompat switchPreferenceCompat = this.f4840x;
                if (switchPreferenceCompat != null) {
                    preferenceScreen2.c0(switchPreferenceCompat);
                    return;
                } else {
                    k.Z("prefSuggestedApps");
                    throw null;
                }
            }
            return;
        }
        Preference preferenceB = b(PreferenceDataSource.Constants.KEY_SUGGESTED_APPS);
        if ((preferenceB instanceof SwitchPreferenceCompat ? (SwitchPreferenceCompat) preferenceB : null) == null && (preferenceScreen = this.f3024h.f21922g) != null) {
            SwitchPreferenceCompat switchPreferenceCompat2 = this.f4840x;
            if (switchPreferenceCompat2 == null) {
                k.Z("prefSuggestedApps");
                throw null;
            }
            preferenceScreen.X(switchPreferenceCompat2);
        }
        SwitchPreferenceCompat switchPreferenceCompat3 = this.f4840x;
        if (switchPreferenceCompat3 == null) {
            k.Z("prefSuggestedApps");
            throw null;
        }
        switchPreferenceCompat3.H(!o().f25164h);
        SwitchPreferenceCompat switchPreferenceCompat4 = this.f4840x;
        if (switchPreferenceCompat4 == null) {
            k.Z("prefSuggestedApps");
            throw null;
        }
        z zVar = switchPreferenceCompat4.f2973h;
        SharedPreferences sharedPreferencesC = zVar != null ? zVar.c() : null;
        if (sharedPreferencesC != null) {
            SwitchPreferenceCompat switchPreferenceCompat5 = this.f4840x;
            if (switchPreferenceCompat5 == null) {
                k.Z("prefSuggestedApps");
                throw null;
            }
            z2 = sharedPreferencesC.getBoolean(switchPreferenceCompat5.f2984s, true);
        } else {
            z2 = false;
        }
        switchPreferenceCompat4.X(z2);
    }
}
