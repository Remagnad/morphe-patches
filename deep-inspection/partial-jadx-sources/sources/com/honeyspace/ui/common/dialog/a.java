package com.honeyspace.ui.common.dialog;

import android.app.AlertDialog;
import android.app.DialogFragment;
import android.content.DialogInterface;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class a implements DialogInterface.OnShowListener {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6509a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ AlertDialog f6510b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ DialogFragment f6511c;

    public /* synthetic */ a(AlertDialog alertDialog, DialogFragment dialogFragment, int i6) {
        this.f6509a = i6;
        this.f6510b = alertDialog;
        this.f6511c = dialogFragment;
    }

    @Override // android.content.DialogInterface.OnShowListener
    public final void onShow(DialogInterface dialogInterface) {
        int i6 = this.f6509a;
        AlertDialog alertDialog = this.f6510b;
        DialogFragment dialogFragment = this.f6511c;
        switch (i6) {
            case 0:
                DeletePageDialog.onCreateDialog$lambda$1$lambda$0(alertDialog, (DeletePageDialog) dialogFragment, dialogInterface);
                break;
            default:
                RemovePairAppsDialog.onCreateDialog$lambda$1$lambda$0(alertDialog, (RemovePairAppsDialog) dialogFragment, dialogInterface);
                break;
        }
    }
}
