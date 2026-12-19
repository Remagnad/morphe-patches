package com.honeyspace.ui.common.folderlock;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.app.DialogFragment;
import android.app.FragmentTransaction;
import android.content.DialogInterface;
import android.os.Bundle;
import android.view.KeyEvent;
import com.honeyspace.ui.common.R;
import gi.k;
import java.lang.ref.WeakReference;
import kotlin.jvm.internal.f;
import um.c;

/* JADX INFO: loaded from: classes2.dex */
public final class LockConfirmDialog extends DialogFragment implements DialogInterface.OnClickListener {
    private static final String FRAGMENT_TAG = "LockConfirmDialog";
    private static WeakReference<DialogFragment> dialogFragment;
    public static final Companion Companion = new Companion(null);
    private static c doOnClicked = LockConfirmDialog$Companion$doOnClicked$1.INSTANCE;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final Void closeDialog() {
            DialogFragment dialogFragment;
            WeakReference weakReference = LockConfirmDialog.dialogFragment;
            if (weakReference == null || (dialogFragment = (DialogFragment) weakReference.get()) == null) {
                return null;
            }
            dialogFragment.dismiss();
            return null;
        }

        public final FragmentTransaction createAndShow(Activity activity, c cVar) {
            DialogFragment dialogFragment;
            k.m(activity, "activity");
            k.m(cVar, "_doOnClicked");
            FragmentTransaction fragmentTransactionBeginTransaction = activity.getFragmentManager().beginTransaction();
            WeakReference weakReference = LockConfirmDialog.dialogFragment;
            if (weakReference != null && (dialogFragment = (DialogFragment) weakReference.get()) != null) {
                dialogFragment.dismiss();
            }
            LockConfirmDialog lockConfirmDialog = new LockConfirmDialog();
            fragmentTransactionBeginTransaction.add(lockConfirmDialog, LockConfirmDialog.FRAGMENT_TAG);
            fragmentTransactionBeginTransaction.commitAllowingStateLoss();
            LockConfirmDialog.dialogFragment = new WeakReference(lockConfirmDialog);
            LockConfirmDialog.doOnClicked = cVar;
            return fragmentTransactionBeginTransaction;
        }

        public final boolean isDialogActive() {
            DialogFragment dialogFragment;
            Dialog dialog;
            WeakReference weakReference = LockConfirmDialog.dialogFragment;
            if (weakReference == null || (dialogFragment = (DialogFragment) weakReference.get()) == null || (dialog = dialogFragment.getDialog()) == null) {
                return false;
            }
            return dialog.isShowing();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean onCreateDialog$lambda$1$lambda$0(DialogInterface dialogInterface, int i6, KeyEvent keyEvent) {
        return i6 == 4 && keyEvent.getRepeatCount() == 0;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i6) {
        c cVar = doOnClicked;
        if (cVar != null) {
            cVar.invoke(Boolean.valueOf(i6 == -2));
        }
    }

    @Override // android.app.DialogFragment
    public Dialog onCreateDialog(Bundle bundle) {
        AlertDialog alertDialogCreate = new AlertDialog.Builder(getActivity(), R.style.Theme_AppCompat_DayNight_Dialog_Alert).setMessage(R.string.after_moving_this_app_out_of_eclipsis).setPositiveButton(R.string.lock, this).setNegativeButton(R.string.unlock, this).create();
        alertDialogCreate.setCanceledOnTouchOutside(false);
        alertDialogCreate.setOnKeyListener(new DialogInterface.OnKeyListener() { // from class: com.honeyspace.ui.common.folderlock.a
            @Override // android.content.DialogInterface.OnKeyListener
            public final boolean onKey(DialogInterface dialogInterface, int i6, KeyEvent keyEvent) {
                return LockConfirmDialog.onCreateDialog$lambda$1$lambda$0(dialogInterface, i6, keyEvent);
            }
        });
        return alertDialogCreate;
    }

    @Override // android.app.DialogFragment, android.content.DialogInterface.OnDismissListener
    public void onDismiss(DialogInterface dialogInterface) {
        if (dialogInterface != null) {
            super.onDismiss(dialogInterface);
        }
        doOnClicked = null;
        dialogFragment = null;
    }
}
