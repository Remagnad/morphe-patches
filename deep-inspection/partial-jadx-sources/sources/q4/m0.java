package q4;

import android.content.ActivityNotFoundException;
import android.content.SharedPreferences;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import com.android.homescreen.settings.SettingsFragment;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class m0 implements View.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20554e = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ SettingsFragment f20555h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ ViewGroup f20556i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ View f20557j;

    public /* synthetic */ m0(ViewGroup viewGroup, LinearLayout linearLayout, SettingsFragment settingsFragment) {
        this.f20556i = viewGroup;
        this.f20557j = linearLayout;
        this.f20555h = settingsFragment;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i6 = this.f20554e;
        SettingsFragment settingsFragment = this.f20555h;
        View view2 = this.f20557j;
        ViewGroup viewGroup = this.f20556i;
        switch (i6) {
            case 0:
                int i10 = SettingsFragment.T;
                gi.k.m(viewGroup, "$root");
                gi.k.m(view2, "$easyModeSettingLayout");
                gi.k.m(settingsFragment, "this$0");
                viewGroup.removeView(view2);
                Object value = settingsFragment.L.getValue();
                gi.k.l(value, "<get-sharedPrefs>(...)");
                SharedPreferences.Editor editorEdit = ((SharedPreferences) value).edit();
                editorEdit.putBoolean("home_setting_show_easy_mode_tips", false);
                editorEdit.apply();
                break;
            default:
                int i11 = SettingsFragment.T;
                gi.k.m(settingsFragment, "this$0");
                gi.k.m(viewGroup, "$root");
                gi.k.m(view2, "$easyModeSettingLayout");
                String str = settingsFragment.C;
                try {
                    settingsFragment.requireActivity().startActivity(settingsFragment.y());
                } catch (ActivityNotFoundException e3) {
                    Log.w(str, "Failed to start EasyMode activity. error : " + e3.getMessage());
                } catch (SecurityException e10) {
                    Log.w(str, "Failed to start EasyMode activity. error : " + e10.getMessage());
                }
                viewGroup.removeView(view2);
                Object value2 = settingsFragment.L.getValue();
                gi.k.l(value2, "<get-sharedPrefs>(...)");
                SharedPreferences.Editor editorEdit2 = ((SharedPreferences) value2).edit();
                editorEdit2.putBoolean("home_setting_show_easy_mode_tips", false);
                editorEdit2.apply();
                break;
        }
    }

    public /* synthetic */ m0(SettingsFragment settingsFragment, ViewGroup viewGroup, LinearLayout linearLayout) {
        this.f20555h = settingsFragment;
        this.f20556i = viewGroup;
        this.f20557j = linearLayout;
    }
}
