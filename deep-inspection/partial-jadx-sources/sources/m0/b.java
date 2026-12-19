package m0;

import android.animation.Animator;
import gi.k;

/* JADX INFO: loaded from: classes.dex */
public abstract class b {
    public static final void a(Animator animator, Animator.AnimatorPauseListener animatorPauseListener) {
        k.m(animator, "animator");
        k.m(animatorPauseListener, "listener");
        animator.addPauseListener(animatorPauseListener);
    }
}
