package androidx.fragment.app;

import android.content.DialogInterface;

/* JADX INFO: loaded from: classes.dex */
public final class o implements DialogInterface.OnDismissListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ DialogFragment f2177e;

    public o(DialogFragment dialogFragment) {
        this.f2177e = dialogFragment;
    }

    @Override // android.content.DialogInterface.OnDismissListener
    public final void onDismiss(DialogInterface dialogInterface) {
        DialogFragment dialogFragment = this.f2177e;
        if (dialogFragment.mDialog != null) {
            dialogFragment.onDismiss(dialogFragment.mDialog);
        }
    }
}
