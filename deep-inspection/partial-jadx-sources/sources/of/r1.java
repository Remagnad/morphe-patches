package of;

import android.view.View;
import com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final class r1 extends n1 {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final kf.k f19245h;

    /* JADX WARN: Illegal instructions before constructor call */
    public r1(n2 n2Var, kf.k kVar) {
        View root = kVar.getRoot();
        gi.k.l(root, "binding.root");
        super(root);
        this.f19245h = kVar;
        WorkspaceViewModel workspaceViewModel = n2Var.f19187e;
        kf.a aVar = kVar.f16510e;
        aVar.c(workspaceViewModel);
        kf.b bVar = (kf.b) aVar;
        bVar.f16471k = n2Var.f19188h;
        aVar.setLifecycleOwner(n2Var.f19190j);
        bVar.f16472l = n2Var.f19202v;
        bVar.f16473m = n2Var.f19201u;
    }
}
