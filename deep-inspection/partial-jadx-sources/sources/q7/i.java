package q7;

import java.lang.reflect.Array;
import java.util.Comparator;
import java.util.Iterator;
import java.util.NavigableSet;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public abstract class i extends j implements o0, v {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public transient c0 f20732e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public transient q0 f20733h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public transient b f20734i;

    @Override // q7.o0
    public final o0 c() {
        return ((d) this).f20710j;
    }

    @Override // q7.o0
    public final Comparator comparator() {
        c0 c0Var = this.f20732e;
        if (c0Var != null) {
            return c0Var;
        }
        Comparator comparator = ((d) this).f20710j.f20714i;
        c0 c0VarA = (comparator instanceof c0 ? (c0) comparator : new h(comparator)).a();
        this.f20732e = c0VarA;
        return c0VarA;
    }

    @Override // q7.v
    public final boolean d(int i6, Object obj) {
        return ((y0) ((d) this).f20710j).d(i6, obj);
    }

    @Override // q7.o0
    public final x e() {
        return ((d) this).f20710j.m();
    }

    @Override // q7.o0, q7.v
    public final Set entrySet() {
        b bVar = this.f20734i;
        if (bVar != null) {
            return bVar;
        }
        b bVar2 = new b(this, 1);
        this.f20734i = bVar2;
        return bVar2;
    }

    @Override // q7.o0
    public final x f() {
        return ((d) this).f20710j.g();
    }

    @Override // q7.o0
    public final x g() {
        return ((d) this).f20710j.f();
    }

    @Override // q7.v
    public final int j(Object obj) {
        return ((y0) ((d) this).f20710j).j(obj);
    }

    @Override // q7.v
    /* JADX INFO: renamed from: k */
    public final NavigableSet a() {
        q0 q0Var = this.f20733h;
        if (q0Var != null) {
            return q0Var;
        }
        q0 q0Var2 = new q0(this);
        this.f20733h = q0Var2;
        return q0Var2;
    }

    @Override // q7.v
    public final int l(int i6, Object obj) {
        return ((y0) ((d) this).f20710j).l(i6, obj);
    }

    @Override // q7.o0
    public final x m() {
        return ((d) this).f20710j.e();
    }

    @Override // q7.o0
    public final o0 n(Object obj, f fVar) {
        return ((e) ((y0) ((d) this).f20710j).q(obj, fVar)).c();
    }

    @Override // q7.o0
    public final o0 o(Object obj, f fVar, Object obj2, f fVar2) {
        return ((e) ((d) this).f20710j.o(obj2, fVar2, obj, fVar)).c();
    }

    @Override // q7.o0
    public final o0 q(Object obj, f fVar) {
        return ((e) ((y0) ((d) this).f20710j).n(obj, fVar)).c();
    }

    @Override // java.util.Collection
    /* JADX INFO: renamed from: s, reason: merged with bridge method [inline-methods] */
    public final boolean equals(Object obj) {
        return obj == this || ((d) this).f20710j.equals(obj);
    }

    @Override // java.util.Collection
    /* JADX INFO: renamed from: t, reason: merged with bridge method [inline-methods] */
    public final int hashCode() {
        return ((d) this).f20710j.hashCode();
    }

    @Override // java.util.Collection
    public final Object[] toArray(Object[] objArr) {
        int size = size();
        if (objArr.length < size) {
            objArr = (Object[]) Array.newInstance(objArr.getClass().getComponentType(), size);
        }
        Iterator it = ((d) this).iterator();
        int i6 = 0;
        while (true) {
            a0 a0Var = (a0) it;
            if (!a0Var.hasNext()) {
                break;
            }
            objArr[i6] = a0Var.next();
            i6++;
        }
        if (objArr.length > size) {
            objArr[size] = null;
        }
        return objArr;
    }

    public final String toString() {
        return entrySet().toString();
    }

    @Override // java.util.Collection
    public final Object[] toArray() {
        return toArray(new Object[size()]);
    }
}
