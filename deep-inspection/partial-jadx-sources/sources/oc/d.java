package oc;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.os.Trace;
import com.honeyspace.common.utils.DeviceType;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ e f18870e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f18871h;

    public d(e eVar, boolean z2) {
        this.f18870e = eVar;
        this.f18871h = z2;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator, boolean z2) {
        j jVar;
        gi.k.m(animator, "animation");
        k kVar = this.f18870e.f18880e;
        boolean z3 = this.f18871h;
        if (kVar != null && (jVar = kVar.f18892b) != null) {
            jVar.invoke(Boolean.valueOf(z3));
        }
        if (DeviceType.Companion.getIS_DEBUG_DEVICE() && z3) {
            Trace.endAsyncSection("[HS] OpenOverlayApps", 0);
        }
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        gi.k.m(animator, "animation");
        e eVar = this.f18870e;
        BuildersKt__Builders_commonKt.launch$default(eVar.f18879d, null, null, new c(eVar, this.f18871h, null), 3, null);
    }
}
