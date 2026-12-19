package x6;

import android.os.Handler;
import android.view.View;
import android.view.ViewTreeObserver;
import android.widget.LinearLayout;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class i implements View.OnAttachStateChangeListener, ViewTreeObserver.OnGlobalLayoutListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final WeakReference f25182e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final WeakReference f25183h;

    public i(o oVar, LinearLayout linearLayout) {
        this.f25182e = new WeakReference(oVar);
        this.f25183h = new WeakReference(linearLayout);
    }

    public final void a() {
        WeakReference weakReference = this.f25183h;
        if (weakReference.get() != null) {
            ((View) weakReference.get()).removeOnAttachStateChangeListener(this);
            View view = (View) weakReference.get();
            if (view != null) {
                view.getViewTreeObserver().removeOnGlobalLayoutListener(this);
            }
        }
        weakReference.clear();
        this.f25182e.clear();
    }

    @Override // android.view.ViewTreeObserver.OnGlobalLayoutListener
    public final void onGlobalLayout() {
        boolean z2;
        WeakReference weakReference = this.f25182e;
        if (weakReference.get() == null) {
            a();
            z2 = true;
        } else {
            z2 = false;
        }
        if (z2) {
            return;
        }
        m mVar = (m) weakReference.get();
        Handler handler = m.f25196q;
        mVar.getClass();
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewAttachedToWindow(View view) {
        boolean z2;
        if (this.f25182e.get() == null) {
            a();
            z2 = true;
        } else {
            z2 = false;
        }
        if (z2 || view == null) {
            return;
        }
        view.getViewTreeObserver().addOnGlobalLayoutListener(this);
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewDetachedFromWindow(View view) {
        boolean z2;
        if (this.f25182e.get() == null) {
            a();
            z2 = true;
        } else {
            z2 = false;
        }
        if (z2 || view == null) {
            return;
        }
        view.getViewTreeObserver().removeOnGlobalLayoutListener(this);
    }
}
