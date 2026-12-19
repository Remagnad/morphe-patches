package gf;

import android.view.View;
import androidx.recyclerview.widget.k1;
import com.honeyspace.ui.honeypots.widgetlist.presentation.ListExpandContainer;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class c extends b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final ef.o f12137e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final um.a f12138h;

    /* JADX WARN: Illegal instructions before constructor call */
    public c(ef.o oVar, o oVar2) {
        View root = oVar.getRoot();
        gi.k.l(root, "binding.root");
        super(root);
        this.f12137e = oVar;
        this.f12138h = oVar2;
    }

    @Override // gf.b
    public final void q(k1 k1Var, ArrayList arrayList, f fVar, int i6) {
        gi.k.m(k1Var, "adapter");
        gi.k.m(arrayList, "widgetListData");
        gi.k.m(fVar, "bindingPool");
        ef.o oVar = this.f12137e;
        ListExpandContainer listExpandContainer = oVar.f9798h;
        ef.i iVar = oVar.f9797e;
        ((ef.j) iVar).f9770h = oVar.f9799i;
        iVar.c(oVar.f9800j);
        ef.i iVar2 = oVar.f9797e;
        gi.k.l(iVar2, "binding.listExpand");
        listExpandContainer.c(arrayList, iVar2, fVar, i6, this.f12138h);
    }
}
