package o9;

import android.content.DialogInterface;
import com.honeyspace.search.ui.setting.SettingsPreferenceFragment;
import com.honeyspace.ui.honeypots.homescreen.pageedit.ThemeButton;
import com.samsung.app.honeyspace.edge.cocktailsettings.fragment.AboutEdgeScreenFragment;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements DialogInterface.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f18614e;

    public /* synthetic */ a(int i6) {
        this.f18614e = i6;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i6) {
        switch (this.f18614e) {
            case 0:
                break;
            case 1:
                int i10 = SettingsPreferenceFragment.F;
                dialogInterface.dismiss();
                break;
            case 2:
                int i11 = ThemeButton.f6894o;
                dialogInterface.dismiss();
                break;
            case 3:
                int i12 = AboutEdgeScreenFragment.f7924t;
                if (dialogInterface != null) {
                    dialogInterface.dismiss();
                }
                break;
            case 4:
                int i13 = AboutEdgeScreenFragment.f7924t;
                if (dialogInterface != null) {
                    dialogInterface.dismiss();
                }
                break;
            default:
                int i14 = AboutEdgeScreenFragment.f7924t;
                if (dialogInterface != null) {
                    dialogInterface.dismiss();
                }
                break;
        }
    }
}
