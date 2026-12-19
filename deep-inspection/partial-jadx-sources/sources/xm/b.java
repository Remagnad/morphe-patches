package xm;

import bn.o;
import gi.k;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b implements d {
    private Object value;

    public b(Object obj) {
        this.value = obj;
    }

    public abstract void afterChange(o oVar, Object obj, Object obj2);

    public boolean beforeChange(o oVar, Object obj, Object obj2) {
        k.m(oVar, "property");
        return true;
    }

    @Override // xm.c
    public Object getValue(Object obj, o oVar) {
        k.m(oVar, "property");
        return this.value;
    }

    @Override // xm.d
    public void setValue(Object obj, o oVar, Object obj2) {
        k.m(oVar, "property");
        Object obj3 = this.value;
        if (beforeChange(oVar, obj3, obj2)) {
            this.value = obj2;
            afterChange(oVar, obj3, obj2);
        }
    }
}
