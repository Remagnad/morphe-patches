package s2;

import android.widget.CompoundButton;
import androidx.preference.CheckBoxPreference;
import androidx.preference.SwitchPreference;
import androidx.preference.SwitchPreferenceCompat;
import androidx.preference.TwoStatePreference;

/* JADX INFO: loaded from: classes.dex */
public final class a implements CompoundButton.OnCheckedChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21852e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ TwoStatePreference f21853h;

    public /* synthetic */ a(TwoStatePreference twoStatePreference, int i6) {
        this.f21852e = i6;
        this.f21853h = twoStatePreference;
    }

    @Override // android.widget.CompoundButton.OnCheckedChangeListener
    public final void onCheckedChanged(CompoundButton compoundButton, boolean z2) {
        int i6 = this.f21852e;
        TwoStatePreference twoStatePreference = this.f21853h;
        switch (i6) {
            case 0:
                CheckBoxPreference checkBoxPreference = (CheckBoxPreference) twoStatePreference;
                if (!checkBoxPreference.a(Boolean.valueOf(z2))) {
                    compoundButton.setChecked(!z2);
                } else {
                    checkBoxPreference.X(z2);
                }
                break;
            case 1:
                SwitchPreference switchPreference = (SwitchPreference) twoStatePreference;
                if (!switchPreference.a(Boolean.valueOf(z2))) {
                    compoundButton.setChecked(!z2);
                } else {
                    switchPreference.X(z2);
                }
                break;
            default:
                SwitchPreferenceCompat switchPreferenceCompat = (SwitchPreferenceCompat) twoStatePreference;
                if (!switchPreferenceCompat.a(Boolean.valueOf(z2))) {
                    compoundButton.setChecked(!z2);
                } else {
                    switchPreferenceCompat.X(z2);
                }
                break;
        }
    }
}
