package q7;

import java.util.Comparator;
import java.util.Iterator;
import java.util.NoSuchElementException;

/* JADX INFO: loaded from: classes.dex */
public final class t0 implements Iterator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20773e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public x0 f20774h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public s0 f20775i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final /* synthetic */ y0 f20776j;

    /* JADX WARN: Code duplicated, block: B:42:0x0095  */
    public t0(y0 y0Var, int i6) {
        x0 x0VarG;
        x0 x0VarD;
        this.f20773e = i6;
        f fVar = f.OPEN;
        x0 x0Var = null;
        if (i6 == 1) {
            this.f20776j = y0Var;
            r6.c cVar = y0Var.f20792k;
            if (((x0) cVar.get()) != null) {
                k kVar = y0Var.f20793l;
                boolean z2 = kVar.f20749k;
                x0 x0Var2 = y0Var.f20794m;
                if (z2) {
                    x0 x0Var3 = (x0) cVar.get();
                    Comparator comparator = y0Var.f20714i;
                    Object obj = kVar.f20750l;
                    x0VarG = x0Var3.g(comparator, obj);
                    if (x0VarG != null) {
                        if (kVar.f20751m == fVar && comparator.compare(obj, x0VarG.f20782a) == 0) {
                            x0VarG = x0VarG.f20789h;
                        }
                    }
                } else {
                    x0VarG = x0Var2.f20789h;
                }
                x0VarG = (x0VarG == x0Var2 || !kVar.a(x0VarG.f20782a)) ? null : x0VarG;
            }
            this.f20774h = x0VarG;
            this.f20775i = null;
            return;
        }
        this.f20776j = y0Var;
        r6.c cVar2 = y0Var.f20792k;
        if (((x0) cVar2.get()) != null) {
            k kVar2 = y0Var.f20793l;
            boolean z3 = kVar2.f20746h;
            x0 x0Var4 = y0Var.f20794m;
            if (z3) {
                x0 x0Var5 = (x0) cVar2.get();
                Comparator comparator2 = y0Var.f20714i;
                Object obj2 = kVar2.f20747i;
                x0VarD = x0Var5.d(comparator2, obj2);
                if (x0VarD != null) {
                    if (kVar2.f20748j == fVar && comparator2.compare(obj2, x0VarD.f20782a) == 0) {
                        x0VarD = x0VarD.f20790i;
                    }
                }
            } else {
                x0VarD = x0Var4.f20790i;
            }
            if (x0VarD != x0Var4 && kVar2.a(x0VarD.f20782a)) {
                x0Var = x0VarD;
            }
        }
        this.f20774h = x0Var;
    }

    public final s0 a() {
        int i6 = this.f20773e;
        y0 y0Var = this.f20776j;
        switch (i6) {
            case 0:
                if (!hasNext()) {
                    throw new NoSuchElementException();
                }
                x0 x0Var = this.f20774h;
                y0Var.getClass();
                s0 s0Var = new s0(y0Var, x0Var);
                this.f20775i = s0Var;
                x0 x0Var2 = this.f20774h.f20790i;
                if (x0Var2 == y0Var.f20794m) {
                    this.f20774h = null;
                } else {
                    this.f20774h = x0Var2;
                }
                return s0Var;
            default:
                if (!hasNext()) {
                    throw new NoSuchElementException();
                }
                x0 x0Var3 = this.f20774h;
                y0Var.getClass();
                s0 s0Var2 = new s0(y0Var, x0Var3);
                this.f20775i = s0Var2;
                x0 x0Var4 = this.f20774h.f20789h;
                if (x0Var4 == y0Var.f20794m) {
                    this.f20774h = null;
                } else {
                    this.f20774h = x0Var4;
                }
                return s0Var2;
        }
    }

    @Override // java.util.Iterator
    public final boolean hasNext() {
        int i6 = this.f20773e;
        y0 y0Var = this.f20776j;
        switch (i6) {
            case 0:
                x0 x0Var = this.f20774h;
                if (x0Var != null) {
                    if (!y0Var.f20793l.c(x0Var.f20782a)) {
                        return true;
                    }
                    this.f20774h = null;
                }
                return false;
            default:
                x0 x0Var2 = this.f20774h;
                if (x0Var2 != null) {
                    if (!y0Var.f20793l.d(x0Var2.f20782a)) {
                        return true;
                    }
                    this.f20774h = null;
                }
                return false;
        }
    }

    @Override // java.util.Iterator
    public final /* bridge */ /* synthetic */ Object next() {
        switch (this.f20773e) {
            case 0:
                break;
            default:
                break;
        }
        return a();
    }

    @Override // java.util.Iterator
    public final void remove() {
        int i6 = this.f20773e;
        y0 y0Var = this.f20776j;
        switch (i6) {
            case 0:
                s0 s0Var = this.f20775i;
                if (!(s0Var != null)) {
                    throw new IllegalStateException("no calls to next() since the last call to remove()");
                }
                y0Var.w(s0Var.f20771e.f20782a);
                this.f20775i = null;
                return;
            default:
                s0 s0Var2 = this.f20775i;
                if (!(s0Var2 != null)) {
                    throw new IllegalStateException("no calls to next() since the last call to remove()");
                }
                y0Var.w(s0Var2.f20771e.f20782a);
                this.f20775i = null;
                return;
        }
    }
}
