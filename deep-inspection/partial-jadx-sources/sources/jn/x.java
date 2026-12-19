package jn;

import java.util.HashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public final class x extends n0 {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ int f15850c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final w f15851d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x(gn.b bVar, gn.b bVar2, int i6) {
        super(bVar, bVar2);
        this.f15850c = i6;
        if (i6 != 1) {
            gi.k.m(bVar, "kSerializer");
            gi.k.m(bVar2, "vSerializer");
            this.f15851d = new w(bVar.getDescriptor(), bVar2.getDescriptor(), 0);
            return;
        }
        gi.k.m(bVar, "kSerializer");
        gi.k.m(bVar2, "vSerializer");
        super(bVar, bVar2);
        this.f15851d = new w(bVar.getDescriptor(), bVar2.getDescriptor(), 1);
    }

    @Override // jn.a
    public final Object a() {
        switch (this.f15850c) {
            case 0:
                return new HashMap();
            default:
                return new LinkedHashMap();
        }
    }

    @Override // jn.a
    public final int b(Object obj) {
        switch (this.f15850c) {
            case 0:
                HashMap map = (HashMap) obj;
                gi.k.m(map, "$this$builderSize");
                return map.size();
            default:
                LinkedHashMap linkedHashMap = (LinkedHashMap) obj;
                gi.k.m(linkedHashMap, "$this$builderSize");
                return linkedHashMap.size();
        }
    }

    @Override // jn.a
    public final /* bridge */ /* synthetic */ Iterator c(Object obj) {
        switch (this.f15850c) {
            case 0:
                break;
            default:
                break;
        }
        return j((Map) obj);
    }

    @Override // jn.a
    public final /* bridge */ /* synthetic */ int d(Object obj) {
        switch (this.f15850c) {
            case 0:
                break;
            default:
                break;
        }
        return k((Map) obj);
    }

    @Override // jn.a
    public final Object g(Object obj) {
        switch (this.f15850c) {
            case 0:
                gi.k.m(null, "$this$toBuilder");
                throw null;
            default:
                gi.k.m(null, "$this$toBuilder");
                throw null;
        }
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return this.f15851d;
    }

    @Override // jn.a
    public final Object h(Object obj) {
        switch (this.f15850c) {
            case 0:
                HashMap map = (HashMap) obj;
                gi.k.m(map, "$this$toResult");
                return map;
            default:
                LinkedHashMap linkedHashMap = (LinkedHashMap) obj;
                gi.k.m(linkedHashMap, "$this$toResult");
                return linkedHashMap;
        }
    }

    public final Iterator j(Map map) {
        switch (this.f15850c) {
            case 0:
                gi.k.m(map, "$this$collectionIterator");
                break;
            default:
                gi.k.m(map, "$this$collectionIterator");
                break;
        }
        return map.entrySet().iterator();
    }

    public final int k(Map map) {
        switch (this.f15850c) {
            case 0:
                gi.k.m(map, "$this$collectionSize");
                break;
            default:
                gi.k.m(map, "$this$collectionSize");
                break;
        }
        return map.size();
    }
}
