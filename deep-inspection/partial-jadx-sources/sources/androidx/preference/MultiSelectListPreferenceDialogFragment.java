package androidx.preference;

import android.app.AlertDialog;
import android.os.Bundle;
import java.util.ArrayList;
import java.util.HashSet;
import s2.g;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public class MultiSelectListPreferenceDialogFragment extends PreferenceDialogFragment {

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final HashSet f2961o = new HashSet();

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f2962p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public CharSequence[] f2963q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public CharSequence[] f2964r;

    @Deprecated
    public MultiSelectListPreferenceDialogFragment() {
    }

    @Override // androidx.preference.PreferenceDialogFragment
    public final void c(boolean z2) {
        MultiSelectListPreference multiSelectListPreference = (MultiSelectListPreference) a();
        if (z2 && this.f2962p) {
            HashSet hashSet = this.f2961o;
            if (multiSelectListPreference.a(hashSet)) {
                multiSelectListPreference.X(hashSet);
            }
        }
        this.f2962p = false;
    }

    @Override // androidx.preference.PreferenceDialogFragment
    public final void d(AlertDialog.Builder builder) {
        int length = this.f2964r.length;
        boolean[] zArr = new boolean[length];
        for (int i6 = 0; i6 < length; i6++) {
            zArr[i6] = this.f2961o.contains(this.f2964r[i6].toString());
        }
        builder.setMultiChoiceItems(this.f2963q, zArr, new g(0, this));
    }

    @Override // androidx.preference.PreferenceDialogFragment, android.app.DialogFragment, android.app.Fragment
    public final void onCreate(Bundle bundle) {
        CharSequence[] charSequenceArr;
        super.onCreate(bundle);
        HashSet hashSet = this.f2961o;
        if (bundle != null) {
            hashSet.clear();
            hashSet.addAll(bundle.getStringArrayList("MultiSelectListPreferenceDialogFragment.values"));
            this.f2962p = bundle.getBoolean("MultiSelectListPreferenceDialogFragment.changed", false);
            this.f2963q = bundle.getCharSequenceArray("MultiSelectListPreferenceDialogFragment.entries");
            this.f2964r = bundle.getCharSequenceArray("MultiSelectListPreferenceDialogFragment.entryValues");
            return;
        }
        MultiSelectListPreference multiSelectListPreference = (MultiSelectListPreference) a();
        if (multiSelectListPreference.f2958j0 == null || (charSequenceArr = multiSelectListPreference.f2959k0) == null) {
            throw new IllegalStateException("MultiSelectListPreference requires an entries array and an entryValues array.");
        }
        hashSet.clear();
        hashSet.addAll(multiSelectListPreference.f2960l0);
        this.f2962p = false;
        this.f2963q = multiSelectListPreference.f2958j0;
        this.f2964r = charSequenceArr;
    }

    @Override // androidx.preference.PreferenceDialogFragment, android.app.DialogFragment, android.app.Fragment
    public final void onSaveInstanceState(Bundle bundle) {
        super.onSaveInstanceState(bundle);
        bundle.putStringArrayList("MultiSelectListPreferenceDialogFragment.values", new ArrayList<>(this.f2961o));
        bundle.putBoolean("MultiSelectListPreferenceDialogFragment.changed", this.f2962p);
        bundle.putCharSequenceArray("MultiSelectListPreferenceDialogFragment.entries", this.f2963q);
        bundle.putCharSequenceArray("MultiSelectListPreferenceDialogFragment.entryValues", this.f2964r);
    }
}
