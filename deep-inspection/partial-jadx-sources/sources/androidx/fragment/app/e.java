package androidx.fragment.app;

import android.widget.ListView;

/* JADX INFO: loaded from: classes.dex */
public final class e implements Runnable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2082e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f2083h;

    public /* synthetic */ e(int i6, Object obj) {
        this.f2082e = i6;
        this.f2083h = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int i6 = this.f2082e;
        Object obj = this.f2083h;
        switch (i6) {
            case 0:
                f fVar = (f) obj;
                fVar.f2088b.endViewTransition(fVar.f2089c);
                fVar.f2090d.a();
                break;
            case 1:
                DialogFragment dialogFragment = (DialogFragment) obj;
                dialogFragment.mOnDismissListener.onDismiss(dialogFragment.mDialog);
                break;
            case 2:
                ((x0) obj).y(true);
                break;
            default:
                ListView listView = ((ListFragment) obj).f2029k;
                listView.focusableViewAvailable(listView);
                break;
        }
    }
}
