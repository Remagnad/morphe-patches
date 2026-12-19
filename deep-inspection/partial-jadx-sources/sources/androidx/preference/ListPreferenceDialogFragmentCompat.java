package androidx.preference;

import android.os.Bundle;
import f.k;
import f.o;
import s2.e;

/* JADX INFO: loaded from: classes.dex */
public class ListPreferenceDialogFragmentCompat extends PreferenceDialogFragmentCompat {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f2955o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public CharSequence[] f2956p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public CharSequence[] f2957q;

    @Override // androidx.preference.PreferenceDialogFragmentCompat
    public final void n(boolean z2) {
        int i6;
        if (!z2 || (i6 = this.f2955o) < 0) {
            return;
        }
        String string = this.f2957q[i6].toString();
        ListPreference listPreference = (ListPreference) l();
        if (listPreference.a(string)) {
            listPreference.a0(string);
        }
    }

    @Override // androidx.preference.PreferenceDialogFragmentCompat
    public final void o(o oVar) {
        CharSequence[] charSequenceArr = this.f2956p;
        int i6 = this.f2955o;
        e eVar = new e(1, this);
        Object obj = oVar.f10082h;
        k kVar = (k) obj;
        kVar.f9999l = charSequenceArr;
        kVar.f10001n = eVar;
        kVar.f10006s = i6;
        kVar.f10005r = true;
        k kVar2 = (k) obj;
        kVar2.f9994g = null;
        kVar2.f9995h = null;
    }

    @Override // androidx.preference.PreferenceDialogFragmentCompat, androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        if (bundle != null) {
            this.f2955o = bundle.getInt("ListPreferenceDialogFragment.index", 0);
            this.f2956p = bundle.getCharSequenceArray("ListPreferenceDialogFragment.entries");
            this.f2957q = bundle.getCharSequenceArray("ListPreferenceDialogFragment.entryValues");
            return;
        }
        ListPreference listPreference = (ListPreference) l();
        if (listPreference.f2947j0 == null || listPreference.f2948k0 == null) {
            throw new IllegalStateException("ListPreference requires an entries array and an entryValues array.");
        }
        this.f2955o = listPreference.X(listPreference.f2949l0);
        this.f2956p = listPreference.f2947j0;
        this.f2957q = listPreference.f2948k0;
    }

    @Override // androidx.preference.PreferenceDialogFragmentCompat, androidx.fragment.app.DialogFragment, androidx.fragment.app.Fragment
    public final void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putInt("ListPreferenceDialogFragment.index", this.f2955o);
        bundle.putCharSequenceArray("ListPreferenceDialogFragment.entries", this.f2956p);
        bundle.putCharSequenceArray("ListPreferenceDialogFragment.entryValues", this.f2957q);
    }
}
