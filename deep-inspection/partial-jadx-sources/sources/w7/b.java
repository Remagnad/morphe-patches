package w7;

/* JADX INFO: loaded from: classes.dex */
public final class b extends x7.a {
    static {
        new b(0);
        c cVar = c.f24787r;
        d(cVar);
        c cVar2 = c.f24788s;
        d(cVar2);
        c cVar3 = c.f24786q;
        d(cVar3);
        c cVar4 = c.f24785p;
        d(cVar4);
        c cVar5 = c.f24792x;
        d(cVar5);
        d(c.w);
        d(c.f24794z);
        e(cVar, cVar);
        e(cVar2, cVar2);
        e(cVar3, cVar3);
        e(cVar4, cVar4);
        e(cVar5, cVar5);
        e(cVar, cVar5);
        e(cVar2, cVar5);
        e(cVar3, cVar5);
        e(cVar4, cVar5);
        e(cVar2, cVar);
        c cVar6 = c.O;
        e(cVar6, cVar);
        c cVar7 = c.P;
        e(cVar7, cVar);
        c cVar8 = c.N;
        e(cVar8, cVar);
        c cVar9 = c.M;
        e(cVar9, cVar);
        c cVar10 = c.Q;
        e(cVar10, cVar);
        c cVar11 = c.J;
        e(cVar11, cVar);
        c cVar12 = c.K;
        e(cVar12, cVar);
        c cVar13 = c.L;
        e(cVar13, cVar);
        c cVar14 = c.R;
        e(cVar14, cVar);
        f(cVar, cVar6, cVar);
        f(cVar2, cVar7, cVar);
        f(cVar3, cVar8, cVar);
        f(cVar4, cVar9, cVar);
        f(cVar5, cVar10, cVar);
        f(cVar, cVar11, cVar);
        f(cVar, cVar12, cVar);
        f(cVar, cVar13, cVar);
        f(cVar, cVar14, cVar);
    }

    public b(int i6) {
        super(i6);
    }

    public static void d(c cVar) {
        new b(1).g(0, cVar);
    }

    public static void e(c cVar, c cVar2) {
        b bVar = new b(2);
        bVar.g(0, cVar);
        bVar.g(1, cVar2);
    }

    public static void f(c cVar, c cVar2, c cVar3) {
        b bVar = new b(3);
        bVar.g(0, cVar);
        bVar.g(1, cVar2);
        bVar.g(2, cVar3);
    }

    public final c c(int i6) {
        try {
            Object obj = this.f25228h[i6];
            if (obj != null) {
                return (c) obj;
            }
            throw new NullPointerException("unset: " + i6);
        } catch (ArrayIndexOutOfBoundsException unused) {
            if (i6 < 0) {
                throw new IndexOutOfBoundsException("n < 0");
            }
            throw new IndexOutOfBoundsException("n >= size()");
        }
    }

    public final void g(int i6, c cVar) {
        if (!this.f25227e) {
            throw new x7.b();
        }
        try {
            this.f25228h[i6] = cVar;
        } catch (ArrayIndexOutOfBoundsException unused) {
            if (i6 >= 0) {
                throw new IndexOutOfBoundsException("n >= size()");
            }
            throw new IndexOutOfBoundsException("n < 0");
        }
    }
}
