package ic;

import android.view.DragEvent;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DragItem;
import com.honeyspace.ui.common.drag.DropTarget;
import com.honeyspace.ui.common.iconview.FolderIconSupplier;
import com.honeyspace.ui.common.iconview.FolderIconView;
import com.honeyspace.ui.common.iconview.IconView;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class m extends kotlin.jvm.internal.j implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f14256e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public m(int i6, Object obj) {
        super(2, obj, o.class, "onDropPendingIcon", "onDropPendingIcon(Lcom/honeyspace/ui/common/iconview/IconView;Ljava/util/List;)V");
        this.f14256e = i6;
        if (i6 != 1) {
        } else {
            super(2, obj, t.class, "onDrop", "onDrop(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V");
        }
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        DragInfo dragInfo;
        ArrayList arrayListM;
        mm.n nVar = mm.n.f17980a;
        switch (this.f14256e) {
            case 0:
                IconView iconView = (IconView) obj;
                List list = (List) obj2;
                gi.k.m(iconView, "p0");
                gi.k.m(list, "p1");
                o oVar = (o) this.receiver;
                DragEvent dragEvent = oVar.f14275t;
                if (dragEvent != null && (dragInfo = oVar.f14274s) != null) {
                    int maxCountInPreview = FolderIconSupplier.Companion.getMaxCountInPreview();
                    if (iconView instanceof FolderIconView) {
                        x0.h iconSupplier = iconView.getIconSupplier();
                        gi.k.k(iconSupplier, "null cannot be cast to non-null type com.honeyspace.ui.common.iconview.FolderIconSupplier");
                        arrayListM = oVar.m(dragInfo.getDragItems(), dragEvent, maxCountInPreview - ((FolderIconSupplier) iconSupplier).getDrawIconCount());
                    } else {
                        arrayListM = oVar.m(dragInfo.getDragItems(), dragEvent, maxCountInPreview - 1);
                    }
                    ArrayList arrayList = new ArrayList(cn.n.u0(list, 10));
                    Iterator it = list.iterator();
                    while (it.hasNext()) {
                        arrayList.add(((DragItem) it.next()).getItem());
                    }
                    oVar.g(iconView, arrayList, arrayListM, o.p(dragInfo.getFromType()));
                }
                oVar.f14275t = null;
                oVar.f14274s = null;
                break;
            default:
                DropTarget dropTarget = (DropTarget) obj;
                DragInfo dragInfo2 = (DragInfo) obj2;
                gi.k.m(dropTarget, "p0");
                gi.k.m(dragInfo2, "p1");
                ((t) this.receiver).t(dropTarget, dragInfo2);
                break;
        }
        return nVar;
    }
}
