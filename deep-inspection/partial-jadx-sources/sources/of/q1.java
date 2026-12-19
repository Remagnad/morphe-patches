package of;

import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceFastRecyclerViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class q1 extends n1 implements View.OnClickListener {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ n2 f19231h;

    /* JADX WARN: Illegal instructions before constructor call */
    public q1(n2 n2Var, kf.i iVar) {
        this.f19231h = n2Var;
        View root = iVar.getRoot();
        gi.k.l(root, "binding.root");
        super(root);
        iVar.e(this);
        iVar.f16502e.setOnClickListener(this);
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        n2 n2Var = this.f19231h;
        WorkspaceFastRecyclerViewModel workspaceFastRecyclerViewModel = n2Var.f19188h;
        View view2 = this.f19186e;
        ViewParent parent = view2.getParent();
        gi.k.k(parent, "null cannot be cast to non-null type android.view.ViewGroup");
        if (!workspaceFastRecyclerViewModel.isPageCenterOnScreen(((ViewGroup) parent).indexOfChild(view2))) {
            this = null;
        }
        if (this != null) {
            if (n2Var.f19188h.w) {
                LogTagBuildersKt.info(n2Var, "addPage, skip due to running AddDeleteAnimation");
                return;
            }
            int size = n2Var.B.size();
            LogTagBuildersKt.info(n2Var, "click add page button, rank = " + size);
            n2Var.f19187e.l0(size, true);
            n2Var.notifyAddEmptyViewHolder(size);
        }
    }
}
