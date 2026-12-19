package q7;

import java.util.Comparator;
import java.util.NavigableSet;

/* JADX INFO: loaded from: classes.dex */
public abstract class e extends c implements o0 {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final Comparator f20714i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public transient d f20715j;

    public e(Comparator comparator) {
        comparator.getClass();
        this.f20714i = comparator;
    }

    @Override // q7.o0
    public final o0 c() {
        d dVar = this.f20715j;
        if (dVar != null) {
            return dVar;
        }
        d dVar2 = new d(this);
        this.f20715j = dVar2;
        return dVar2;
    }

    @Override // q7.o0
    public final Comparator comparator() {
        return this.f20714i;
    }

    @Override // q7.o0
    public final x e() {
        t0 t0Var = new t0((y0) this, 0);
        if (!t0Var.hasNext()) {
            return null;
        }
        x xVar = (x) t0Var.next();
        z zVar = new z(xVar.a(), xVar.b());
        t0Var.remove();
        return zVar;
    }

    @Override // q7.o0
    public final x f() {
        t0 t0Var = new t0((y0) this, 1);
        if (t0Var.hasNext()) {
            return (x) t0Var.next();
        }
        return null;
    }

    @Override // q7.o0
    public final x g() {
        t0 t0Var = new t0((y0) this, 0);
        if (t0Var.hasNext()) {
            return (x) t0Var.next();
        }
        return null;
    }

    @Override // q7.v
    /* JADX INFO: renamed from: k, reason: merged with bridge method [inline-methods] */
    public final NavigableSet a() {
        q0 q0Var = this.f20708e;
        if (q0Var != null) {
            return q0Var;
        }
        q0 q0Var2 = new q0(this);
        this.f20708e = q0Var2;
        return q0Var2;
    }

    @Override // q7.o0
    public final x m() {
        t0 t0Var = new t0((y0) this, 1);
        if (!t0Var.hasNext()) {
            return null;
        }
        x xVar = (x) t0Var.next();
        z zVar = new z(xVar.a(), xVar.b());
        t0Var.remove();
        return zVar;
    }

    @Override // q7.o0
    public final o0 o(Object obj, f fVar, Object obj2, f fVar2) {
        return ((y0) ((y0) this).q(obj, fVar)).n(obj2, fVar2);
    }

    public e() {
        this(b0.f20707e);
    }
}
