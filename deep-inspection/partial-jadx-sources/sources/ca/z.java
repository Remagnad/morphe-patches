package ca;

import android.content.DialogInterface;
import android.view.View;
import com.honeyspace.search.ui.setting.SettingsPreferenceFragment;
import com.honeyspace.ui.common.quickoption.DeleteFolderDialog;
import com.honeyspace.ui.common.quickoption.DeleteStackedWidgetDialog;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class z implements DialogInterface.OnShowListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f4349a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ View.OnCreateContextMenuListener f4350b;

    public /* synthetic */ z(View.OnCreateContextMenuListener onCreateContextMenuListener, int i6) {
        this.f4349a = i6;
        this.f4350b = onCreateContextMenuListener;
    }

    @Override // android.content.DialogInterface.OnShowListener
    public final void onShow(DialogInterface dialogInterface) {
        int i6 = this.f4349a;
        View.OnCreateContextMenuListener onCreateContextMenuListener = this.f4350b;
        switch (i6) {
            case 0:
                f.p pVar = (f.p) onCreateContextMenuListener;
                int i10 = SettingsPreferenceFragment.F;
                gi.k.m(pVar, "$this_apply");
                pVar.f10088k.f10064k.setTextColor(pVar.getContext().getColor(R.color.common_dialog_confirm_text_color));
                break;
            case 1:
                DeleteFolderDialog.onCreateDialog$lambda$1$lambda$0((DeleteFolderDialog) onCreateContextMenuListener, dialogInterface);
                break;
            default:
                DeleteStackedWidgetDialog.onCreateDialog$lambda$1$lambda$0((DeleteStackedWidgetDialog) onCreateContextMenuListener, dialogInterface);
                break;
        }
    }
}
