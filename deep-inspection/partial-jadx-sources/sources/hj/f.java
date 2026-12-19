package hj;

import com.honeyspace.sdk.source.entity.AppItem;
import com.honeyspace.sdk.source.entity.IconItem;
import com.honeyspace.sdk.source.entity.PairAppsItem;
import com.samsung.app.honeyspace.edge.appsedge.common.entity.AppsEdgeItem;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final class f extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ z f13726e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public f(z zVar) {
        super(1);
        this.f13726e = zVar;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        List list = (List) obj;
        gi.k.m(list, "list");
        if (!list.isEmpty()) {
            z zVar = this.f13726e;
            if (zVar.f13826j) {
                zVar.f13824h.v();
            } else {
                Object obj2 = list.get(0);
                IconItem iconItem = obj2 instanceof IconItem ? (IconItem) obj2 : null;
                if (iconItem != null) {
                    if (iconItem instanceof AppItem) {
                        c0 c0Var = zVar.f13832p;
                        if (c0Var == null) {
                            gi.k.Z("dragOperator");
                            throw null;
                        }
                        c0Var.i(new AppsEdgeItem.App(iconItem, -1, false, false, null, 20, null));
                    } else if (iconItem instanceof PairAppsItem) {
                        c0 c0Var2 = zVar.f13832p;
                        if (c0Var2 == null) {
                            gi.k.Z("dragOperator");
                            throw null;
                        }
                        c0Var2.i(new AppsEdgeItem.Pair((PairAppsItem) iconItem, -1, false, null, 8, null));
                    }
                }
            }
        }
        return mm.n.f17980a;
    }
}
