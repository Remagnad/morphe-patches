package s2;

import android.content.DialogInterface;
import androidx.preference.ListPreferenceDialogFragment;
import androidx.preference.ListPreferenceDialogFragmentCompat;

/* JADX INFO: loaded from: classes.dex */
public final class e implements DialogInterface.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21884e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f21885h;

    public /* synthetic */ e(int i6, Object obj) {
        this.f21884e = i6;
        this.f21885h = obj;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i6) {
        int i10 = this.f21884e;
        Object obj = this.f21885h;
        switch (i10) {
            case 0:
                ListPreferenceDialogFragment listPreferenceDialogFragment = (ListPreferenceDialogFragment) obj;
                listPreferenceDialogFragment.f2952o = i6;
                listPreferenceDialogFragment.onClick(dialogInterface, -1);
                dialogInterface.dismiss();
                break;
            default:
                ListPreferenceDialogFragmentCompat listPreferenceDialogFragmentCompat = (ListPreferenceDialogFragmentCompat) obj;
                listPreferenceDialogFragmentCompat.f2955o = i6;
                listPreferenceDialogFragmentCompat.onClick(dialogInterface, -1);
                dialogInterface.dismiss();
                break;
        }
    }
}
