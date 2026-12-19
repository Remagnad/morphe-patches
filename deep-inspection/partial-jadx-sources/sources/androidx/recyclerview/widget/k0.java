package androidx.recyclerview.widget;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.util.Log;
import android.view.View;
import android.view.animation.PathInterpolator;

/* JADX INFO: loaded from: classes.dex */
public final class k0 implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float f3267e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final float f3268h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final float f3269i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final float f3270j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final t2 f3271k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f3272l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ValueAnimator f3273m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f3274n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public float f3275o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public float f3276p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f3277q = false;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f3278r = false;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public float f3279s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final /* synthetic */ int f3280t;

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public final /* synthetic */ t2 f3281u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final /* synthetic */ n0 f3282v;

    public k0(n0 n0Var, t2 t2Var, int i6, float f10, float f11, float f12, float f13, int i10, t2 t2Var2) {
        this.f3282v = n0Var;
        this.f3280t = i10;
        this.f3281u = t2Var2;
        PathInterpolator pathInterpolator = new PathInterpolator(0.22f, 0.25f, 0.0f, 1.0f);
        this.f3272l = i6;
        this.f3271k = t2Var;
        this.f3267e = f10;
        this.f3268h = f11;
        this.f3269i = f12;
        this.f3270j = f13;
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(0.0f, 1.0f);
        this.f3273m = valueAnimatorOfFloat;
        valueAnimatorOfFloat.setInterpolator(pathInterpolator);
        valueAnimatorOfFloat.addUpdateListener(new b0(1, this));
        valueAnimatorOfFloat.setTarget(t2Var.itemView);
        valueAnimatorOfFloat.addListener(this);
        this.f3279s = 0.0f;
    }

    public final void a(Animator animator) {
        if (!this.f3278r) {
            this.f3271k.setIsRecyclable(true);
        }
        this.f3278r = true;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        this.f3279s = 1.0f;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        a(animator);
        Log.i("ItemTouchHelper", "select: *** Start RecoverAnimation$onAnimationEnd ***");
        if (this.f3277q) {
            Log.i("ItemTouchHelper", "select: *** End RecoverAnimation$onAnimationEnd *** return #1");
            return;
        }
        StringBuilder sb2 = new StringBuilder("select$onAnimationEnd: swipeDir = ");
        int i6 = this.f3280t;
        sb2.append(i6);
        Log.i("ItemTouchHelper", sb2.toString());
        n0 n0Var = this.f3282v;
        t2 t2Var = this.f3281u;
        if (i6 <= 0) {
            Log.i("ItemTouchHelper", "select$onAnimationEnd: #2 call mCallback.clearView(mRecyclerView = " + n0Var.f3321r + ", prevSelected = " + t2Var + ")");
            n0Var.f3316m.a(n0Var.f3321r, t2Var);
        } else if (t2Var.itemView.isAttachedToWindow()) {
            n0Var.f3304a.add(t2Var.itemView);
            this.f3274n = true;
            if (i6 > 0) {
                Log.i("ItemTouchHelper", "select$onAnimationEnd: postDispatchSwipe #4");
                n0Var.f3321r.post(new a.b(n0Var, this, i6, 6));
            } else {
                Log.i("ItemTouchHelper", "select$onAnimationEnd: swipeDir <= 0 #5 do nothing");
            }
        } else {
            Log.i("ItemTouchHelper", "select$onAnimationEnd: #3 call mCallback.clearView(mRecyclerView = " + n0Var.f3321r + ", prevSelected = " + t2Var + ")");
            n0Var.f3316m.a(n0Var.f3321r, t2Var);
        }
        View view = n0Var.w;
        View view2 = t2Var.itemView;
        if (view == view2) {
            n0Var.s(view2);
        }
        Log.i("ItemTouchHelper", "select: *** End RecoverAnimation$onAnimationEnd *** #6");
    }

    @Override // android.animation.Animator.AnimatorListener
    public final /* bridge */ /* synthetic */ void onAnimationRepeat(Animator animator) {
    }

    @Override // android.animation.Animator.AnimatorListener
    public final /* bridge */ /* synthetic */ void onAnimationStart(Animator animator) {
    }
}
