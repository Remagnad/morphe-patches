package m4;

import a4.j;
import android.animation.Animator;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.graphics.PointF;
import android.view.Choreographer;
import java.util.Iterator;
import java.util.concurrent.CopyOnWriteArraySet;

/* JADX INFO: loaded from: classes.dex */
public final class c extends ValueAnimator implements Choreographer.FrameCallback {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public j f17425p;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final CopyOnWriteArraySet f17416e = new CopyOnWriteArraySet();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final CopyOnWriteArraySet f17417h = new CopyOnWriteArraySet();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f17418i = 1.0f;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public boolean f17419j = false;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f17420k = 0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public float f17421l = 0.0f;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f17422m = 0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public float f17423n = -2.1474836E9f;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public float f17424o = 2.1474836E9f;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f17426q = false;

    @Override // android.animation.Animator
    /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
    public final void addListener(Animator.AnimatorListener animatorListener) {
        this.f17417h.add(animatorListener);
    }

    @Override // android.animation.ValueAnimator
    /* JADX INFO: renamed from: b, reason: merged with bridge method [inline-methods] */
    public final void addUpdateListener(ValueAnimator.AnimatorUpdateListener animatorUpdateListener) {
        this.f17416e.add(animatorUpdateListener);
    }

    public final float c() {
        j jVar = this.f17425p;
        if (jVar == null) {
            return 0.0f;
        }
        float f10 = this.f17424o;
        return f10 == 2.1474836E9f ? jVar.f95l : f10;
    }

    @Override // android.animation.ValueAnimator, android.animation.Animator
    public final void cancel() {
        Iterator it = this.f17417h.iterator();
        while (it.hasNext()) {
            ((Animator.AnimatorListener) it.next()).onAnimationCancel(this);
        }
        g(f());
        k(true);
    }

    public final float d() {
        j jVar = this.f17425p;
        if (jVar == null) {
            return 0.0f;
        }
        float f10 = this.f17423n;
        return f10 == -2.1474836E9f ? jVar.f94k : f10;
    }

    @Override // android.view.Choreographer.FrameCallback
    public final void doFrame(long j10) {
        if (this.f17426q) {
            k(false);
            Choreographer.getInstance().postFrameCallback(this);
        }
        j jVar = this.f17425p;
        if (jVar == null || !this.f17426q) {
            return;
        }
        long j11 = this.f17420k;
        float fAbs = (j11 != 0 ? j10 - j11 : 0L) / ((1.0E9f / jVar.f96m) / Math.abs(this.f17418i));
        float f10 = this.f17421l;
        if (f()) {
            fAbs = -fAbs;
        }
        float f11 = f10 + fAbs;
        this.f17421l = f11;
        float fD = d();
        float fC = c();
        PointF pointF = e.f17428a;
        boolean z2 = !(f11 >= fD && f11 <= fC);
        this.f17421l = e.b(this.f17421l, d(), c());
        this.f17420k = j10;
        h();
        if (z2) {
            if (getRepeatCount() == -1 || this.f17422m < getRepeatCount()) {
                Iterator it = this.f17417h.iterator();
                while (it.hasNext()) {
                    ((Animator.AnimatorListener) it.next()).onAnimationRepeat(this);
                }
                this.f17422m++;
                if (getRepeatMode() == 2) {
                    this.f17419j = !this.f17419j;
                    this.f17418i = -this.f17418i;
                } else {
                    this.f17421l = f() ? c() : d();
                }
                this.f17420k = j10;
            } else {
                this.f17421l = this.f17418i < 0.0f ? d() : c();
                k(true);
                g(f());
            }
        }
        if (this.f17425p != null) {
            float f12 = this.f17421l;
            if (f12 < this.f17423n || f12 > this.f17424o) {
                throw new IllegalStateException(String.format("Frame must be [%f,%f]. It is %f", Float.valueOf(this.f17423n), Float.valueOf(this.f17424o), Float.valueOf(this.f17421l)));
            }
        }
        k9.a.w();
    }

    public final long e() {
        throw new UnsupportedOperationException("LottieAnimator does not support getStartDelay.");
    }

    public final boolean f() {
        return this.f17418i < 0.0f;
    }

    public final void g(boolean z2) {
        Iterator it = this.f17417h.iterator();
        while (it.hasNext()) {
            ((Animator.AnimatorListener) it.next()).onAnimationEnd(this, z2);
        }
    }

    @Override // android.animation.ValueAnimator
    public final float getAnimatedFraction() {
        float fD;
        float fC;
        float fD2;
        if (this.f17425p == null) {
            return 0.0f;
        }
        if (f()) {
            fD = c() - this.f17421l;
            fC = c();
            fD2 = d();
        } else {
            fD = this.f17421l - d();
            fC = c();
            fD2 = d();
        }
        return fD / (fC - fD2);
    }

