package q7;

import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class f0 extends q {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final transient p f20720j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final transient Object[] f20721k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final transient int f20722l = 0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final transient int f20723m;

    public f0(p pVar, Object[] objArr, int i6) {
        this.f20720j = pVar;
        this.f20721k = objArr;
        this.f20723m = i6;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final boolean contains(Object obj) {
        if (!(obj instanceof Map.Entry)) {
            return false;
        }
        Map.Entry entry = (Map.Entry) obj;
        Object key = entry.getKey();
        Object value = entry.getValue();
        return value != null && value.equals(this.f20720j.get(key));
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
    public final Iterator iterator() {
        o oVarZ = this.f20767h;
        if (oVarZ == null) {
            oVarZ = z();
            this.f20767h = oVarZ;
        }
        return oVarZ.listIterator(0);
    }

    @Override // q7.l
    public final int s(Object[] objArr) {
        o oVarZ = this.f20767h;
        if (oVarZ == null) {
            oVarZ = z();
            this.f20767h = oVarZ;
        }
        return oVarZ.s(objArr);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final int size() {
        return this.f20723m;
    }

    public final o z() {
        return new e0(this);
    }
}
