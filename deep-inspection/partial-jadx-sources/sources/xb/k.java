package xb;

import android.animation.Animator;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HoneyState;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class k implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f25337e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f25338h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ LogTag f25339i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ Object f25340j;

    public /* synthetic */ k(LogTag logTag, boolean z2, Object obj, int i6) {
        this.f25337e = i6;
        this.f25339i = logTag;
        this.f25338h = z2;
        this.f25340j = obj;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        switch (this.f25337e) {
            case 0:
                gi.k.m(animator, "animator");
                m0 m0Var = (m0) this.f25339i;
                LogTagBuildersKt.info(m0Var, "doOnCancel " + (this.f25338h ? m0Var.f25370z : (HoneyState) ((kotlin.jvm.internal.z) this.f25340j).f16619e));
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        switch (this.f25337e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                fd.k kVar = (fd.k) this.f25339i;
                kVar.f11082e.getClass();
                boolean z2 = this.f25338h;
                kVar.b(z2 ? 1.0f : 0.0f, (fd.j) this.f25340j);
                if (kVar.f11082e.f0 && z2) {
                    fd.y yVar = (fd.y) kVar.f11085j;
                    yVar.getClass();
                    LogTagBuildersKt.info(yVar, "onDragOpen");
                    yVar.f11171s = BuildersKt__Builders_commonKt.launch$default(yVar.f11162j, null, null, new fd.p(yVar, null), 3, null);
                    break;
                }
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        switch (this.f25337e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationStart(Animator animator) {
        switch (this.f25337e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }
}
