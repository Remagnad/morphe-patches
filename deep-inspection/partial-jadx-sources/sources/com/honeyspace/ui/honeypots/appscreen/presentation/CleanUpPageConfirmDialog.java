package com.honeyspace.ui.honeypots.appscreen.presentation;

import android.app.AlertDialog;
import android.app.Dialog;
import android.app.DialogFragment;
import android.content.DialogInterface;
import android.os.Bundle;
import com.honeyspace.ui.common.R;
import fa.d;
import gi.k;
import java.lang.ref.WeakReference;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class CleanUpPageConfirmDialog extends DialogFragment implements DialogInterface.OnClickListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static c f6718e = d.f10846r;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static WeakReference f6719h;

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i6) {
        c cVar = f6718e;
        if (cVar != null) {
            cVar.invoke(Boolean.valueOf(i6 == -2));
        }
    }

    @Override // android.app.DialogFragment
    public final Dialog onCreateDialog(Bundle bundle) {
        AlertDialog alertDialogCreate = new AlertDialog.Builder(getActivity(), R.style.Theme_AppCompat_DayNight_Dialog_Alert).setTitle(R.string.cleanup_page_confirm_alert_title).setMessage(R.string.cleanup_page_confirm_alert).setPositiveButton(R.string.f6494ok, this).create();
        k.l(alertDialogCreate, "Builder(activity, R.styl…is)\n            .create()");
        return alertDialogCreate;
    }

    @Override // android.app.DialogFragment, android.content.DialogInterface.OnDismissListener
    public final void onDismiss(DialogInterface dialogInterface) {
        k.m(dialogInterface, "dialog");
        super.onDismiss(dialogInterface);
        f6718e = null;
    }
}
