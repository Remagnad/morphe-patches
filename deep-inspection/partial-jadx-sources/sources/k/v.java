package k;

import android.widget.PopupWindow;
import androidx.appcompat.widget.d2;
import androidx.appcompat.widget.f2;

/* JADX INFO: loaded from: classes.dex */
public final class v implements PopupWindow.OnDismissListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f15982e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ Object f15983h;

    public /* synthetic */ v(int i6, Object obj) {
        this.f15982e = i6;
        this.f15983h = obj;
    }

    @Override // android.widget.PopupWindow.OnDismissListener
    public final void onDismiss() {
        int i6 = this.f15982e;
        Object obj = this.f15983h;
        switch (i6) {
            case 0:
                ((x) obj).c();
                break;
            default:
                d2 d2Var = ((f2) obj).f1031e;
                if (d2Var != null) {
                    d2Var.a();
                }
                break;
        }
    }
}
