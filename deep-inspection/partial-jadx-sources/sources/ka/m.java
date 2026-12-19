package ka;

import android.animation.Animator;
import com.honeyspace.common.log.LogTag;
import com.honeyspace.common.utils.ExtensionFloat;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.concurrent.CancellationException;
import kotlinx.coroutines.Job;

/* JADX INFO: loaded from: classes2.dex */
public final class m implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f16299e = 1;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ boolean f16300h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ LogTag f16301i;

    public m(fd.k kVar, boolean z2) {
        this.f16301i = kVar;
        this.f16300h = z2;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        switch (this.f16299e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        switch (this.f16299e) {
            case 0:
                gi.k.m(animator, "animator");
                break;
            default:
                gi.k.m(animator, "animator");
                ((fd.k) this.f16301i).f11082e.O.setValue(Float.valueOf(this.f16300h ? 1.0f : ExtensionFloat.INSTANCE.comp(1.0f)));
                break;
        }
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationRepeat(Animator animator) {
        switch (this.f16299e) {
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
        switch (this.f16299e) {
            case 0:
                gi.k.m(animator, "animator");
                if (this.f16300h) {
                    ApplistViewModel applistViewModel = ((q) this.f16301i).f16329h;
                    applistViewModel.P1 = true;
                    Job job = applistViewModel.R1;
                    if (job != null) {
                        Job.DefaultImpls.cancel$default(job, (CancellationException) null, 1, (Object) null);
                    }
                    applistViewModel.R1 = null;
                }
                break;
            default:
                gi.k.m(animator, "animator");
                break;
        }
    }

    public m(boolean z2, q qVar) {
        this.f16300h = z2;
        this.f16301i = qVar;
    }
}
