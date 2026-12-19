package androidx.appcompat.widget;

import android.view.ViewTreeObserver;
import android.widget.PopupWindow;

/* JADX INFO: loaded from: classes.dex */
public final class k0 implements PopupWindow.OnDismissListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ ViewTreeObserver.OnGlobalLayoutListener f1123e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ l0 f1124h;

    public k0(l0 l0Var, k.e eVar) {
        this.f1124h = l0Var;
        this.f1123e = eVar;
    }

    @Override // android.widget.PopupWindow.OnDismissListener
    public final void onDismiss() {
        ViewTreeObserver viewTreeObserver = this.f1124h.K.getViewTreeObserver();
        if (viewTreeObserver != null) {
            viewTreeObserver.removeGlobalOnLayoutListener(this.f1123e);
        }
    }
}
