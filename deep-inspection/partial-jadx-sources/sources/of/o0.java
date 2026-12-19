package of;

import com.honeyspace.sdk.Honey;
import com.honeyspace.sdk.HoneyData;
import com.honeyspace.ui.common.entity.HoneyPot;
import com.honeyspace.ui.common.iconview.IconView;
import com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceCellLayout;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class o0 extends kotlin.jvm.internal.a implements um.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f19210e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public o0(int i6, Object obj) {
        super(2, obj, WorkspaceCellLayout.class, "onDropPendingIcon", "onDropPendingIcon(Lcom/honeyspace/ui/common/iconview/IconView;Ljava/util/List;)Ljava/lang/Object;", 8);
        this.f19210e = i6;
        if (i6 != 1) {
        } else {
            super(2, obj, b5.class, "updateStackedWidgetHoney", "updateStackedWidgetHoney(ILjava/util/List;)Lkotlin/Unit;", 8);
        }
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        Object obj3;
        HoneyData honeyData;
        mm.n nVar = mm.n.f17980a;
        switch (this.f19210e) {
            case 0:
                IconView iconView = (IconView) obj;
                List list = (List) obj2;
                gi.k.m(iconView, "p0");
                gi.k.m(list, "p1");
                WorkspaceCellLayout.j((WorkspaceCellLayout) this.receiver, iconView, list);
                break;
            default:
                int iIntValue = ((Number) obj).intValue();
                List list2 = (List) obj2;
                gi.k.m(list2, "p1");
                Iterator<T> it = ((b5) this.receiver).getHoneys().iterator();
                while (true) {
                    obj3 = null;
                    if (it.hasNext()) {
                        Object next = it.next();
                        Honey honey = (Honey) next;
                        HoneyPot honeyPot = honey instanceof HoneyPot ? (HoneyPot) honey : null;
                        if ((honeyPot == null || (honeyData = honeyPot.getHoneyData()) == null || honeyData.getId() != iIntValue) ? false : true) {
                            obj3 = next;
                        }
                    }
                }
                Honey honey2 = (Honey) obj3;
                if (honey2 != null) {
                    honey2.updateData(new HoneyData(0, list2, null, null, 13, null));
                }
                break;
        }
        return nVar;
    }
}
