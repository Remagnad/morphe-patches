package r3;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.View;
import android.widget.LinearLayout;
import androidx.appcompat.widget.d4;
import java.util.WeakHashMap;
import y0.k0;
import y0.y0;

/* JADX INFO: loaded from: classes.dex */
public final class h extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f21136e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f21137h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final View f21138i;

    public h(LinearLayout linearLayout, boolean z2) {
        this.f21136e = 1;
        this.f21137h = z2;
        this.f21138i = linearLayout;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        int i6 = this.f21136e;
        View view = this.f21138i;
        switch (i6) {
            case 0:
                d4 d4Var = y.f21186a;
                view.setTransitionAlpha(1.0f);
                if (this.f21137h) {
                    view.setLayerType(0, null);
                }
                break;
            default:
                gi.k.m(animator, "animation");
                view.setVisibility(this.f21137h ? 0 : 8);
                view.setAlpha(1.0f);
                view.setTranslationX(0.0f);
                view.setTranslationY(0.0f);
                break;
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        int i6 = this.f21136e;
        View view = this.f21138i;
        switch (i6) {
            case 0:
                WeakHashMap weakHashMap = y0.f25901a;
                if (k0.h(view) && view.getLayerType() == 0) {
                    this.f21137h = true;
                    view.setLayerType(2, null);
                    break;
                }
                break;
            default:
                gi.k.m(animator, "animation");
                if (this.f21137h) {
                    view.setVisibility(0);
                }
                break;
        }
    }

    public h(View view) {
        this.f21136e = 0;
        this.f21137h = false;
        this.f21138i = view;
    }
}
