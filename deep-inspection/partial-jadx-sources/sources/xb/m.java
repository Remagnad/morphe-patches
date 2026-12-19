package xb;

import android.animation.Animator;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyState;

/* JADX INFO: loaded from: classes2.dex */
public final class m implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ m0 f25347e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f25348h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.z f25349i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ long f25350j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ boolean f25351k;

    public m(m0 m0Var, boolean z2, kotlin.jvm.internal.z zVar, long j10, boolean z3) {
        this.f25347e = m0Var;
        this.f25348h = z2;
        this.f25349i = zVar;
        this.f25350j = j10;
        this.f25351k = z3;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        gi.k.m(animator, "animator");
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        gi.k.m(animator, "animator");
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        gi.k.m(animator, "animator");
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        gi.k.m(animator, "animator");
        kotlin.jvm.internal.z zVar = this.f25349i;
        m0 m0Var = this.f25347e;
        boolean z2 = this.f25348h;
        LogTagBuildersKt.info(m0Var, "doOnStart " + (z2 ? m0Var.f25370z : (HoneyState) zVar.f16619e));
        m0Var.k(z2 ? m0Var.f25370z : (HoneyState) zVar.f16619e, this.f25350j, this.f25351k);
    }
}