    @Override // android.animation.ValueAnimator
    public final Object getAnimatedValue() {
        float f10;
        j jVar = this.f17425p;
        if (jVar == null) {
            f10 = 0.0f;
        } else {
            float f11 = this.f17421l;
            float f12 = jVar.f94k;
            f10 = (f11 - f12) / (jVar.f95l - f12);
        }
        return Float.valueOf(f10);
    }

    @Override // android.animation.ValueAnimator, android.animation.Animator
    public final long getDuration() {
        j jVar = this.f17425p;
        if (jVar == null) {
            return 0L;
        }
        return (long) jVar.b();
    }

    @Override // android.animation.ValueAnimator, android.animation.Animator
    public final /* bridge */ /* synthetic */ long getStartDelay() {
        e();
        throw null;
    }

    public final void h() {
        Iterator it = this.f17416e.iterator();
        while (it.hasNext()) {
            ((ValueAnimator.AnimatorUpdateListener) it.next()).onAnimationUpdate(this);
        }
    }

    @Override // android.animation.Animator
    /* JADX INFO: renamed from: i, reason: merged with bridge method [inline-methods] */
    public final void removeAllListeners() {
        this.f17417h.clear();
    }

    @Override // android.animation.ValueAnimator, android.animation.Animator
    public final boolean isRunning() {
        return this.f17426q;
    }

    @Override // android.animation.ValueAnimator
    /* JADX INFO: renamed from: j, reason: merged with bridge method [inline-methods] */
    public final void removeAllUpdateListeners() {
        this.f17416e.clear();
    }

    public final void k(boolean z2) {
        Choreographer.getInstance().removeFrameCallback(this);
        if (z2) {
            this.f17426q = false;
        }
    }

    @Override // android.animation.Animator
    /* JADX INFO: renamed from: l, reason: merged with bridge method [inline-methods] */
    public final void removeListener(Animator.AnimatorListener animatorListener) {
        this.f17417h.remove(animatorListener);
    }

    @Override // android.animation.ValueAnimator
    /* JADX INFO: renamed from: m, reason: merged with bridge method [inline-methods] */
    public final void removeUpdateListener(ValueAnimator.AnimatorUpdateListener animatorUpdateListener) {
        this.f17416e.remove(animatorUpdateListener);
    }

    public final ValueAnimator n(long j10) {
        throw new UnsupportedOperationException("LottieAnimator does not support setDuration.");
    }

    public final void o(float f10) {
        if (this.f17421l == f10) {
            return;
        }
        this.f17421l = e.b(f10, d(), c());
        this.f17420k = 0L;
        h();
    }

    public final void p(TimeInterpolator timeInterpolator) {
        throw new UnsupportedOperationException("LottieAnimator does not support setInterpolator.");
    }

    public final void q(float f10, float f11) {
        if (f10 > f11) {
            throw new IllegalArgumentException(String.format("minFrame (%s) must be <= maxFrame (%s)", Float.valueOf(f10), Float.valueOf(f11)));
        }
        j jVar = this.f17425p;
        float f12 = jVar == null ? -3.4028235E38f : jVar.f94k;
        float f13 = jVar == null ? Float.MAX_VALUE : jVar.f95l;
        float fB = e.b(f10, f12, f13);
        float fB2 = e.b(f11, f12, f13);
        if (fB == this.f17423n && fB2 == this.f17424o) {
            return;
        }
        this.f17423n = fB;
        this.f17424o = fB2;
        o((int) e.b(this.f17421l, fB, fB2));
    }

    public final void r(long j10) {
        throw new UnsupportedOperationException("LottieAnimator does not support setStartDelay.");
    }

    @Override // android.animation.ValueAnimator, android.animation.Animator
    public final /* bridge */ /* synthetic */ ValueAnimator setDuration(long j10) {
        n(j10);
        throw null;
    }

    @Override // android.animation.ValueAnimator, android.animation.Animator
    public final /* bridge */ /* synthetic */ void setInterpolator(TimeInterpolator timeInterpolator) {
        p(timeInterpolator);
        throw null;
    }

    @Override // android.animation.ValueAnimator
    public final void setRepeatMode(int i6) {
        super.setRepeatMode(i6);
        if (i6 == 2 || !this.f17419j) {
            return;
        }
        this.f17419j = false;
        this.f17418i = -this.f17418i;
    }

    @Override // android.animation.ValueAnimator, android.animation.Animator
    public final /* bridge */ /* synthetic */ void setStartDelay(long j10) {
        r(j10);
        throw null;
    }

    @Override // android.animation.ValueAnimator, android.animation.Animator
    public final /* bridge */ /* synthetic */ Animator setDuration(long j10) {
        n(j10);
        throw null;
    }
}
