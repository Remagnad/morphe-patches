package androidx.fragment.app;

import android.view.View;
import android.view.ViewGroup;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class j0 implements View.OnAttachStateChangeListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f2147e = 1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ f1 f2148h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ Object f2149i;

    public j0(k0 k0Var, f1 f1Var) {
        this.f2149i = k0Var;
        this.f2148h = f1Var;
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewAttachedToWindow(View view) {
        int i6 = this.f2147e;
        Object obj = this.f2149i;
        switch (i6) {
            case 0:
                f1 f1Var = this.f2148h;
                Fragment fragment = f1Var.f2098c;
                f1Var.j();
                v1.g((ViewGroup) fragment.mView.getParent(), ((k0) obj).f2154e).e();
                break;
            default:
                View view2 = (View) obj;
                view2.removeOnAttachStateChangeListener(this);
                WeakHashMap weakHashMap = y0.y0.f25901a;
                y0.o0.c(view2);
                break;
        }
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewDetachedFromWindow(View view) {
    }

    public j0(f1 f1Var, View view) {
        this.f2148h = f1Var;
        this.f2149i = view;
    }
}
