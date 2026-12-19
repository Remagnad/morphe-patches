package androidx.picker.controller.strategy;

import a2.a;
import a2.d;
import b2.b;
import gi.k;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import nm.m;
import p2.h;
import um.c;
import w6.e;

/* JADX INFO: loaded from: classes.dex */
public final class AllSelectStrategy extends Strategy {
    public static final a Companion = new a();
    private static final String TAG = "AllSelectStrategy";
    private final b2.a addAllAppsTask;
    private final b convertAppInfoDataTask;
    private final c parseAppDataTask;
    private final q2.b viewDataRepository;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public AllSelectStrategy(d2.b bVar) {
        super(bVar);
        k.m(bVar, "appPickerContext");
        q2.b bVarA = bVar.a();
        this.viewDataRepository = bVarA;
        this.convertAppInfoDataTask = new b(new a2.b(1, bVarA));
        this.parseAppDataTask = e.j(new a2.b(2, bVarA), new d(0, bVarA));
        this.addAllAppsTask = new b2.a(new a2.b(0, bVarA));
    }

    @Override // androidx.picker.controller.strategy.Strategy
    public List<h> convert(List<? extends n2.b> list, Comparator<h> comparator) {
        k.m(list, "dataList");
        ArrayList arrayListB = ((b2.e) this.parseAppDataTask.invoke(new a2.c(0, this, comparator))).b(list);
        b2.a aVar = this.addAllAppsTask;
        aVar.getClass();
        ArrayList arrayListX0 = m.X0(arrayListB);
        ArrayList arrayList = new ArrayList();
        for (Object obj : arrayListX0) {
            if (obj instanceof p2.c) {
                arrayList.add(obj);
            }
        }
        arrayListX0.add(0, (p2.a) aVar.f3620a.invoke(arrayList));
        return arrayListX0;
    }
}
