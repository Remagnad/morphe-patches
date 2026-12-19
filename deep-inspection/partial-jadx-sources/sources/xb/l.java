package xb;

import android.animation.Animator;
import android.os.Trace;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.common.utils.DeviceType;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.sdk.HoneyState;

/* JADX INFO: loaded from: classes2.dex */
public final class l implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ m0 f25342e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ kotlin.jvm.internal.z f25343h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f25344i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ int f25345j;

    public l(m0 m0Var, kotlin.jvm.internal.z zVar, boolean z2, int i6) {
        this.f25342e = m0Var;
        this.f25343h = zVar;
        this.f25344i = z2;
        this.f25345j = i6;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        gi.k.m(animator, "animator");
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        HoneyState honeyState;
        gi.k.m(animator, "animator");
        m0 m0Var = this.f25342e;
        h hVar = m0Var.A;
        boolean z2 = false;
        if (hVar != null && hVar.f25329d) {
            z2 = true;
        }
        kotlin.jvm.internal.z zVar = this.f25343h;
        if (!z2 || hVar == null || (honeyState = hVar.f25327b) == null) {
            honeyState = (HoneyState) zVar.f16619e;
        }
        boolean z3 = this.f25344i;
        LogTagBuildersKt.info(m0Var, "doOnEnd " + (z3 ? m0Var.f25370z : honeyState));
        m0Var.doOnStateChangeEnd(z3 ? m0Var.f25370z : honeyState);
        if (DeviceType.Companion.getIS_DEBUG_DEVICE() && gi.k.d(honeyState, HomeScreen.Edit.INSTANCE)) {
            Trace.endAsyncSection("[HS] EnterEditMode", this.f25345j);
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        gi.k.m(animator, "animator");
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        gi.k.m(animator, "animator");
    }
}
