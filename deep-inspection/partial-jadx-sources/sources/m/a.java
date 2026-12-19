package m;

import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public final class a extends g {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final HashMap f17378k = new HashMap();

    @Override // m.g
    public final c s(Object obj) {
        return (c) this.f17378k.get(obj);
    }

    @Override // m.g
    public final Object t(Object obj, Object obj2) {
        c cVarS = s(obj);
        if (cVarS != null) {
            return cVarS.f17381h;
        }
        HashMap map = this.f17378k;
        c cVar = new c(obj, obj2);
        this.f17392j++;
        c cVar2 = this.f17390h;
        if (cVar2 == null) {
            this.f17389e = cVar;
            this.f17390h = cVar;
        } else {
            cVar2.f17382i = cVar;
            cVar.f17383j = cVar2;
            this.f17390h = cVar;
        }
        map.put(obj, cVar);
        return null;
    }

    @Override // m.g
    public final Object u(Object obj) {
        Object objU = super.u(obj);
        this.f17378k.remove(obj);
        return objU;
    }
}
