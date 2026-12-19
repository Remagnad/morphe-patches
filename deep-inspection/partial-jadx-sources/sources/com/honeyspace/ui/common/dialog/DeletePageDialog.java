package com.honeyspace.ui.common.dialog;

import android.app.AlertDialog;
import android.app.Dialog;
import android.app.DialogFragment;
import android.content.DialogInterface;
import android.os.Bundle;
import android.view.ContextThemeWrapper;
import com.honeyspace.ui.common.R;
import gi.k;
import java.lang.ref.WeakReference;
import kotlin.jvm.internal.f;
import mm.d;
import mm.n;

/* JADX INFO: loaded from: classes2.dex */
public final class DeletePageDialog extends DialogFragment implements DialogInterface.OnClickListener {
    public static final Companion Companion = new Companion(null);
    private static WeakReference<DialogFragment> dialogFragment;
    private final d deleteButtonTextColor$delegate = k.G(new DeletePageDialog$deleteButtonTextColor$2(this));
    private um.a deletePageAction = DeletePageDialog$deletePageAction$1.INSTANCE;
    private um.a cancelAction = DeletePageDialog$cancelAction$1.INSTANCE;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final n closeDialog() {
            DialogFragment dialogFragment;
            WeakReference weakReference = DeletePageDialog.dialogFragment;
            if (weakReference == null || (dialogFragment = (DialogFragment) weakReference.get()) == null) {
                return null;
            }
            dialogFragment.dismissAllowingStateLoss();
            return n.f17980a;
        }

        public final boolean isDialogActive() {
            DialogFragment dialogFragment;
            Dialog dialog;
            WeakReference weakReference = DeletePageDialog.dialogFragment;
            if (weakReference == null || (dialogFragment = (DialogFragment) weakReference.get()) == null || (dialog = dialogFragment.getDialog()) == null) {
                return false;
            }
            return dialog.isShowing();
        }
    }

    private final int getDeleteButtonTextColor() {
        return ((Number) this.deleteButtonTextColor$delegate.getValue()).intValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreateDialog$lambda$1$lambda$0(AlertDialog alertDialog, DeletePageDialog deletePageDialog, DialogInterface dialogInterface) {
        k.m(deletePageDialog, "this$0");
        alertDialog.getButton(-1).setTextColor(deletePageDialog.getDeleteButtonTextColor());
    }

    public final DeletePageDialog doOnCancel(um.a aVar) {
        k.m(aVar, "callback");
        this.cancelAction = aVar;
        return this;
    }

    public final DeletePageDialog doOnDelete(um.a aVar) {
        k.m(aVar, "callback");
        this.deletePageAction = aVar;
        return this;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i6) {
        if (i6 == -2) {
            this.cancelAction.mo181invoke();
        } else {
            if (i6 != -1) {
                return;
            }
            this.deletePageAction.mo181invoke();
        }
    }

    @Override // android.app.DialogFragment
    public Dialog onCreateDialog(Bundle bundle) {
        dialogFragment = new WeakReference<>(this);
        AlertDialog alertDialogCreate = new AlertDialog.Builder(new ContextThemeWrapper(getActivity(), R.style.Theme_AppCompat_DayNight_Dialog_Alert)).setMessage(R.string.delete_page_popup_msg).setPositiveButton(R.string.remove_popup_positive, this).setNegativeButton(R.string.cancel, this).setCancelable(true).create();
        k.k(alertDialogCreate, "null cannot be cast to non-null type android.app.Dialog");
        alertDialogCreate.setOnShowListener(new a(alertDialogCreate, this, 0));
        return alertDialogCreate;
    }
}
