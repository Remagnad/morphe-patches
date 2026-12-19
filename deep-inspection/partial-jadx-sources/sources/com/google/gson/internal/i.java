package com.google.gson.internal;

import androidx.datastore.preferences.protobuf.f1;
import androidx.datastore.preferences.protobuf.j1;
import java.util.AbstractMap;
import java.util.AbstractSet;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class i extends AbstractSet {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f5723e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ AbstractMap f5724h;

    public /* synthetic */ i(AbstractMap abstractMap, int i6) {
        this.f5723e = i6;
        this.f5724h = abstractMap;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean add(Object obj) {
        switch (this.f5723e) {
            case 2:
                Map.Entry entry = (Map.Entry) obj;
                if (contains(entry)) {
                    return false;
                }
                ((f1) this.f5724h).m((Comparable) entry.getKey(), entry.getValue());
                return true;
            default:
                return super.add(obj);
        }
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final void clear() {
        int i6 = this.f5723e;
        AbstractMap abstractMap = this.f5724h;
        switch (i6) {
            case 0:
                ((l) abstractMap).clear();
                break;
            case 1:
                ((l) abstractMap).clear();
                break;
            default:
                ((f1) abstractMap).clear();
                break;
        }
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean contains(Object obj) {
        int i6 = this.f5723e;
        AbstractMap abstractMap = this.f5724h;
        switch (i6) {
            case 0:
                return (obj instanceof Map.Entry) && ((l) abstractMap).b((Map.Entry) obj) != null;
            case 1:
                return ((l) abstractMap).containsKey(obj);
            default:
                Map.Entry entry = (Map.Entry) obj;
                Object objG = ((f1) abstractMap).get(entry.getKey());
                Object value = entry.getValue();
                if (objG != value) {
                    return objG != null && objG.equals(value);
                }
                return true;
        }
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
    public Iterator iterator() {
        switch (this.f5723e) {
            case 0:
                return new h(this);
            case 1:
                return new h(this, 0);
            default:
                return new j1((f1) this.f5724h);
        }
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean remove(Object obj) {
        l lVar;
        k kVarB;
        k kVarA;
        int i6 = this.f5723e;
        AbstractMap abstractMap = this.f5724h;
        switch (i6) {
            case 0:
                if (!(obj instanceof Map.Entry) || (kVarB = (lVar = (l) abstractMap).b((Map.Entry) obj)) == null) {
                    return false;
                }
                lVar.d(kVarB, true);
                return true;
            case 1:
                l lVar2 = (l) abstractMap;
                lVar2.getClass();
                if (obj != null) {
                    try {
                        kVarA = lVar2.a(obj, false);
                    } catch (ClassCastException unused) {
                        kVarA = null;
                    }
                    break;
                } else {
                    kVarA = null;
                }
                if (kVarA != null) {
                    lVar2.d(kVarA, true);
                }
                return kVarA != null;
            default:
                Map.Entry entry = (Map.Entry) obj;
                if (!contains(entry)) {
                    return false;
                }
                ((f1) abstractMap).remove(entry.getKey());
                return true;
        }
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final int size() {
        int i6 = this.f5723e;
        AbstractMap abstractMap = this.f5724h;
        switch (i6) {
            case 0:
                return ((l) abstractMap).f5742j;
            case 1:
                return ((l) abstractMap).f5742j;
            default:
                return ((f1) abstractMap).size();
        }
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ i(f1 f1Var) {
        this(f1Var, 2);
        this.f5723e = 2;
    }
}
