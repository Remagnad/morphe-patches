package m;

import java.util.Iterator;
import java.util.Map;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public class g implements Iterable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public c f17389e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public c f17390h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final WeakHashMap f17391i = new WeakHashMap();

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f17392j = 0;

    public final boolean equals(Object obj) {
        e eVar;
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof g)) {
            return false;
        }
        g gVar = (g) obj;
        if (this.f17392j != gVar.f17392j) {
            return false;
        }
        Iterator it = iterator();
        Iterator it2 = gVar.iterator();
        while (true) {
            eVar = (e) it;
            if (!eVar.hasNext()) {
                break;
            }
            e eVar2 = (e) it2;
            if (!eVar2.hasNext()) {
                break;
            }
            Map.Entry entry = (Map.Entry) eVar.next();
            Object next = eVar2.next();
            if ((entry == null && next != null) || (entry != null && !entry.equals(next))) {
                return false;
            }
        }
        return (eVar.hasNext() || ((e) it2).hasNext()) ? false : true;
    }

    public final int hashCode() {
        Iterator it = iterator();
        int iHashCode = 0;
        while (true) {
            e eVar = (e) it;
            if (!eVar.hasNext()) {
                return iHashCode;
            }
            iHashCode += ((Map.Entry) eVar.next()).hashCode();
        }
    }

    @Override // java.lang.Iterable
    public final Iterator iterator() {
        b bVar = new b(this.f17389e, this.f17390h, 0);
        this.f17391i.put(bVar, Boolean.FALSE);
        return bVar;
    }

    public c s(Object obj) {
        c cVar = this.f17389e;
        while (cVar != null && !cVar.f17380e.equals(obj)) {
            cVar = cVar.f17382i;
        }
        return cVar;
    }

    public Object t(Object obj, Object obj2) {
        c cVarS = s(obj);
        if (cVarS != null) {
            return cVarS.f17381h;
        }
        c cVar = new c(obj, obj2);
        this.f17392j++;
        c cVar2 = this.f17390h;
        if (cVar2 == null) {
            this.f17389e = cVar;
            this.f17390h = cVar;
            return null;
        }
        cVar2.f17382i = cVar;
        cVar.f17383j = cVar2;
        this.f17390h = cVar;
        return null;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("[");
        Iterator it = iterator();
        while (true) {
            e eVar = (e) it;
            if (!eVar.hasNext()) {
                sb2.append("]");
                return sb2.toString();
            }
            sb2.append(((Map.Entry) eVar.next()).toString());
            if (eVar.hasNext()) {
                sb2.append(", ");
            }
        }
    }

    public Object u(Object obj) {
        c cVarS = s(obj);
        if (cVarS == null) {
            return null;
        }
        this.f17392j--;
        WeakHashMap weakHashMap = this.f17391i;
        if (!weakHashMap.isEmpty()) {
            Iterator it = weakHashMap.keySet().iterator();
            while (it.hasNext()) {
                ((f) it.next()).a(cVarS);
            }
        }
        c cVar = cVarS.f17383j;
        if (cVar != null) {
            cVar.f17382i = cVarS.f17382i;
        } else {
            this.f17389e = cVarS.f17382i;
        }
        c cVar2 = cVarS.f17382i;
        if (cVar2 != null) {
            cVar2.f17383j = cVar;
        } else {
            this.f17390h = cVar;
        }
        cVarS.f17382i = null;
        cVarS.f17383j = null;
        return cVarS.f17381h;
    }
}
