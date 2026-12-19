package s2;

import android.content.DialogInterface;
import androidx.preference.MultiSelectListPreferenceDialogFragment;
import androidx.preference.MultiSelectListPreferenceDialogFragmentCompat;

/* JADX INFO: loaded from: classes.dex */
public final class g implements DialogInterface.OnMultiChoiceClickListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f21892a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f21893b;

    public /* synthetic */ g(int i6, Object obj) {
        this.f21892a = i6;
        this.f21893b = obj;
    }

    @Override // android.content.DialogInterface.OnMultiChoiceClickListener
    public final void onClick(DialogInterface dialogInterface, int i6, boolean z2) {
        int i10 = this.f21892a;
        Object obj = this.f21893b;
        switch (i10) {
            case 0:
                if (!z2) {
                    MultiSelectListPreferenceDialogFragment multiSelectListPreferenceDialogFragment = (MultiSelectListPreferenceDialogFragment) obj;
                    multiSelectListPreferenceDialogFragment.f2962p |= multiSelectListPreferenceDialogFragment.f2961o.remove(multiSelectListPreferenceDialogFragment.f2964r[i6].toString());
                } else {
                    MultiSelectListPreferenceDialogFragment multiSelectListPreferenceDialogFragment2 = (MultiSelectListPreferenceDialogFragment) obj;
                    multiSelectListPreferenceDialogFragment2.f2962p |= multiSelectListPreferenceDialogFragment2.f2961o.add(multiSelectListPreferenceDialogFragment2.f2964r[i6].toString());
                }
                break;
            default:
                if (!z2) {
                    MultiSelectListPreferenceDialogFragmentCompat multiSelectListPreferenceDialogFragmentCompat = (MultiSelectListPreferenceDialogFragmentCompat) obj;
                    multiSelectListPreferenceDialogFragmentCompat.f2966p |= multiSelectListPreferenceDialogFragmentCompat.f2965o.remove(multiSelectListPreferenceDialogFragmentCompat.f2968r[i6].toString());
                } else {
                    MultiSelectListPreferenceDialogFragmentCompat multiSelectListPreferenceDialogFragmentCompat2 = (MultiSelectListPreferenceDialogFragmentCompat) obj;
                    multiSelectListPreferenceDialogFragmentCompat2.f2966p |= multiSelectListPreferenceDialogFragmentCompat2.f2965o.add(multiSelectListPreferenceDialogFragmentCompat2.f2968r[i6].toString());
                }
                break;
        }
    }
}
