package ka;

import android.animation.Animator;
import androidx.lifecycle.ViewModelKt;
import com.honeyspace.ui.honeypots.applist.viewmodel.ApplistViewModel;
import java.util.List;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;

/* JADX INFO: loaded from: classes2.dex */
public final class l implements Animator.AnimatorListener {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ q f16290e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ List f16291h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ boolean f16292i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ boolean f16293j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final /* synthetic */ boolean f16294k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final /* synthetic */ um.a f16295l;

    public l(q qVar, List list, boolean z2, boolean z3, boolean z9, um.a aVar) {
        this.f16290e = qVar;
        this.f16291h = list;
        this.f16292i = z2;
        this.f16293j = z3;
        this.f16294k = z9;
        this.f16295l = aVar;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationCancel(Animator animator) {
        gi.k.m(animator, "animator");
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        gi.k.m(animator, "animator");
        q qVar = this.f16290e;
        qVar.getClass();
        qVar.t(q.s(this.f16291h, this.f16292i));
        if (this.f16293j) {
            qVar.h();
        }
        if (this.f16294k) {
            ApplistViewModel applistViewModel = qVar.f16329h;
            applistViewModel.P1 = false;
            applistViewModel.R1 = BuildersKt__Builders_commonKt.launch$default(ViewModelKt.getViewModelScope(applistViewModel), null, null, new ma.t(applistViewModel, null), 3, null);
        }
        um.a aVar = this.f16295l;
        if (aVar != null) {
            aVar.mo181invoke();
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
