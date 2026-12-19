package com.honeyspace.ui.common.bnr;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.app.DialogFragment;
import android.app.FragmentManager;
import android.app.FragmentTransaction;
import android.content.DialogInterface;
import android.os.Bundle;
import android.util.Log;
import com.honeyspace.ui.common.R;
import gi.k;
import kotlin.jvm.internal.f;

/* JADX INFO: loaded from: classes2.dex */
public final class DenyListAppDialog extends DialogFragment implements DialogInterface.OnClickListener {
    public static final Companion Companion = new Companion(null);
    private static final String FRAGMENT_TAG = "DenyListAppDialog";

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(f fVar) {
            this();
        }
    }

    private final boolean isActive(FragmentManager fragmentManager) {
        return (fragmentManager != null ? fragmentManager.findFragmentByTag(FRAGMENT_TAG) : null) != null;
    }

    public final void createAndShow(FragmentManager fragmentManager) {
        k.m(fragmentManager, "fragmentManager");
        if (isActive(fragmentManager)) {
            return;
        }
        FragmentTransaction fragmentTransactionBeginTransaction = fragmentManager.beginTransaction();
        fragmentTransactionBeginTransaction.add(this, FRAGMENT_TAG);
        fragmentTransactionBeginTransaction.commitAllowingStateLoss();
    }

    @Override // android.content.DialogInterface.OnClickListener
    public void onClick(DialogInterface dialogInterface, int i6) {
        Log.d(FRAGMENT_TAG, "Press OK button.");
    }

    @Override // android.app.DialogFragment
    public Dialog onCreateDialog(Bundle bundle) {
        Activity activity = getActivity();
        k.l(activity, "activity");
        AlertDialog.Builder builder = new AlertDialog.Builder(activity);
        builder.setTitle(getResources().getString(R.string.apps_from_unknown_sources_dialog_title));
        builder.setMessage(getResources().getString(R.string.deny_list_dialog_text));
        builder.setPositiveButton(R.string.f6494ok, this);
        return builder.create();
    }
}
