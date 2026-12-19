package jn;

import java.lang.reflect.Array;
import java.util.ArrayList;
import java.util.Iterator;

/* JADX INFO: loaded from: classes2.dex */
public final class x0 extends f0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c f15852b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final bn.c f15853c;

    public x0(bn.c cVar, gn.b bVar) {
        super(bVar);
        this.f15853c = cVar;
        this.f15852b = new c(bVar.getDescriptor(), 0);
    }

    @Override // jn.a
    public final Object a() {
        return new ArrayList();
    }

    @Override // jn.a
    public final int b(Object obj) {
        ArrayList arrayList = (ArrayList) obj;
        gi.k.m(arrayList, "$this$builderSize");
        return arrayList.size();
    }

    @Override // jn.a
    public final Iterator c(Object obj) {
        Object[] objArr = (Object[]) obj;
        gi.k.m(objArr, "$this$collectionIterator");
        return zn.a.O(objArr);
    }

    @Override // jn.a
    public final int d(Object obj) {
        Object[] objArr = (Object[]) obj;
        gi.k.m(objArr, "$this$collectionSize");
        return objArr.length;
    }

    @Override // jn.a
    public final Object g(Object obj) {
        gi.k.m(null, "$this$toBuilder");
        throw null;
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return this.f15852b;
    }

    @Override // jn.a
    public final Object h(Object obj) {
        ArrayList arrayList = (ArrayList) obj;
        gi.k.m(arrayList, "$this$toResult");
        bn.c cVar = this.f15853c;
        gi.k.m(cVar, "eClass");
        Object objNewInstance = Array.newInstance((Class<?>) tm.a.E(cVar), arrayList.size());
        if (objNewInstance == null) {
            throw new NullPointerException("null cannot be cast to non-null type kotlin.Array<E>");
        }
        Object[] array = arrayList.toArray((Object[]) objNewInstance);
        gi.k.l(array, "toArray(java.lang.reflec….java, size) as Array<E>)");
        return array;
    }

    @Override // jn.f0
    public final void i(int i6, Object obj, Object obj2) {
        ArrayList arrayList = (ArrayList) obj;
        gi.k.m(arrayList, "$this$insert");
        arrayList.add(i6, obj2);
    }
}
