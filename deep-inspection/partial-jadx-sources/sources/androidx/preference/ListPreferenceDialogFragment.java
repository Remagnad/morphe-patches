package androidx.preference;

import android.app.AlertDialog;
import android.content.DialogInterface;
import android.os.Bundle;
import s2.e;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public class ListPreferenceDialogFragment extends PreferenceDialogFragment {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f2952o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public CharSequence[] f2953p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public CharSequence[] f2954q;

    @Deprecated
    public ListPreferenceDialogFragment() {
    }

    @Override // androidx.preference.PreferenceDialogFragment
    public final void c(boolean z2) {
        int i6;
        ListPreference listPreference = (ListPreference) a();
        if (!z2 || (i6 = this.f2952o) < 0) {
            return;
        }
        String string = this.f2954q[i6].toString();
        if (listPreference.a(string)) {
            listPreference.a0(string);
        }
    }

    @Override // androidx.preference.PreferenceDialogFragment
    public final void d(AlertDialog.Builder builder) {
        builder.setSingleChoiceItems(this.f2953p, this.f2952o, new e(0, this));
        builder.setPositiveButton((CharSequence) null, (DialogInterface.OnClickListener) null);
    }

    @Override // androidx.preference.PreferenceDialogFragment, android.app.DialogFragment, android.app.Fragment
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (bundle != null) {
            this.f2952o = bundle.getInt("ListPreferenceDialogFragment.index", 0);
            this.f2953p = bundle.getCharSequenceArray("ListPreferenceDialogFragment.entries");
            this.f2954q = bundle.getCharSequenceArray("ListPreferenceDialogFragment.entryValues");
            return;
        }
        ListPreference listPreference = (ListPreference) a();
        if (listPreference.f2947j0 == null || listPreference.f2948k0 == null) {
            throw new IllegalStateException("ListPreference requires an entries array and an entryValues array.");
        }
        this.f2952o = listPreference.X(listPreference.f2949l0);
        this.f2953p = listPreference.f2947j0;
        this.f2954q = listPreference.f2948k0;
    }

    @Override // androidx.preference.PreferenceDialogFragment, android.app.DialogFragment, android.app.Fragment
    public final void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putInt("ListPreferenceDialogFragment.index", this.f2952o);
        bundle.putCharSequenceArray("ListPreferenceDialogFragment.entries", this.f2953p);
        bundle.putCharSequenceArray("ListPreferenceDialogFragment.entryValues", this.f2954q);
    }
}
