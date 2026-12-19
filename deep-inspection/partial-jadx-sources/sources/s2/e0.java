package s2;

import android.util.Log;
import android.view.KeyEvent;
import android.view.View;
import androidx.appcompat.widget.SeslSeekBar;
import androidx.preference.SeekBarPreference;
import androidx.preference.SeslSwitchPreferenceScreen;

/* JADX INFO: loaded from: classes.dex */
public final class e0 implements View.OnKeyListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21886e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f21887h;

    public /* synthetic */ e0(int i6, Object obj) {
        this.f21886e = i6;
        this.f21887h = obj;
    }

    @Override // android.view.View.OnKeyListener
    public final boolean onKey(View view, int i6, KeyEvent keyEvent) {
        int i10 = this.f21886e;
        Object obj = this.f21887h;
        switch (i10) {
            case 0:
                if (keyEvent.getAction() != 0) {
                    return false;
                }
                SeekBarPreference seekBarPreference = (SeekBarPreference) obj;
                if ((!seekBarPreference.f3054j0 && (i6 == 21 || i6 == 22)) || i6 == 23 || i6 == 66) {
                    return false;
                }
                SeslSeekBar seslSeekBar = seekBarPreference.f3053i0;
                if (seslSeekBar != null) {
                    return seslSeekBar.onKeyDown(i6, keyEvent);
                }
                Log.e("SeekBarPreference", "SeekBar view is null and hence cannot be adjusted.");
                return false;
            case 1:
                int keyCode = keyEvent.getKeyCode();
                if (keyEvent.getAction() != 0) {
                    return false;
                }
                if (keyCode == 21) {
                    SeslSwitchPreferenceScreen seslSwitchPreferenceScreen = (SeslSwitchPreferenceScreen) obj;
                    if (!seslSwitchPreferenceScreen.f3071d0) {
                        return false;
                    }
                    if (seslSwitchPreferenceScreen.a(Boolean.FALSE)) {
                        seslSwitchPreferenceScreen.X(false);
                    }
                } else {
                    if (keyCode != 22) {
                        return false;
                    }
                    SeslSwitchPreferenceScreen seslSwitchPreferenceScreen2 = (SeslSwitchPreferenceScreen) obj;
                    if (seslSwitchPreferenceScreen2.f3071d0) {
                        return false;
                    }
                    if (seslSwitchPreferenceScreen2.a(Boolean.TRUE)) {
                        seslSwitchPreferenceScreen2.X(true);
                    }
                }
                return true;
            default:
                return false;
        }
    }
}
