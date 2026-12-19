package k;

import androidx.appcompat.view.menu.ActionMenuItemView;
import androidx.appcompat.widget.o1;

/* JADX INFO: loaded from: classes.dex */
public final class b extends o1 {

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final /* synthetic */ ActionMenuItemView f15875p;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public b(ActionMenuItemView actionMenuItemView) {
        super(actionMenuItemView);
        this.f15875p = actionMenuItemView;
    }

    @Override // androidx.appcompat.widget.o1
    public final d0 b() {
        androidx.appcompat.widget.i iVar;
        c cVar = this.f15875p.f705l;
        if (cVar == null || (iVar = ((androidx.appcompat.widget.j) cVar).f1083a.f1186z) == null) {
            return null;
        }
        return iVar.a();
    }

    @Override // androidx.appcompat.widget.o1
    public final boolean c() {
        d0 d0VarB;
        ActionMenuItemView actionMenuItemView = this.f15875p;
        k kVar = actionMenuItemView.f703j;
        return kVar != null && kVar.a(actionMenuItemView.f700e) && (d0VarB = b()) != null && ((e0) d0VarB).a();
    }
}
