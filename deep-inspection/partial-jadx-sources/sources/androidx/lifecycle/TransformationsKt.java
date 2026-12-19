package androidx.lifecycle;

import gi.k;
import um.c;

/* JADX INFO: loaded from: classes.dex */
public final class TransformationsKt {
    public static final <X> LiveData<X> distinctUntilChanged(LiveData<X> liveData) {
        k.m(liveData, "<this>");
        LiveData<X> liveDataDistinctUntilChanged = Transformations.distinctUntilChanged(liveData);
        k.l(liveDataDistinctUntilChanged, "distinctUntilChanged(this)");
        return liveDataDistinctUntilChanged;
    }

    public static final <X, Y> LiveData<Y> map(LiveData<X> liveData, final c cVar) {
        k.m(liveData, "<this>");
        k.m(cVar, "transform");
        LiveData<Y> map = Transformations.map(liveData, new n.a() { // from class: androidx.lifecycle.TransformationsKt.map.1
            /* JADX WARN: Type inference failed for: r0v2, types: [Y, java.lang.Object] */
            @Override // n.a
            public final Y apply(X x2) {
                return cVar.invoke(x2);
            }
        });
        k.l(map, "crossinline transform: (…p(this) { transform(it) }");
        return map;
    }

    public static final <X, Y> LiveData<Y> switchMap(LiveData<X> liveData, final c cVar) {
        k.m(liveData, "<this>");
        k.m(cVar, "transform");
        LiveData<Y> liveDataSwitchMap = Transformations.switchMap(liveData, new n.a() { // from class: androidx.lifecycle.TransformationsKt.switchMap.1
            @Override // n.a
            public final LiveData<Y> apply(X x2) {
                return (LiveData) cVar.invoke(x2);
            }
        });
        k.l(liveDataSwitchMap, "crossinline transform: (…p(this) { transform(it) }");
        return liveDataSwitchMap;
    }
}
