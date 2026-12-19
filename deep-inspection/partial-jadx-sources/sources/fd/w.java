package fd;

import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.sdk.HomeScreen;
import com.honeyspace.ui.common.drag.DragInfo;
import com.honeyspace.ui.common.drag.DropTarget;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class w extends kotlin.jvm.internal.j implements um.e {
    public w(y yVar) {
        super(2, yVar, y.class, "onDropCallback", "onDropCallback(Lcom/honeyspace/ui/common/drag/DropTarget;Lcom/honeyspace/ui/common/drag/DragInfo;)V");
    }

    @Override // um.e
    public final Object invoke(Object obj, Object obj2) {
        DropTarget dropTarget = (DropTarget) obj;
        DragInfo dragInfo = (DragInfo) obj2;
        gi.k.m(dropTarget, "p0");
        gi.k.m(dragInfo, "p1");
        y yVar = (y) this.receiver;
        StackedWidgetViewModel stackedWidgetViewModel = yVar.f11165m;
        LogTagBuildersKt.info(yVar, "Id=" + stackedWidgetViewModel.f7145r + " onDropCallback - dropTarget: " + dropTarget + ", dragInfo: " + dragInfo);
        if (dragInfo.from(HomeScreen.StackedWidgetEdit.INSTANCE) && dragInfo.from(Integer.valueOf(stackedWidgetViewModel.f7145r))) {
            yVar.f11168p.mo181invoke();
        }
        return mm.n.f17980a;
    }
}
