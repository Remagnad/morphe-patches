package nm;

import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public abstract class u extends zn.a {
    public static final void A0(List list, LinkedHashMap linkedHashMap) {
        Iterator it = list.iterator();
        while (it.hasNext()) {
            mm.f fVar = (mm.f) it.next();
            linkedHashMap.put(fVar.f17966e, fVar.f17967h);
        }
    }

    public static final LinkedHashMap B0(Map map) {
        gi.k.m(map, "<this>");
        return new LinkedHashMap(map);
    }

    public static final Object s0(Map map, Object obj) {
        gi.k.m(map, "<this>");
        return zn.a.y(map, obj);
    }

    public static final HashMap t0(mm.f... fVarArr) {
        HashMap map = new HashMap(zn.a.Q(fVarArr.length));
        x0(map, fVarArr);
        return map;
    }

    public static final Map u0(mm.f... fVarArr) {
        if (fVarArr.length <= 0) {
            return p.f18314e;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(zn.a.Q(fVarArr.length));
        x0(linkedHashMap, fVarArr);
        return linkedHashMap;
    }

    public static final LinkedHashMap v0(mm.f... fVarArr) {
        LinkedHashMap linkedHashMap = new LinkedHashMap(zn.a.Q(fVarArr.length));
        x0(linkedHashMap, fVarArr);
        return linkedHashMap;
    }

    public static final Map w0(Map map, mm.f fVar) {
        gi.k.m(map, "<this>");
        boolean zIsEmpty = map.isEmpty();
        Object obj = fVar.f17967h;
        Object obj2 = fVar.f17966e;
        if (zIsEmpty) {
            Map mapSingletonMap = Collections.singletonMap(obj2, obj);
            gi.k.l(mapSingletonMap, "singletonMap(pair.first, pair.second)");
            return mapSingletonMap;
        }
        LinkedHashMap linkedHashMap = new LinkedHashMap(map);
        linkedHashMap.put(obj2, obj);
        return linkedHashMap;
    }

    public static final void x0(HashMap map, mm.f[] fVarArr) {
        for (mm.f fVar : fVarArr) {
            map.put(fVar.f17966e, fVar.f17967h);
        }
    }

    public static final Map y0(List list) {
        int size = list.size();
        if (size == 0) {
            return p.f18314e;
        }
        if (size != 1) {
            LinkedHashMap linkedHashMap = new LinkedHashMap(zn.a.Q(list.size()));
            A0(list, linkedHashMap);
            return linkedHashMap;
        }
        mm.f fVar = (mm.f) list.get(0);
        gi.k.m(fVar, "pair");
        Map mapSingletonMap = Collections.singletonMap(fVar.f17966e, fVar.f17967h);
        gi.k.l(mapSingletonMap, "singletonMap(pair.first, pair.second)");
        return mapSingletonMap;
    }

    public static final Map z0(Map map) {
        gi.k.m(map, "<this>");
        int size = map.size();
        if (size != 0) {
            return size != 1 ? B0(map) : zn.a.p0(map);
        }
        return p.f18314e;
    }
}
