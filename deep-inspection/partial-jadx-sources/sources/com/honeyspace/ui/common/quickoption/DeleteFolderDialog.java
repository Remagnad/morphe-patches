package com.honeyspace.ui.common.quickoption;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.app.DialogFragment;
import android.app.FragmentTransaction;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.Configuration;
import android.os.Bundle;
import android.view.ContextThemeWrapper;
import ca.z;
import com.honeyspace.common.log.SALogging;
import com.honeyspace.common.utils.ConfigChecker;
import com.honeyspace.ui.common.R;
import gi.k;
import java.lang.ref.WeakReference;
import kotlin.jvm.internal.f;
import mm.d;

/* JADX INFO: loaded from: classes2.dex */
public final class DeleteFolderDialog extends DialogFragment implements DialogInterface.OnClickListener {
    private static final String FRAGMENT_TAG = "DeleteFolderDialog";
    private static final String KEY_MESSAGE = "message";
    private static WeakReference<DialogFragment> dialogFragment;
    private static Runnable removeFolderTask;
    private ConfigChecker configChecker;
    private String message;
    private final d saLogging$delegate = k.G(new DeleteFolderDialog$saLogging$2(this));
    public static final Companion Companion = new Companion(null);
    private static String screenId = "";

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final Void closeDialog() {
            DialogFragment dialogFragment;
            WeakReference weakReference = DeleteFolderDialog.dialogFragment;
            if (weakReference == null || (dialogFragment = (DialogFragment) weakReference.get()) == null) {
                return null;
            }
            dialogFragment.dismiss();
            return null;
        }

        public final FragmentTransaction createAndShow(Activity activity, String str, Runnable runnable) {
            DialogFragment dialogFragment;
            k.m(activity, "activity");
            k.m(str, DeleteFolderDialog.KEY_MESSAGE);
            k.m(runnable, "_removeFolderTask");
            FragmentTransaction fragmentTransactionBeginTransaction = activity.getFragmentManager().beginTransaction();
            WeakReference weakReference = DeleteFolderDialog.dialogFragment;
            if (weakReference != null && (dialogFragment = (DialogFragment) weakReference.get()) != null) {
                dialogFragment.dismiss();
            }
            DeleteFolderDialog deleteFolderDialog = new DeleteFolderDialog();
            Bundle bundle = new Bundle();
            bundle.putString(DeleteFolderDialog.KEY_MESSAGE, str);
            deleteFolderDialog.setArguments(bundle);
            fragmentTransactionBeginTransaction.add(deleteFolderDialog, DeleteFolderDialog.FRAGMENT_TAG);
            fragmentTransactionBeginTransaction.commitAllowingStateLoss();
            DeleteFolderDialog.dialogFragment = new WeakReference(deleteFolderDialog);
            DeleteFolderDialog.removeFolderTask = runnable;
            return fragmentTransactionBeginTransaction;
        }

        public final boolean isDialogActive() {
            DialogFragment dialogFragment;
            Dialog dialog;
            WeakReference weakReference = DeleteFolderDialog.dialogFragment;
            if (weakReference == null || (dialogFragment = (DialogFragment) weakReference.get()) == null || (dialog = dialogFragment.getDialog()) == null) {
                return false;
            }
            return dialog.isShowing();
        }

        public final void setScreenId(String str) {
            k.m(str, "screenIdForQuickOption");
            DeleteFolderDialog.screenId = str;
        }
    }

    private final SALogging getSaLogging() {
        return (SALogging) this.saLogging$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreateDialog$lambda$1$lambda$0(DeleteFolderDialog deleteFolderDialog, DialogInterface dialogInterface) {
        k.m(deleteFolderDialog, "this$0");
        k.m(dialogInterface, "dialogInterface");
        ((AlertDialog) dialogInterface).getButton(-1).setTextColor(deleteFolderDialog.getResources().getColor(R.color.dialog_functional_confirm_text_color));
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i6) {
        if (i6 != -1) {
            SALogging saLogging = getSaLogging();
            Context context = getContext();
            k.l(context, "context");
            SALogging.insertEventLog$default(saLogging, context, screenId, SALogging.Constants.Event.CANCEL_DELETE_FOLDER_POPUP, 0L, null, null, 56, null);
            return;
        }
        Runnable runnable = removeFolderTask;
        if (runnable != null) {
            runnable.run();
        }
        SALogging saLogging2 = getSaLogging();
        Context context2 = getContext();
        k.l(context2, "context");
        SALogging.insertEventLog$default(saLogging2, context2, screenId, SALogging.Constants.Event.OK_DELETE_FOLDER_POPUP, 0L, null, null, 56, null);
    }

    @Override // android.app.Fragment, android.content.ComponentCallbacks
    public void onConfigurationChanged(Configuration configuration) {
        k.m(configuration, "newConfig");
        super.onConfigurationChanged(configuration);
        ConfigChecker configChecker = this.configChecker;
        if (configChecker == null) {
            k.Z("configChecker");
            throw null;
        }
        if (!configChecker.isDarkModeChanged(configuration) || getActivity() == null) {
            return;
        }
        Companion.closeDialog();
    }

    @Override // android.app.DialogFragment, android.app.Fragment
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        Configuration configuration = getResources().getConfiguration();
        k.l(configuration, "resources.configuration");
        this.configChecker = new ConfigChecker(configuration);
        String string = getArguments().getString(KEY_MESSAGE);
        if (string == null) {
            string = "";
        }
        this.message = string;
    }

    @Override // android.app.DialogFragment
    public Dialog onCreateDialog(Bundle bundle) {
        AlertDialog.Builder title = new AlertDialog.Builder(new ContextThemeWrapper(getActivity(), R.style.Theme_AppCompat_DayNight_Dialog_Alert)).setTitle(R.string.quick_option_delete_folder_alert_title);
        String str = this.message;
        if (str == null) {
            k.Z(KEY_MESSAGE);
            throw null;
        }
        AlertDialog alertDialogCreate = title.setMessage(str).setPositiveButton(R.string.remove_popup_positive, this).setNegativeButton(R.string.cancel, this).create();
        alertDialogCreate.setOnShowListener(new z(this, 1));
        return alertDialogCreate;
    }

    @Override // android.app.DialogFragment, android.content.DialogInterface.OnDismissListener
    public void onDismiss(DialogInterface dialogInterface) {
        if (dialogInterface != null) {
            super.onDismiss(dialogInterface);
        }
        removeFolderTask = null;
        dialogFragment = null;
    }
}
