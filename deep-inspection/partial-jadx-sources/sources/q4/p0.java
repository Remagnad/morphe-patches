package q4;

import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.content.res.Resources;
import android.util.Log;
import android.view.MenuItem;
import android.widget.Toast;
import androidx.appcompat.widget.e2;
import androidx.appcompat.widget.f2;
import androidx.lifecycle.LifecycleOwnerKt;
import androidx.preference.DropDownPreference;
import androidx.preference.Preference;
import androidx.preference.SwitchPreferenceCompat;
import com.android.homescreen.settings.SettingsFragment;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.search.ui.honeypot.presentation.input.InputViewModel;
import com.honeyspace.transition.data.AppTransitionParams;
import com.honeyspace.ui.common.ModelFeature;
import com.sec.android.app.launcher.R;
import java.io.Serializable;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class p0 implements s2.i, e2 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20569e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f20570h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f20571i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f20572j;

    public /* synthetic */ p0(Preference preference, SettingsFragment settingsFragment, String str) {
        this.f20569e = 1;
        this.f20570h = preference;
        this.f20571i = settingsFragment;
        this.f20572j = str;
    }

    @Override // s2.i
    public final boolean c(Preference preference, Serializable serializable) {
        String str;
        String str2;
        Preference preference2;
        int i6 = this.f20569e;
        Object obj = this.f20570h;
        Object obj2 = this.f20571i;
        Object obj3 = this.f20572j;
        switch (i6) {
            case 0:
                String str3 = (String) obj3;
                SettingsFragment settingsFragment = (SettingsFragment) obj2;
                Preference preference3 = (Preference) obj;
                int i10 = SettingsFragment.T;
                gi.k.m(settingsFragment, "this$0");
                gi.k.m(preference3, "$preference");
                gi.k.m(preference, "<anonymous parameter 0>");
                if (gi.k.d(str3, CommonSettingsDataSource.Constants.KEY_LOCK_SCREEN_LAYOUT) && (preference2 = (Preference) settingsFragment.M.get(CommonSettingsDataSource.Constants.KEY_ADD_ICON_TO_HOME)) != null) {
                    gi.k.k(serializable, "null cannot be cast to non-null type kotlin.Boolean");
                    preference2.H(!((Boolean) serializable).booleanValue());
                }
                String str4 = ((SwitchPreferenceCompat) preference3).f2984s;
                if (str4 != null) {
                    switch (str4) {
                        case "pref_notification_panel_setting":
                            str2 = SALogging.Constants.Event.CLICK_OPEN_QUICK_PANEL;
                            str = str2;
                            break;
                        case "pref_lock_screen_layout":
                            str2 = SALogging.Constants.Event.CLICK_LOCK_HOME_SCREEN_LAYOUT;
                            str = str2;
                            break;
                        case "pref_quick_access_finder_setting":
                            str2 = "7045";
                            str = str2;
                            break;
                        case "pref_add_icon_to_home":
                            str2 = SALogging.Constants.Event.CLICK_ADD_APPS_TO_HOME;
                            str = str2;
                            break;
                        default:
                            str = null;
                            break;
                    }
                } else {
                    str = null;
                }
                if (str != null) {
                    Context context = settingsFragment.getContext();
                    gi.k.k(serializable, "null cannot be cast to non-null type kotlin.Boolean");
                    SettingsFragment.u(settingsFragment, (ContextWrapper) context, SALogging.Constants.Screen.SETTINGS_LIST, str, ((Boolean) serializable).booleanValue() ? 1L : 0L, null, 48);
                }
                BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(settingsFragment), settingsFragment.t(), null, new y0(settingsFragment, str3, serializable, null), 2, null);
                return true;
            default:
                Preference preference4 = (Preference) obj;
                SettingsFragment settingsFragment2 = (SettingsFragment) obj2;
                String str5 = (String) obj3;
                int i11 = SettingsFragment.T;
                gi.k.m(preference4, "$preference");
                gi.k.m(settingsFragment2, "this$0");
                String[] strArr = settingsFragment2.O;
                gi.k.m(preference, "<anonymous parameter 0>");
                try {
                    ((DropDownPreference) preference4).Q(serializable instanceof String ? (String) serializable : null);
                    if (!nm.j.b1(serializable, strArr) && settingsFragment2.P.size() != strArr.length) {
                        ((DropDownPreference) preference4).Q(((Object) ((DropDownPreference) preference4).m()) + " ( by Home Up )");
                    }
                    BuildersKt__Builders_commonKt.launch$default(LifecycleOwnerKt.getLifecycleScope(settingsFragment2), settingsFragment2.t(), null, new t0(settingsFragment2, str5, serializable, null), 2, null);
                    return true;
                } catch (Exception e3) {
                    Log.e(settingsFragment2.C, "setupFolderGridMode : " + e3);
                    return false;
                }
        }
    }

    @Override // androidx.appcompat.widget.e2
    public final boolean onMenuItemClick(MenuItem menuItem) {
        InputViewModel inputViewModel;
        f2 f2Var = (f2) this.f20572j;
        aa.g gVar = (aa.g) this.f20571i;
        Context context = (Context) this.f20570h;
        gi.k.m(f2Var, "$this_apply");
        gi.k.m(gVar, "this$0");
        f2Var.a();
        y9.b bVar = gVar.f277m;
        if (bVar != null) {
            bVar.a(true);
        }
        int itemId = menuItem.getItemId();
        if (itemId == R.id.options_search_setting) {
            InputViewModel inputViewModel2 = gVar.f276l;
            if (inputViewModel2 != null) {
                gi.k.l(context, "this@with");
                try {
                    Intent intent = new Intent();
                    intent.setClassName(context, "com.honeyspace.search.ui.setting.SearchMainSettingActivity");
                    intent.addFlags(AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);
                    ModelFeature.Companion companion = ModelFeature.Companion;
                    if (!(companion.isTabletModel() || companion.isFoldModel())) {
                        intent.addFlags(268435456);
                    }
                    Resources resources = context.getResources();
                    gi.k.l(resources, "context.resources");
                    context.startActivity(intent, inputViewModel2.b(resources).toBundle());
                    i9.c.f14208e.d(SALogging.Constants.Screen.RECENTS_HANDOFF);
                } catch (Exception unused) {
                    Toast.makeText(context, "TODO: fail to startSearchSetting", 0).show();
                }
            }
        } else if (itemId == R.id.options_search_target && (inputViewModel = gVar.f276l) != null) {
            gi.k.l(context, "this@with");
            try {
                Intent intent2 = new Intent();
                intent2.setClassName(context, "com.honeyspace.search.ui.setting.SearchLocationSettingActivity");
                intent2.addFlags(AppTransitionParams.TransitionParams.FLAG_WIDGET_ANIM);
                ModelFeature.Companion companion2 = ModelFeature.Companion;
                if (!(companion2.isTabletModel() || companion2.isFoldModel())) {
                    intent2.addFlags(268435456);
                }
                Resources resources2 = context.getResources();
                gi.k.l(resources2, "context.resources");
                context.startActivity(intent2, inputViewModel.b(resources2).toBundle());
                i9.c.f14208e.d("112");
            } catch (Exception unused2) {
                Toast.makeText(context, "TODO: fail to startTargetSetting", 0).show();
            }
        }
        return true;
    }

    public /* synthetic */ p0(Object obj, Object obj2, int i6, Object obj3) {
        this.f20569e = i6;
        this.f20572j = obj;
        this.f20571i = obj2;
        this.f20570h = obj3;
    }
}
