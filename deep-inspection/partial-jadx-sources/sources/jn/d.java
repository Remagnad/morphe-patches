package jn;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;

/* JADX INFO: loaded from: classes2.dex */
public final class d extends f0 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f15761b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final c f15762c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public d(gn.b bVar, int i6) {
        super(bVar);
        this.f15761b = i6;
        if (i6 == 1) {
            gi.k.m(bVar, "eSerializer");
            super(bVar);
            this.f15762c = new c(bVar.getDescriptor(), 2);
        } else if (i6 != 2) {
            gi.k.m(bVar, "element");
            this.f15762c = new c(bVar.getDescriptor(), 1);
        } else {
            gi.k.m(bVar, "eSerializer");
            super(bVar);
            this.f15762c = new c(bVar.getDescriptor(), 3);
        }
    }

    @Override // jn.a
    public final Object a() {
        switch (this.f15761b) {
            case 0:
                return new ArrayList();
            case 1:
                return new HashSet();
            default:
                return new LinkedHashSet();
        }
    }

    @Override // jn.a
    public final int b(Object obj) {
        switch (this.f15761b) {
            case 0:
                ArrayList arrayList = (ArrayList) obj;
                gi.k.m(arrayList, "$this$builderSize");
                return arrayList.size();
            case 1:
                HashSet hashSet = (HashSet) obj;
                gi.k.m(hashSet, "$this$builderSize");
                return hashSet.size();
            default:
                LinkedHashSet linkedHashSet = (LinkedHashSet) obj;
                gi.k.m(linkedHashSet, "$this$builderSize");
                return linkedHashSet.size();
        }
    }

    @Override // jn.a
    public final Iterator c(Object obj) {
        switch (this.f15761b) {
            case 0:
                List list = (List) obj;
                gi.k.m(list, "$this$collectionIterator");
                return list.iterator();
            case 1:
                return j((Set) obj);
            default:
                return j((Set) obj);
        }
    }

    @Override // jn.a
    public final int d(Object obj) {
        switch (this.f15761b) {
            case 0:
                List list = (List) obj;
                gi.k.m(list, "$this$collectionSize");
                return list.size();
            case 1:
                return k((Set) obj);
            default:
                return k((Set) obj);
        }
    }

    @Override // jn.a
    public final Object g(Object obj) {
        switch (this.f15761b) {
            case 0:
                gi.k.m(null, "$this$toBuilder");
                throw null;
            case 1:
                gi.k.m(null, "$this$toBuilder");
                throw null;
            default:
                gi.k.m(null, "$this$toBuilder");
                throw null;
        }
    }

    @Override // gn.a
    public final hn.g getDescriptor() {
        return this.f15762c;
    }

    @Override // jn.a
    public final Object h(Object obj) {
        switch (this.f15761b) {
            case 0:
                ArrayList arrayList = (ArrayList) obj;
                gi.k.m(arrayList, "$this$toResult");
                return arrayList;
            case 1:
                HashSet hashSet = (HashSet) obj;
                gi.k.m(hashSet, "$this$toResult");
                return hashSet;
            default:
                LinkedHashSet linkedHashSet = (LinkedHashSet) obj;
                gi.k.m(linkedHashSet, "$this$toResult");
                return linkedHashSet;
        }
    }

    @Override // jn.f0
    public final void i(int i6, Object obj, Object obj2) {
        switch (this.f15761b) {
            case 0:
                ArrayList arrayList = (ArrayList) obj;
                gi.k.m(arrayList, "$this$insert");
                arrayList.add(i6, obj2);
                break;
            case 1:
                HashSet hashSet = (HashSet) obj;
                gi.k.m(hashSet, "$this$insert");
                hashSet.add(obj2);
                break;
            default:
                LinkedHashSet linkedHashSet = (LinkedHashSet) obj;
                gi.k.m(linkedHashSet, "$this$insert");
                linkedHashSet.add(obj2);
                break;
        }
    }

    public final Iterator j(Set set) {
        switch (this.f15761b) {
            case 1:
                gi.k.m(set, "$this$collectionIterator");
                break;
            default:
                gi.k.m(set, "$this$collectionIterator");
                break;
        }
        return set.iterator();
    }

    public final int k(Set set) {
        switch (this.f15761b) {
            case 1:
                gi.k.m(set, "$this$collectionSize");
                break;
            default:
                gi.k.m(set, "$this$collectionSize");
                break;
        }
        return set.size();
    }
}
