package hd;

import com.honeyspace.common.constants.ParserConstants;
import com.honeyspace.common.log.LogTagBuildersKt;
import com.honeyspace.ui.honeypots.stackedwidget.viewmodel.StackedWidgetViewModel;
import java.util.Iterator;
import java.util.List;
import jc.c0;
import mm.n;
import nm.m;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends kotlin.jvm.internal.k implements um.c {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f13597e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ StackedWidgetViewModel f13598h;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ d(StackedWidgetViewModel stackedWidgetViewModel, int i6) {
        super(1);
        this.f13597e = i6;
        this.f13598h = stackedWidgetViewModel;
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        n nVar = n.f17980a;
        int i6 = this.f13597e;
        StackedWidgetViewModel stackedWidgetViewModel = this.f13598h;
        switch (i6) {
            case 0:
                List list = (List) obj;
                gi.k.m(list, "removed");
                if (!list.isEmpty()) {
                    LogTagBuildersKt.info(stackedWidgetViewModel, "onReceive - Package removed : ".concat(m.M0(list, null, null, null, c0.f15209p, 31)));
                    Iterator it = list.iterator();
                    while (it.hasNext()) {
                        stackedWidgetViewModel.g((cd.f) it.next(), true, "Package removed");
                    }
                }
                break;
            default:
                cd.f fVar = (cd.f) obj;
                gi.k.m(fVar, ParserConstants.TAG_ITEM);
                LogTagBuildersKt.info(stackedWidgetViewModel, "onReceive - Package changed item : " + fVar);
                stackedWidgetViewModel.g(fVar, true, "Package changed item");
                break;
        }
        return nVar;
    }
}
