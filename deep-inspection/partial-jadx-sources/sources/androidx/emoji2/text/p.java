package androidx.emoji2.text;

import android.util.SparseArray;

/* JADX INFO: loaded from: classes.dex */
public final class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f1989a = 1;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final t f1990b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public t f1991c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public t f1992d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f1993e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f1994f;

    public p(t tVar) {
        this.f1990b = tVar;
        this.f1991c = tVar;
    }

    public final int a(int i6) {
        SparseArray sparseArray = this.f1991c.f2009a;
        t tVar = sparseArray == null ? null : (t) sparseArray.get(i6);
        int i10 = 1;
        if (this.f1989a == 2) {
            if (tVar != null) {
                this.f1991c = tVar;
                this.f1994f++;
            } else {
                if (i6 == 65038) {
                    b();
                } else {
                    if (!(i6 == 65039)) {
                        t tVar2 = this.f1991c;
                        if (tVar2.f2010b != null) {
                            if (this.f1994f != 1) {
                                this.f1992d = tVar2;
                                b();
                            } else if (c()) {
                                this.f1992d = this.f1991c;
                                b();
                            } else {
                                b();
                            }
                            i10 = 3;
                        } else {
                            b();
                        }
                    }
                }
            }
            i10 = 2;
        } else if (tVar == null) {
            b();
        } else {
            this.f1989a = 2;
            this.f1991c = tVar;
            this.f1994f = 1;
            i10 = 2;
        }
        this.f1993e = i6;
        return i10;
    }

    public final void b() {
        this.f1989a = 1;
        this.f1991c = this.f1990b;
        this.f1994f = 0;
    }

    public final boolean c() {
        k1.a aVarC = this.f1991c.f2010b.c();
        int iA = aVarC.a(6);
        if ((iA == 0 || aVarC.f16022b.get(iA + aVarC.f16021a) == 0) ? false : true) {
            return true;
        }
        return this.f1993e == 65039;
    }
}
