package y0;

import android.view.View;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public final class j1 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final WeakReference f25867a;

    public j1(View view) {
        this.f25867a = new WeakReference(view);
    }

    public final void a(float f10) {
        View view = (View) this.f25867a.get();
        if (view != null) {
            view.animate().alpha(f10);
        }
    }

    public final void b() {
        View view = (View) this.f25867a.get();
        if (view != null) {
            view.animate().cancel();
        }
    }

    public final void c(long j10) {
        View view = (View) this.f25867a.get();
        if (view != null) {
            view.animate().setDuration(j10);
        }
    }

    public final void d(k1 k1Var) {
        View view = (View) this.f25867a.get();
        if (view != null) {
            if (k1Var != null) {
                view.animate().setListener(new h1(this, k1Var, view));
            } else {
                view.animate().setListener(null);
            }
        }
    }

    public final void e(float f10) {
        View view = (View) this.f25867a.get();
        if (view != null) {
            view.animate().translationY(f10);
        }
    }
}
