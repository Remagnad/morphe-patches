package androidx.picker.controller.strategy;

import a2.d;
import a2.g;
import androidx.picker.loader.select.SelectableItem;
import b2.b;
import b2.f;
import gi.k;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import kotlin.jvm.internal.z;
import nm.l;
import p2.h;
import uh.a;
import um.c;
import w6.e;

/* JADX INFO: loaded from: classes.dex */
public final class SingleSelectStrategy extends Strategy {
    public static final g Companion = new g();
    private static final String TAG = "SingleSelectStrategy";
    private final b convertAppInfoDataTask;
    private final c parseAppDataTask;
    private final f singleAppDataTask;
    private final q2.b viewDataRepository;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public SingleSelectStrategy(d2.b bVar) {
        super(bVar);
        k.m(bVar, "appPickerContext");
        q2.b bVarA = bVar.a();
        this.viewDataRepository = bVarA;
        this.convertAppInfoDataTask = new b(new a2.b(7, bVarA));
        this.parseAppDataTask = e.j(new a2.b(8, bVarA), new d(3, bVarA));
        this.singleAppDataTask = new f();
    }

    @Override // androidx.picker.controller.strategy.Strategy
    public List<h> convert(List<? extends n2.b> list, Comparator<h> comparator) {
        Object next;
        k.m(list, "dataList");
        ArrayList arrayListB = ((b2.e) this.parseAppDataTask.invoke(new a2.c(3, this, comparator))).b(list);
        f fVar = this.singleAppDataTask;
        fVar.getClass();
        ArrayList arrayList = new ArrayList();
        for (Object obj : arrayListB) {
            if (obj instanceof p2.c) {
                arrayList.add(obj);
            }
        }
        ArrayList<SelectableItem> arrayList2 = new ArrayList();
        Iterator it = arrayList.iterator();
        while (it.hasNext()) {
            SelectableItem selectableItem = ((p2.c) it.next()).f19583c;
            if (selectableItem != null) {
                arrayList2.add(selectableItem);
            }
        }
        if (!arrayList2.isEmpty()) {
            v1.g gVar = fVar.f3634a;
            if (gVar != null) {
                gVar.dispose();
            }
            z zVar = new z();
            Iterator it2 = arrayList2.iterator();
            do {
                if (!it2.hasNext()) {
                    next = null;
                    break;
                }
                next = it2.next();
            } while (!((SelectableItem) next).isSelected());
            zVar.f16619e = next;
            ArrayList arrayList3 = new ArrayList();
            for (SelectableItem selectableItem2 : arrayList2) {
                selectableItem2.setValueSilence(Boolean.valueOf(k.d(selectableItem2, zVar.f16619e)));
                l.x0(a.P(selectableItem2.registerBeforeChangeUpdateListener(new a2.c(6, selectableItem2, zVar)), selectableItem2.registerAfterChangeUpdateListener(new g1.l(zVar, selectableItem2, 1, arrayList2))), arrayList3);
            }
            SelectableItem selectableItem3 = (SelectableItem) zVar.f16619e;
            if (selectableItem3 != null) {
                selectableItem3.setValue(Boolean.TRUE);
            }
            fVar.f3634a = new v1.g(arrayList3, 2);
        }
        return arrayListB;
    }
}
