package q7;

import java.io.Serializable;
import java.util.Comparator;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class y0 extends e implements Serializable {

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final /* synthetic */ int f20791n = 0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final transient r6.c f20792k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final transient k f20793l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final transient x0 f20794m;

    public y0(b0 b0Var) {
        super(b0Var);
        f fVar = f.OPEN;
        this.f20793l = new k(b0Var, false, null, fVar, false, null, fVar);
        x0 x0Var = new x0(1, null);
        this.f20794m = x0Var;
        x0Var.f20790i = x0Var;
        x0Var.f20789h = x0Var;
        this.f20792k = new r6.c();
    }

    @Override // java.util.AbstractCollection, java.util.Collection
    public final void clear() {
        k kVar = this.f20793l;
        if (kVar.f20746h || kVar.f20749k) {
            t0 t0Var = new t0(this, 0);
            while (t0Var.hasNext()) {
                t0Var.next();
                t0Var.remove();
            }
            return;
        }
        x0 x0Var = this.f20794m;
        x0 x0Var2 = x0Var.f20790i;
        while (x0Var2 != x0Var) {
            x0 x0Var3 = x0Var2.f20790i;
            x0Var2.f20783b = 0;
            x0Var2.f20787f = null;
            x0Var2.f20788g = null;
            x0Var2.f20789h = null;
            x0Var2.f20790i = null;
            x0Var2 = x0Var3;
        }
        x0Var.f20790i = x0Var;
        x0Var.f20789h = x0Var;
        this.f20792k.f21244h = null;
    }

    @Override // q7.v
    public final boolean d(int i6, Object obj) {
        k9.c.i(0, "newCount");
        k9.c.i(i6, "oldCount");
        xn.s.f(this.f20793l.a(obj));
        r6.c cVar = this.f20792k;
        x0 x0Var = (x0) cVar.get();
        if (x0Var == null) {
            return i6 == 0;
        }
        int[] iArr = new int[1];
        cVar.g(x0Var, x0Var.p(this.f20714i, obj, i6, iArr));
        return iArr[0] == i6;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable
    public final Iterator iterator() {
        return new a0(this, ((b) entrySet()).iterator());
    }

    @Override // q7.v
    public final int j(Object obj) {
        try {
            x0 x0Var = (x0) this.f20792k.get();
            if (this.f20793l.a(obj) && x0Var != null) {
                return x0Var.e(this.f20714i, obj);
            }
        } catch (ClassCastException | NullPointerException unused) {
        }
        return 0;
    }

    @Override // q7.v
    public final int l(int i6, Object obj) {
        k9.c.i(i6, "occurrences");
        if (i6 == 0) {
            return j(obj);
        }
        r6.c cVar = this.f20792k;
        x0 x0Var = (x0) cVar.get();
        int[] iArr = new int[1];
        try {
            if (this.f20793l.a(obj) && x0Var != null) {
                cVar.g(x0Var, x0Var.k(this.f20714i, obj, i6, iArr));
                return iArr[0];
            }
        } catch (ClassCastException | NullPointerException unused) {
        }
        return 0;
    }

    @Override // q7.o0
    public final o0 n(Object obj, f fVar) {
        return new y0(this.f20792k, this.f20793l.b(new k(this.f20714i, false, null, f.OPEN, true, obj, fVar)), this.f20794m);
    }

    @Override // q7.o0
    public final o0 q(Object obj, f fVar) {
        return new y0(this.f20792k, this.f20793l.b(new k(this.f20714i, true, obj, fVar, false, null, f.OPEN)), this.f20794m);
    }

    public final int s(int i6, Object obj) {
        k9.c.i(i6, "occurrences");
        if (i6 == 0) {
            return j(obj);
        }
        xn.s.f(this.f20793l.a(obj));
        r6.c cVar = this.f20792k;
        x0 x0Var = (x0) cVar.get();
        Comparator comparator = this.f20714i;
        if (x0Var != null) {
            int[] iArr = new int[1];
            cVar.g(x0Var, x0Var.a(comparator, obj, i6, iArr));
            return iArr[0];
        }
        comparator.compare(obj, obj);
        x0 x0Var2 = new x0(i6, obj);
        x0 x0Var3 = this.f20794m;
        x0Var3.f20790i = x0Var2;
        x0Var2.f20789h = x0Var3;
        x0Var2.f20790i = x0Var3;
        x0Var3.f20789h = x0Var2;
        cVar.g(x0Var, x0Var2);
        return 0;
    }

    @Override // java.util.AbstractCollection, java.util.Collection
    public final int size() {
        long jV = v(w0.f20779e);
        if (jV > 2147483647L) {
            return Integer.MAX_VALUE;
        }
        if (jV < -2147483648L) {
            return Integer.MIN_VALUE;
        }
        return (int) jV;
    }

    public final long t(w0 w0Var, x0 x0Var) {
        if (x0Var == null) {
            return 0L;
        }
        k kVar = this.f20793l;
        int iCompare = this.f20714i.compare(kVar.f20750l, x0Var.f20782a);
        if (iCompare > 0) {
            return t(w0Var, x0Var.f20788g);
        }
        if (iCompare != 0) {
            return t(w0Var, x0Var.f20787f) + w0Var.b(x0Var.f20788g) + ((long) w0Var.a(x0Var));
        }
        int iOrdinal = kVar.f20751m.ordinal();
        if (iOrdinal == 0) {
            return w0Var.b(x0Var.f20788g) + ((long) w0Var.a(x0Var));
        }
        if (iOrdinal == 1) {
            return w0Var.b(x0Var.f20788g);
        }
        throw new AssertionError();
    }

    public final long u(w0 w0Var, x0 x0Var) {
        if (x0Var == null) {
            return 0L;
        }
        k kVar = this.f20793l;
        int iCompare = this.f20714i.compare(kVar.f20747i, x0Var.f20782a);
        if (iCompare < 0) {
            return u(w0Var, x0Var.f20787f);
        }
        if (iCompare != 0) {
            return u(w0Var, x0Var.f20788g) + w0Var.b(x0Var.f20787f) + ((long) w0Var.a(x0Var));
        }
        int iOrdinal = kVar.f20748j.ordinal();
        if (iOrdinal == 0) {
            return w0Var.b(x0Var.f20787f) + ((long) w0Var.a(x0Var));
        }
        if (iOrdinal == 1) {
            return w0Var.b(x0Var.f20787f);
        }
        throw new AssertionError();
    }

    public final long v(w0 w0Var) {
        x0 x0Var = (x0) this.f20792k.get();
        long jB = w0Var.b(x0Var);
        k kVar = this.f20793l;
        if (kVar.f20746h) {
            jB -= u(w0Var, x0Var);
        }
        return kVar.f20749k ? jB - t(w0Var, x0Var) : jB;
    }

    public final void w(Object obj) {
        k9.c.i(0, "count");
        if (this.f20793l.a(obj)) {
            r6.c cVar = this.f20792k;
            x0 x0Var = (x0) cVar.get();
            if (x0Var == null) {
                return;
            }
            cVar.g(x0Var, x0Var.q(this.f20714i, obj, new int[1]));
        }
    }

    public y0(r6.c cVar, k kVar, x0 x0Var) {
        super(kVar.f20745e);
        this.f20792k = cVar;
        this.f20793l = kVar;
        this.f20794m = x0Var;
    }
}
