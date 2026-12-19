package b2;

import cn.n;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Set;
import nm.m;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final LinkedHashMap f3621a = new LinkedHashMap();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a2.c f3622b;

    public b(a2.b bVar) {
        this.f3622b = new a2.c(4, this, bVar);
    }

    public final ArrayList a(List list) {
        k.m(list, "input");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(((n2.b) it.next()).f());
        }
        Set setA1 = m.a1(arrayList);
        LinkedHashMap linkedHashMap = this.f3621a;
        Set setKeySet = linkedHashMap.keySet();
        ArrayList arrayList2 = new ArrayList();
        for (Object obj : setKeySet) {
            if (!setA1.contains((n2.c) obj)) {
                arrayList2.add(obj);
            }
        }
        Iterator it2 = arrayList2.iterator();
        while (it2.hasNext()) {
            linkedHashMap.remove((n2.c) it2.next());
        }
        ArrayList arrayList3 = new ArrayList(n.u0(list, 10));
        Iterator it3 = list.iterator();
        while (it3.hasNext()) {
            arrayList3.add((p2.c) this.f3622b.invoke((n2.d) it3.next()));
        }
        return arrayList3;
    }
}
