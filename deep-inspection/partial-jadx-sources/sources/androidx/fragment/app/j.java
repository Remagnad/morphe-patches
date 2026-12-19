package androidx.fragment.app;

import android.animation.Animator;
import android.animation.AnimatorInflater;
import android.content.Context;
import android.content.res.Resources;
import android.view.ViewGroup;
import android.view.animation.Animation;
import android.view.animation.AnimationUtils;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class j extends k {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f2144c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f2145d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public e0 f2146e;

    public j(u1 u1Var, u0.d dVar, boolean z2) {
        super(u1Var, dVar);
        this.f2145d = false;
        this.f2144c = z2;
    }

    /* JADX WARN: Code duplicated, block: B:76:0x00f7 A[Catch: RuntimeException -> 0x00fd, TRY_LEAVE, TryCatch #0 {RuntimeException -> 0x00fd, blocks: (B:74:0x00f1, B:76:0x00f7), top: B:87:0x00f1 }] */
    /* JADX WARN: Code duplicated, block: B:87:0x00f1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    public final e0 c(Context context) {
        int enterAnim;
        e0 e0Var;
        Animator animatorLoadAnimator;
        int iW;
        if (this.f2145d) {
            return this.f2146e;
        }
        u1 u1Var = this.f2152a;
        Fragment fragment = u1Var.f2210c;
        boolean z2 = false;
        boolean z3 = u1Var.f2208a == 2;
        int nextTransition = fragment.getNextTransition();
        if (this.f2144c) {
            enterAnim = z3 ? fragment.getPopEnterAnim() : fragment.getPopExitAnim();
        } else {
            enterAnim = z3 ? fragment.getEnterAnim() : fragment.getExitAnim();
        }
        fragment.setAnimations(0, 0, 0, 0);
        ViewGroup viewGroup = fragment.mContainer;
        e0 e0Var2 = null;
        if (viewGroup != null && viewGroup.getTag(R.id.visible_removing_fragment_view_tag) != null) {
            fragment.mContainer.setTag(R.id.visible_removing_fragment_view_tag, null);
        }
        ViewGroup viewGroup2 = fragment.mContainer;
        if (viewGroup2 == null || viewGroup2.getLayoutTransition() == null) {
            Animation animationOnCreateAnimation = fragment.onCreateAnimation(nextTransition, z3, enterAnim);
            if (animationOnCreateAnimation != null) {
                e0Var2 = new e0(animationOnCreateAnimation);
            } else {
                Animator animatorOnCreateAnimator = fragment.onCreateAnimator(nextTransition, z3, enterAnim);
                if (animatorOnCreateAnimator != null) {
                    e0Var2 = new e0(animatorOnCreateAnimator);
                } else {
                    if (enterAnim == 0 && nextTransition != 0) {
                        if (nextTransition == 4097) {
                            iW = z3 ? R.animator.fragment_open_enter : R.animator.fragment_open_exit;
                        } else if (nextTransition == 8194) {
                            iW = z3 ? R.animator.fragment_close_enter : R.animator.fragment_close_exit;
                        } else if (nextTransition == 8197) {
                            iW = z3 ? zl.b.W(context, android.R.attr.activityCloseEnterAnimation) : zl.b.W(context, android.R.attr.activityCloseExitAnimation);
                        } else if (nextTransition == 4099) {
                            iW = z3 ? R.animator.fragment_fade_enter : R.animator.fragment_fade_exit;
                        } else if (nextTransition != 4100) {
                            iW = -1;
                        } else {
                            iW = z3 ? zl.b.W(context, android.R.attr.activityOpenEnterAnimation) : zl.b.W(context, android.R.attr.activityOpenExitAnimation);
                        }
                        enterAnim = iW;
                    }
                    if (enterAnim != 0) {
                        boolean zEquals = "anim".equals(context.getResources().getResourceTypeName(enterAnim));
                        if (zEquals) {
                            try {
                                Animation animationLoadAnimation = AnimationUtils.loadAnimation(context, enterAnim);
                                if (animationLoadAnimation != null) {
                                    e0Var = new e0(animationLoadAnimation);
                                } else {
                                    z2 = true;
                                    if (!z2) {
                                        try {
                                            animatorLoadAnimator = AnimatorInflater.loadAnimator(context, enterAnim);
                                            if (animatorLoadAnimator != null) {
                                                e0Var = new e0(animatorLoadAnimator);
                                            }
                                        } catch (RuntimeException e3) {
                                            if (zEquals) {
                                                throw e3;
                                            }
                                            Animation animationLoadAnimation2 = AnimationUtils.loadAnimation(context, enterAnim);
                                            if (animationLoadAnimation2 != null) {
                                                e0Var2 = new e0(animationLoadAnimation2);
                                            }
                                        }
                                    }
                                }
                            } catch (Resources.NotFoundException e10) {
                                throw e10;
                            } catch (RuntimeException unused) {
                            }
                            e0Var2 = e0Var;
                        } else if (!z2) {
                            animatorLoadAnimator = AnimatorInflater.loadAnimator(context, enterAnim);
                            if (animatorLoadAnimator != null) {
                                e0Var = new e0(animatorLoadAnimator);
                                e0Var2 = e0Var;
                            }
                        }
                    }
                }
            }
        }
        this.f2146e = e0Var2;
        this.f2145d = true;
        return e0Var2;
    }
}
