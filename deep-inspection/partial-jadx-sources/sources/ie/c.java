package ie;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.view.View;
import com.honeyspace.common.log.LogTagBuildersKt;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ f f14320e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ int f14321h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ View f14322i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ boolean f14323j;

    public c(f fVar, int i6, View view, boolean z2) {
        this.f14320e = fVar;
        this.f14321h = i6;
        this.f14322i = view;
        this.f14323j = z2;
    }

    @Override // android.animation.AnimatorListenerAdapter, android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator) {
        gi.k.m(animator, "animation");
        String str = "Removed Task is dismissed: taskId = " + this.f14321h;
        f fVar = this.f14320e;
        LogTagBuildersKt.info(fVar, str);
        androidx.recyclerview.widget.k1 adapter = fVar.getAdapter();
        gi.k.k(adapter, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.tasklist.presentation.TaskAdapter");
        View view = this.f14322i;
        ((u0) adapter).f(fVar.getChildAdapterPosition(view), fVar.getChildCount(), this.f14323j);
        view.setAlpha(1.0f);
        view.setTranslationY(0.0f);
    }
}
