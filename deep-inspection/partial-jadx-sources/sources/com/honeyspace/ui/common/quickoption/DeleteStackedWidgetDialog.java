package com.honeyspace.ui.common.quickoption;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.app.DialogFragment;
import android.app.FragmentTransaction;
import android.content.DialogInterface;
import android.content.res.Configuration;
import android.os.Bundle;
import android.view.ContextThemeWrapper;
import ca.z;
import com.honeyspace.common.utils.ConfigChecker;
import com.honeyspace.ui.common.R;
import gi.k;
import java.lang.ref.WeakReference;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class DeleteStackedWidgetDialog extends DialogFragment implements DialogInterface.OnClickListener {
    public static final Companion Companion = new Companion(null);
    private static final String FRAGMENT_TAG = "DeleteStackedWidgetDialog";
    private static final String KEY_MESSAGE = "message";
    private static WeakReference<DialogFragment> dialogFragment;
    private static Runnable removeStackedWidgetTask;
    private ConfigChecker configChecker;
    private String message;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }

        public final Void closeDialog() {
            DialogFragment dialogFragment;
            WeakReference weakReference = DeleteStackedWidgetDialog.dialogFragment;
            if (weakReference == null || (dialogFragment = (DialogFragment) weakReference.get()) == null) {
                return null;
            }
            dialogFragment.dismiss();
            return null;
        }

        public final FragmentTransaction createAndShow(Activity activity, String str, Runnable runnable) {
            DialogFragment dialogFragment;
            k.m(activity, "activity");
            k.m(str, DeleteStackedWidgetDialog.KEY_MESSAGE);
            k.m(runnable, "_removeStackedWidgetTask");
            FragmentTransaction fragmentTransactionBeginTransaction = activity.getFragmentManager().beginTransaction();
            WeakReference weakReference = DeleteStackedWidgetDialog.dialogFragment;
            if (weakReference != null && (dialogFragment = (DialogFragment) weakReference.get()) != null) {
                dialogFragment.dismiss();
            }
            DeleteStackedWidgetDialog deleteStackedWidgetDialog = new DeleteStackedWidgetDialog();
            Bundle bundle = new Bundle();
            bundle.putString(DeleteStackedWidgetDialog.KEY_MESSAGE, str);
            deleteStackedWidgetDialog.setArguments(bundle);
            fragmentTransactionBeginTransaction.add(deleteStackedWidgetDialog, DeleteStackedWidgetDialog.FRAGMENT_TAG);
            fragmentTransactionBeginTransaction.commitAllowingStateLoss();
            DeleteStackedWidgetDialog.dialogFragment = new WeakReference(deleteStackedWidgetDialog);
            DeleteStackedWidgetDialog.removeStackedWidgetTask = runnable;
            return fragmentTransactionBeginTransaction;
        }

        public final boolean isDialogActive() {
            DialogFragment dialogFragment;
            Dialog dialog;
            WeakReference weakReference = DeleteStackedWidgetDialog.dialogFragment;
            if (weakReference == null || (dialogFragment = (DialogFragment) weakReference.get()) == null || (dialog = dialogFragment.getDialog()) == null) {
                return false;
            }
            return dialog.isShowing();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void onCreateDialog$lambda$1$lambda$0(DeleteStackedWidgetDialog deleteStackedWidgetDialog, DialogInterface dialogInterface) {
        k.m(deleteStackedWidgetDialog, "this$0");
        k.m(dialogInterface, "dialogInterface");
        ((AlertDialog) dialogInterface).getButton(-1).setTextColor(deleteStackedWidgetDialog.getResources().getColor(R.color.dialog_functional_confirm_text_color));
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i6) {
        Runnable runnable;
        if (i6 != -1 || (runnable = removeStackedWidgetTask) == null) {
            return;
        }
        runnable.run();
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
        AlertDialog.Builder builder = new AlertDialog.Builder(new ContextThemeWrapper(getActivity(), R.style.Theme_AppCompat_DayNight_Dialog_Alert));
        String str = this.message;
        if (str == null) {
            k.Z(KEY_MESSAGE);
            throw null;
        }
        AlertDialog alertDialogCreate = builder.setMessage(str).setPositiveButton(R.string.quick_option_remove_shortcut, this).setNegativeButton(R.string.cancel, this).create();
        alertDialogCreate.setOnShowListener(new z(this, 2));
        return alertDialogCreate;
    }

    @Override // android.app.DialogFragment, android.content.DialogInterface.OnDismissListener
    public void onDismiss(DialogInterface dialogInterface) {
        if (dialogInterface != null) {
            super.onDismiss(dialogInterface);
        }
        removeStackedWidgetTask = null;
        dialogFragment = null;
    }
}
