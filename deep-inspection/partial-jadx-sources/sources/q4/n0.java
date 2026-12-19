package q4;

import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.net.Uri;
import android.util.Log;
import androidx.preference.Preference;
import com.android.homescreen.settings.AboutPageActivity;
import com.android.homescreen.settings.CoverMainSyncSettingsActivity;
import com.android.homescreen.settings.HomeModeChangeActivity;
import com.android.homescreen.settings.MinusOnePageSettingActivity;
import com.android.homescreen.settings.SettingsFragment;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.sdk.source.CommonSettingsDataSource;
import com.honeyspace.ui.common.util.PackageUtils;
import com.honeyspace.ui.common.widget.WidgetSearchProvider;
import java.io.Serializable;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class n0 implements s2.j, s2.i {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20559e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SettingsFragment f20560h;

    public /* synthetic */ n0(SettingsFragment settingsFragment, int i6) {
        this.f20559e = i6;
        this.f20560h = settingsFragment;
    }

    @Override // s2.i
    public boolean c(Preference preference, Serializable serializable) {
        int i6 = this.f20559e;
        SettingsFragment settingsFragment = this.f20560h;
        switch (i6) {
            case 0:
                int i10 = SettingsFragment.T;
                gi.k.m(settingsFragment, "this$0");
                gi.k.m(preference, "<anonymous parameter 0>");
                gi.k.k(serializable, "null cannot be cast to non-null type kotlin.Boolean");
                boolean zBooleanValue = ((Boolean) serializable).booleanValue();
                SettingsFragment.u(settingsFragment, (ContextWrapper) settingsFragment.getContext(), SALogging.Constants.Screen.SETTINGS_LIST, SALogging.Constants.Event.CLICK_ROTATE_TO_LANDSCAPE, zBooleanValue ? 1L : 0L, null, 48);
                settingsFragment.s().put(CommonSettingsDataSource.Constants.INSTANCE.getKEY_GLOBAL_SETTING_PORTRAIT_MODE(), Integer.valueOf(!zBooleanValue ? 1 : 0));
                break;
            default:
                int i11 = SettingsFragment.T;
                gi.k.m(settingsFragment, "this$0");
                gi.k.m(preference, "<anonymous parameter 0>");
                gi.k.k(serializable, "null cannot be cast to non-null type kotlin.Boolean");
                settingsFragment.s().put(CommonSettingsDataSource.Constants.INSTANCE.getKEY_DISCOVER_STATUS_SETTING(), Integer.valueOf(((Boolean) serializable).booleanValue() ? 1 : 0));
                break;
        }
        return true;
    }

    @Override // s2.j
    public boolean d(Preference preference) {
        int i6 = this.f20559e;
        SettingsFragment settingsFragment = this.f20560h;
        switch (i6) {
            case 0:
                int i10 = SettingsFragment.T;
                gi.k.m(settingsFragment, "this$0");
                gi.k.m(preference, "it");
                SettingsFragment.u(settingsFragment, (ContextWrapper) settingsFragment.getContext(), SALogging.Constants.Screen.SETTINGS_LIST, SALogging.Constants.Event.CLICK_HOME_SCREEN_LAYOUT, 0L, null, 56);
                androidx.fragment.app.d0 activity = settingsFragment.getActivity();
                gi.k.k(activity, "null cannot be cast to non-null type android.app.Activity");
                Intent intentAddFlags = new Intent(settingsFragment.getActivity(), (Class<?>) HomeModeChangeActivity.class).addFlags(67108864);
                gi.k.l(intentAddFlags, "Intent(activity, HomeMod….FLAG_ACTIVITY_CLEAR_TOP)");
                settingsFragment.z(activity, intentAddFlags, 10);
                return true;
            case 1:
                int i11 = SettingsFragment.T;
                gi.k.m(settingsFragment, "this$0");
                gi.k.m(preference, "it");
                Intent intent = new Intent();
                intent.setAction("com.samsung.settings.APP_ICON_BADGES_SETTINGS");
                intent.addFlags(67108864);
                SettingsFragment.u(settingsFragment, (ContextWrapper) settingsFragment.getContext(), SALogging.Constants.Screen.SETTINGS_LIST, SALogging.Constants.Event.CLICK_APP_ICON_BADGES, 0L, null, 56);
                try {
                    settingsFragment.startActivity(intent);
                    break;
                } catch (ActivityNotFoundException e3) {
                    Log.e(settingsFragment.C, android.support.v4.media.e.q("Unable to launch. app icon badge intent=", e3.getMessage()));
                }
                return true;
            case 2:
                int i12 = SettingsFragment.T;
                gi.k.m(settingsFragment, "this$0");
                gi.k.m(preference, "it");
                SettingsFragment.u(settingsFragment, (ContextWrapper) settingsFragment.getContext(), SALogging.Constants.Screen.SETTINGS_LIST, SALogging.Constants.Event.CLICK_HIDE_APPS, 0L, null, 56);
                Context context = settingsFragment.getContext();
                if (context != null) {
                    SALogging sALogging = settingsFragment.saLogging;
                    if (sALogging == null) {
                        gi.k.Z("saLogging");
                        throw null;
                    }
                    SALogging.insertStatusLog$default(sALogging, context, SALogging.Constants.Status.HIDE_APPS_COUNT, -1, "", false, 16, null);
                }
                Intent intent2 = new Intent();
                intent2.setAction("android.intent.action.MAIN");
                intent2.putExtra(settingsFragment.D, true);
                intent2.addCategory("android.intent.category.HOME");
                settingsFragment.startActivity(intent2);
                return true;
            case 3:
                int i13 = SettingsFragment.T;
                gi.k.m(settingsFragment, "this$0");
                gi.k.m(preference, "it");
                Intent intent3 = new Intent("android.intent.action.VIEW", Uri.parse("voc://view/contactUs"));
                intent3.putExtra(ParserConstants.ATTR_PACKAGE_NAME, WidgetSearchProvider.LAUNCHER_PACKAGE);
                intent3.putExtra("appId", "lwyvkp07y7");
                intent3.putExtra("appName", "TouchWiz home");
                if (intent3.resolveActivity(settingsFragment.requireContext().getPackageManager()) != null) {
                    settingsFragment.requireContext().startActivity(intent3);
                } else {
                    Log.e(settingsFragment.C, "resolveActivity for contactUs is null");
                }
                return true;
            case 4:
                int i14 = SettingsFragment.T;
                gi.k.m(settingsFragment, "this$0");
                gi.k.m(preference, "it");
                SettingsFragment.u(settingsFragment, (ContextWrapper) settingsFragment.getContext(), SALogging.Constants.Screen.SETTINGS_LIST, SALogging.Constants.Event.CLICK_ABOUT_PAGE, 0L, null, 56);
                androidx.fragment.app.d0 activity2 = settingsFragment.getActivity();
                gi.k.k(activity2, "null cannot be cast to non-null type android.app.Activity");
                activity2.startActivityForResult(new Intent(settingsFragment.getActivity(), (Class<?>) AboutPageActivity.class).addFlags(67108864), 0);
                return true;
            case 5:
                int i15 = SettingsFragment.T;
                gi.k.m(settingsFragment, "this$0");
                gi.k.m(preference, "it");
                SettingsFragment.u(settingsFragment, (ContextWrapper) settingsFragment.getContext(), SALogging.Constants.Screen.SETTINGS_LIST, SALogging.Constants.Event.CLICK_COVER_MIRRORING_SETTING, 0L, null, 56);
                androidx.fragment.app.d0 activity3 = settingsFragment.getActivity();
                gi.k.k(activity3, "null cannot be cast to non-null type android.app.Activity");
                Intent intentAddFlags2 = new Intent(settingsFragment.getActivity(), (Class<?>) CoverMainSyncSettingsActivity.class).addFlags(67108864);
                gi.k.l(intentAddFlags2, "Intent(activity, CoverMa….FLAG_ACTIVITY_CLEAR_TOP)");
                settingsFragment.z(activity3, intentAddFlags2, 100);
                return true;
            case 6:
                int i16 = SettingsFragment.T;
                gi.k.m(settingsFragment, "this$0");
                gi.k.m(preference, "it");
                SettingsFragment.u(settingsFragment, (ContextWrapper) settingsFragment.getContext(), SALogging.Constants.Screen.SETTINGS_LIST, SALogging.Constants.Event.CLICK_HOME_SCREEN_GRID, 0L, null, 56);
                Intent intent4 = new Intent();
                intent4.setAction("android.intent.action.MAIN");
                intent4.putExtra("extra_enter_home_screen_grid", true);
                intent4.addCategory("android.intent.category.HOME");
                settingsFragment.startActivity(intent4);
                return true;
            case 7:
                int i17 = SettingsFragment.T;
                gi.k.m(settingsFragment, "this$0");
                gi.k.m(preference, "it");
                SettingsFragment.u(settingsFragment, (ContextWrapper) settingsFragment.getContext(), SALogging.Constants.Screen.SETTINGS_LIST, SALogging.Constants.Event.CLICK_APPS_SCREEN_GRID, 0L, null, 56);
                Intent intent5 = new Intent();
                intent5.setAction("android.intent.action.MAIN");
                intent5.putExtra("extra_enter_apps_screen_grid", true);
                intent5.addCategory("android.intent.category.HOME");
                settingsFragment.startActivity(intent5);
                return true;
            case 8:
                int i18 = SettingsFragment.T;
                gi.k.m(settingsFragment, "this$0");
                gi.k.m(preference, "it");
                SettingsFragment.u(settingsFragment, (ContextWrapper) settingsFragment.getContext(), SALogging.Constants.Screen.SETTINGS_LIST, SALogging.Constants.Event.CLICK_FOLDER_GRID_SETTING, 0L, null, 56);
                return true;
            case 9:
                int i19 = SettingsFragment.T;
                gi.k.m(settingsFragment, "this$0");
                gi.k.m(preference, "it");
                PackageUtils packageUtils = PackageUtils.INSTANCE;
                Context contextRequireContext = settingsFragment.requireContext();
                gi.k.l(contextRequireContext, "requireContext()");
                packageUtils.startDiscoverSettingsActivity(contextRequireContext);
                return true;
            default:
                int i20 = SettingsFragment.T;
                gi.k.m(settingsFragment, "this$0");
                gi.k.m(preference, "it");
                androidx.fragment.app.d0 activity4 = settingsFragment.getActivity();
                gi.k.k(activity4, "null cannot be cast to non-null type android.app.Activity");
                Intent intentAddFlags3 = new Intent(settingsFragment.getActivity(), (Class<?>) MinusOnePageSettingActivity.class).addFlags(67108864);
                gi.k.l(intentAddFlags3, "Intent(activity, MinusOn….FLAG_ACTIVITY_CLEAR_TOP)");
                settingsFragment.z(activity4, intentAddFlags3, 0);
                return true;
        }
    }
}
