package of;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class c2 extends AnimatorListenerAdapter {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ boolean f18992e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n2 f18993h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ an.c f18994i;

    public c2(boolean z2, n2 n2Var, an.c cVar) {
        this.f18992e = z2;
        this.f18993h = n2Var;
        this.f18994i = cVar;
    }

    @Override // android.animation.Animator.AnimatorListener
    public final void onAnimationEnd(Animator animator, boolean z2) {
        gi.k.m(animator, "animation");
        boolean z3 = this.f18992e;
        n2 n2Var = this.f18993h;
        if (!z3) {
            n2Var.f19187e.f7580f1.set(0);
            return;
        }
        boolean zD = gi.k.d(n2Var.f19187e.N(), HomeScreen.Grid.INSTANCE);
        WorkspaceViewModel workspaceViewModel = n2Var.f19187e;
        if (zD && !workspaceViewModel.h1) {
            um.a aVar = workspaceViewModel.f7587i1;
            if (aVar != null) {
                aVar.mo181invoke();
            }
            workspaceViewModel.f7587i1 = null;
            return;
        }
        an.c cVar = this.f18994i;
        int i6 = cVar.f533e;
        int i10 = cVar.f534h;
        if (i6 > i10) {
            return;
        }
        while (true) {
            kf.k kVarQ = n2Var.q(workspaceViewModel.Y(i6));
            WorkspaceCellLayout workspaceCellLayout = kVarQ != null ? kVarQ.f16511h : null;
            if (workspaceCellLayout != null) {
                workspaceCellLayout.setAlpha(1.0f);
            }
            if (i6 == i10) {
                return;
            } else {
                i6++;
            }
        }
    }
}
