package androidx.picker.controller.strategy;

import a2.f;
import androidx.picker.loader.select.SelectableItem;
import b2.b;
import cn.n;
import g1.y;
import gi.k;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import mm.d;
import nm.l;
import nm.m;
import p2.h;
import um.c;
import v1.g;
import w6.e;
import zn.a;

/* JADX INFO: loaded from: classes.dex */
public class LimitedSelectStrategy extends Strategy {
    public static final f Companion = new f();
    private static final int DEFAULT_LIMIT = 5;
    private static final String TAG = "LimitedSelectStrategy";
    private final b convertAppInfoDataTask;
    private final d limitedSelectableTask$delegate;
    private final c parseAppDataTask;
    private final q2.b viewDataRepository;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public LimitedSelectStrategy(d2.b bVar) {
        super(bVar);
        k.m(bVar, "appPickerContext");
        q2.b bVarA = bVar.a();
        this.viewDataRepository = bVarA;
        this.convertAppInfoDataTask = new b(new a2.b(5, bVarA));
        this.parseAppDataTask = e.j(new a2.b(6, bVarA), new a2.d(2, bVarA));
        this.limitedSelectableTask$delegate = k.G(new y(2, this));
    }

    private final b2.d getLimitedSelectableTask() {
        return (b2.d) this.limitedSelectableTask$delegate.getValue();
    }

    @Override // androidx.picker.controller.strategy.Strategy
    public List<h> convert(List<? extends n2.b> list, Comparator<h> comparator) {
        k.m(list, "dataList");
        ArrayList arrayListB = ((b2.e) this.parseAppDataTask.invoke(new a2.c(2, this, comparator))).b(list);
        b2.d limitedSelectableTask = getLimitedSelectableTask();
        limitedSelectableTask.getClass();
        ArrayList arrayList = new ArrayList();
        for (Object obj : arrayListB) {
            if (obj instanceof p2.c) {
                arrayList.add(obj);
            }
        }
        ArrayList<p2.c> arrayList2 = new ArrayList();
        for (Object obj2 : arrayList) {
            if (((p2.c) obj2).f19583c != null) {
                arrayList2.add(obj2);
            }
        }
        ArrayList<mm.f> arrayList3 = new ArrayList(n.u0(arrayList2, 10));
        for (p2.c cVar : arrayList2) {
            SelectableItem selectableItem = cVar.f19583c;
            k.j(selectableItem);
            arrayList3.add(new mm.f(cVar, selectableItem));
        }
        if (!arrayList3.isEmpty()) {
            ArrayList arrayList4 = new ArrayList();
            for (Object obj3 : arrayList3) {
                mm.f fVar = (mm.f) obj3;
                if (!((p2.c) fVar.f17966e).j() && ((SelectableItem) fVar.f17967h).isSelected()) {
                    arrayList4.add(obj3);
                }
            }
            ArrayList arrayList5 = new ArrayList(n.u0(arrayList4, 10));
            Iterator it = arrayList4.iterator();
            while (it.hasNext()) {
                arrayList5.add(((p2.c) ((mm.f) it.next()).f17966e).f());
            }
            HashSet hashSet = new HashSet(a.Q(n.u0(arrayList5, 12)));
            m.T0(arrayList5, hashSet);
            limitedSelectableTask.f3629b = hashSet;
            g gVar = limitedSelectableTask.f3630c;
            if (gVar != null) {
                gVar.dispose();
            }
            ArrayList arrayList6 = new ArrayList();
            for (mm.f fVar2 : arrayList3) {
                p2.c cVar2 = (p2.c) fVar2.f17966e;
                SelectableItem selectableItem2 = (SelectableItem) fVar2.f17967h;
                l.x0(uh.a.P(selectableItem2.registerBeforeChangeUpdateListener(new androidx.compose.ui.platform.e(6, limitedSelectableTask)), selectableItem2.registerAfterChangeUpdateListener(new b2.c(limitedSelectableTask, cVar2, selectableItem2, arrayList3, 0))), arrayList6);
            }
            limitedSelectableTask.f3630c = new g(arrayList6, 1);
        }
        return arrayListB;
    }

    public int getItemLimitedSize() {
        return 5;
    }
}
