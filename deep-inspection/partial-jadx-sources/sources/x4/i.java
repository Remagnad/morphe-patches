package x4;

import aa.p;
import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.util.Log;
import androidx.fragment.app.d0;
import androidx.preference.Preference;
import androidx.preference.PreferenceFragmentCompat;
import androidx.preference.SwitchPreferenceCompat;
import ca.y;
import ca.z;
import com.android.quickstep.RecentsSettingsFragment;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.search.ui.setting.CategoryPreferenceFragment;
import com.honeyspace.search.ui.setting.SettingsPreferenceFragment;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import com.sec.android.app.launcher.R;
import f.o;
import f9.y1;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class i implements s2.j {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25160e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ PreferenceFragmentCompat f25161h;

    public /* synthetic */ i(PreferenceFragmentCompat preferenceFragmentCompat, int i6) {
        this.f25160e = i6;
        this.f25161h = preferenceFragmentCompat;
    }

    @Override // s2.j
    public final boolean d(Preference preference) {
        int i6 = this.f25160e;
        int i10 = 0;
        PreferenceFragmentCompat preferenceFragmentCompat = this.f25161h;
        int i11 = 1;
        switch (i6) {
            case 0:
                RecentsSettingsFragment recentsSettingsFragment = (RecentsSettingsFragment) preferenceFragmentCompat;
                int i12 = RecentsSettingsFragment.A;
                k.m(recentsSettingsFragment, "this$0");
                k.m(preference, "it");
                Intent intent = new Intent("android.intent.action.VIEW", Uri.parse("voc://view/contactUs"));
                intent.putExtra(ParserConstants.ATTR_PACKAGE_NAME, WidgetSearchProvider.LAUNCHER_PACKAGE);
                intent.putExtra("appId", "lwyvkp07y7");
                intent.putExtra("appName", recentsSettingsFragment.getResources().getString(R.string.recents_app_name));
                intent.putExtra("feedbackType", "ask");
                if (intent.resolveActivity(recentsSettingsFragment.requireContext().getPackageManager()) == null) {
                    Log.e("RecentsSettingsFragment", "resolveActivity for contactUs is null");
                } else {
                    recentsSettingsFragment.requireContext().startActivity(intent);
                    Context contextRequireContext = recentsSettingsFragment.requireContext();
                    k.l(contextRequireContext, "requireContext()");
                    tf.d dVar = new tf.d(contextRequireContext);
                    tf.a aVar = new tf.a();
                    aVar.f23049a = "More Contact us";
                    tf.d.a(dVar, aVar);
                }
                break;
            case 1:
                CategoryPreferenceFragment categoryPreferenceFragment = (CategoryPreferenceFragment) preferenceFragmentCompat;
                int i13 = CategoryPreferenceFragment.G;
                k.m(categoryPreferenceFragment, "this$0");
                k.m(preference, "it");
                SwitchPreferenceCompat switchPreferenceCompat = (SwitchPreferenceCompat) preference;
                boolean z2 = switchPreferenceCompat.f3071d0;
                if (!z2) {
                    categoryPreferenceFragment.x((SwitchPreferenceCompat) categoryPreferenceFragment.t().Y("all_apps"));
                    categoryPreferenceFragment.u().setSearchableEnable("WEB_SEARCH", z2);
                } else {
                    d0 d0VarRequireActivity = categoryPreferenceFragment.requireActivity();
                    k.l(d0VarRequireActivity, "requireActivity()");
                    p.c(d0VarRequireActivity, new a2.c(14, switchPreferenceCompat, categoryPreferenceFragment), y1.f10797s);
                    switchPreferenceCompat.X(false);
                }
                break;
            default:
                SettingsPreferenceFragment settingsPreferenceFragment = (SettingsPreferenceFragment) preferenceFragmentCompat;
                int i14 = SettingsPreferenceFragment.F;
                k.m(settingsPreferenceFragment, "this$0");
                k.m(preference, "it");
                o oVar = new o(settingsPreferenceFragment.requireContext(), 2132018060);
                f.k kVar = (f.k) oVar.f10082h;
                kVar.f9993f = kVar.f9988a.getText(R.string.search_settings_reset_settings_confirm_dialog);
                y yVar = new y(i10, settingsPreferenceFragment);
                f.k kVar2 = (f.k) oVar.f10082h;
                kVar2.f9994g = kVar2.f9988a.getText(R.string.search_settings_dialog_reset);
                f.k kVar3 = (f.k) oVar.f10082h;
                kVar3.f9995h = yVar;
                o9.a aVar2 = new o9.a(i11);
                kVar3.f9996i = kVar3.f9988a.getText(android.R.string.cancel);
                ((f.k) oVar.f10082h).f9997j = aVar2;
                f.p pVarB = oVar.b();
                pVarB.setOnShowListener(new z(pVarB, i10));
                pVarB.show();
                break;
        }
        return true;
    }
}
