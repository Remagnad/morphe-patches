package hf;

import com.honeyspace.ui.common.widget.WidgetListData;
import com.honeyspace.ui.honeypots.widgetlist.viewmodel.WidgetListViewModel;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final /* synthetic */ class n extends kotlin.jvm.internal.j implements um.c {
    public n(Object obj) {
        super(1, obj, WidgetListViewModel.class, "resetSelectedWidgetTablet", "resetSelectedWidgetTablet(Ljava/util/ArrayList;)V");
    }

    @Override // um.c
    public final Object invoke(Object obj) {
        ArrayList arrayList = (ArrayList) obj;
        gi.k.m(arrayList, "p0");
        WidgetListViewModel widgetListViewModel = (WidgetListViewModel) this.receiver;
        widgetListViewModel.getClass();
        if (arrayList.size() > 0) {
            widgetListViewModel.H = 0;
            ((WidgetListData) arrayList.get(0)).setType(4);
            Object obj2 = arrayList.get(0);
            gi.k.l(obj2, "filterResult[0]");
            widgetListViewModel.h((WidgetListData) obj2);
        }
        return mm.n.f17980a;
    }
}
