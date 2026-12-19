package hj;

import android.view.View;
import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.sdk.database.field.ItemType;
import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.ComponentKey;
import com.honeyspace.sdk.source.entity.IconItem;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import com.samsung.app.honeyspace.edge.appsedge.ui.folder.viewmodel.AppsEdgeFolderViewModel;
import com.samsung.app.honeyspace.edge.appsedge.ui.panel.viewmodel.AppsEdgeViewModel;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class g extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13729e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ z f13730h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ g(z zVar, int i6) {
        super(1);
        this.f13729e = i6;
        this.f13730h = zVar;
    }

    public final void a(AppsEdgeItem appsEdgeItem) {
        int i6 = this.f13729e;
        z zVar = this.f13730h;
        switch (i6) {
            case 1:
                gi.k.m(appsEdgeItem, ParserConstants.TAG_ITEM);
                if (zVar.f13840y) {
                    zVar.f13824h.x(appsEdgeItem);
                }
                if (zVar.f13841z) {
                    zVar.f13824h.u(uh.a.O(appsEdgeItem));
                }
                break;
            default:
                gi.k.m(appsEdgeItem, ParserConstants.TAG_ITEM);
                if (zVar.A) {
                    zVar.f13824h.u(uh.a.O(appsEdgeItem));
                }
                break;
        }
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        boolean z2;
        yi.i iVarF;
        boolean z3;
        mm.n nVar = mm.n.f17980a;
        int i6 = this.f13729e;
        z zVar = this.f13730h;
        switch (i6) {
            case 0:
                View view = (View) obj;
                gi.k.m(view, "view");
                Object tag = view.getTag();
                AppsEdgeItem appsEdgeItem = tag instanceof AppsEdgeItem ? (AppsEdgeItem) tag : null;
                if (appsEdgeItem != null) {
                    if (!appsEdgeItem.isFavorite()) {
                        m0 m0Var = zVar.f13837u;
                        if (m0Var == null) {
                            gi.k.Z("favoriteAdapter");
                            throw null;
                        }
                        List list = m0Var.f3493e.f3232f;
                        gi.k.l(list, "favoriteAdapter.currentList");
                        Iterator it = list.iterator();
                        while (true) {
                            if (it.hasNext()) {
                                AppsEdgeItem appsEdgeItem2 = (AppsEdgeItem) it.next();
                                String type = appsEdgeItem2.getType();
                                if (gi.k.d(type, ItemType.APP.getValue()) ? true : gi.k.d(type, ItemType.PAIR_APPS.getValue())) {
                                    if (pi.h.b(appsEdgeItem2.getItem(), appsEdgeItem.getItem())) {
                                        z2 = true;
                                    }
                                } else if (gi.k.d(type, ItemType.FOLDER.getValue()) && (iVarF = zVar.f(appsEdgeItem2.getItem().getId())) != null) {
                                    AppsEdgeFolderViewModel appsEdgeFolderViewModelN = iVarF.n();
                                    appsEdgeFolderViewModelN.getClass();
                                    Iterator<T> it2 = appsEdgeFolderViewModelN.f13071j.iterator();
                                    while (true) {
                                        if (!it2.hasNext()) {
                                            z3 = false;
                                        } else if (pi.h.b(((cb.n) it2.next()).d(), appsEdgeItem.getItem())) {
                                            z3 = true;
                                        }
                                    }
                                    if (z3) {
                                        z2 = true;
                                    }
                                }
                            } else {
                                z2 = false;
                            }
                        }
                        appsEdgeItem.setAdded(z2);
                    }
                    if (appsEdgeItem.getItem() instanceof AppItem) {
                        IconItem item = appsEdgeItem.getItem();
                        gi.k.k(item, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem");
                        ComponentKey component = ((AppItem) item).getComponent();
                        c0 c0Var = zVar.f13832p;
                        if (c0Var == null) {
                            gi.k.Z("dragOperator");
                            throw null;
                        }
                        AppsEdgeViewModel appsEdgeViewModel = zVar.f13824h;
                        appsEdgeViewModel.getClass();
                        c0Var.j(view, appsEdgeViewModel.f7775o.a(component, component != null));
                    } else {
                        c0 c0Var2 = zVar.f13832p;
                        if (c0Var2 == null) {
                            gi.k.Z("dragOperator");
                            throw null;
                        }
                        AppsEdgeViewModel appsEdgeViewModel2 = zVar.f13824h;
                        appsEdgeViewModel2.getClass();
                        c0Var2.j(view, appsEdgeViewModel2.f7775o.a(null, false));
                    }
                    if (!appsEdgeItem.isFavorite()) {
                        o0 o0Var = zVar.f13833q;
                        if (o0Var == null) {
                            gi.k.Z("panelContainerDragOperator");
                            throw null;
                        }
                        Object tag2 = view.getTag();
                        AppsEdgeItem appsEdgeItem3 = tag2 instanceof AppsEdgeItem ? (AppsEdgeItem) tag2 : null;
                        o0Var.setLongLongClickEnable((appsEdgeItem3 == null || appsEdgeItem3.isFavorite()) ? false : true);
                    }
                }
                return Boolean.TRUE;
            case 1:
                a((AppsEdgeItem) obj);
                return nVar;
            case 2:
                a((AppsEdgeItem) obj);
                return nVar;
            default:
                int iIntValue = ((Number) obj).intValue();
                int i10 = z.G;
                zVar.i(iIntValue);
                return nVar;
        }
    }
}
