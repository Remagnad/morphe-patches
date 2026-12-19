package q7;

import java.util.Comparator;

/* JADX INFO: loaded from: classes.dex */
public final class x0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f20782a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f20783b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f20784c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public long f20785d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f20786e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public x0 f20787f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public x0 f20788g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public x0 f20789h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public x0 f20790i;

    public x0(int i6, Object obj) {
        xn.s.f(i6 > 0);
        this.f20782a = obj;
        this.f20783b = i6;
        this.f20785d = i6;
        this.f20784c = 1;
        this.f20786e = 1;
        this.f20787f = null;
        this.f20788g = null;
    }

    public final x0 a(Comparator comparator, Object obj, int i6, int[] iArr) {
        int iCompare = comparator.compare(obj, this.f20782a);
        if (iCompare < 0) {
            x0 x0Var = this.f20787f;
            if (x0Var == null) {
                iArr[0] = 0;
                b(i6, obj);
                return this;
            }
            int i10 = x0Var.f20786e;
            x0 x0VarA = x0Var.a(comparator, obj, i6, iArr);
            this.f20787f = x0VarA;
            if (iArr[0] == 0) {
                this.f20784c++;
            }
            this.f20785d += (long) i6;
            return x0VarA.f20786e == i10 ? this : h();
        }
        if (iCompare <= 0) {
            int i11 = this.f20783b;
            iArr[0] = i11;
            long j10 = i6;
            xn.s.f(((long) i11) + j10 <= 2147483647L);
            this.f20783b += i6;
            this.f20785d += j10;
            return this;
        }
        x0 x0Var2 = this.f20788g;
        if (x0Var2 == null) {
            iArr[0] = 0;
            c(i6, obj);
            return this;
        }
        int i12 = x0Var2.f20786e;
        x0 x0VarA2 = x0Var2.a(comparator, obj, i6, iArr);
        this.f20788g = x0VarA2;
        if (iArr[0] == 0) {
            this.f20784c++;
        }
        this.f20785d += (long) i6;
        return x0VarA2.f20786e == i12 ? this : h();
    }

    public final void b(int i6, Object obj) {
        x0 x0Var = new x0(i6, obj);
        this.f20787f = x0Var;
        x0 x0Var2 = this.f20789h;
        int i10 = y0.f20791n;
        x0Var2.f20790i = x0Var;
        x0Var.f20789h = x0Var2;
        x0Var.f20790i = this;
        this.f20789h = x0Var;
        this.f20786e = Math.max(2, this.f20786e);
        this.f20784c++;
        this.f20785d += (long) i6;
    }

    public final void c(int i6, Object obj) {
        x0 x0Var = new x0(i6, obj);
        this.f20788g = x0Var;
        x0 x0Var2 = this.f20790i;
        int i10 = y0.f20791n;
        this.f20790i = x0Var;
        x0Var.f20789h = this;
        x0Var.f20790i = x0Var2;
        x0Var2.f20789h = x0Var;
        this.f20786e = Math.max(2, this.f20786e);
        this.f20784c++;
        this.f20785d += (long) i6;
    }

    public final x0 d(Comparator comparator, Object obj) {
        x0 x0VarD;
        int iCompare = comparator.compare(obj, this.f20782a);
        if (iCompare < 0) {
            x0 x0Var = this.f20787f;
            return (x0Var == null || (x0VarD = x0Var.d(comparator, obj)) == null) ? this : x0VarD;
        }
        if (iCompare == 0) {
            return this;
        }
        x0 x0Var2 = this.f20788g;
        if (x0Var2 == null) {
            return null;
        }
        return x0Var2.d(comparator, obj);
    }

    public final int e(Comparator comparator, Object obj) {
        int iCompare = comparator.compare(obj, this.f20782a);
        if (iCompare < 0) {
            x0 x0Var = this.f20787f;
            if (x0Var == null) {
                return 0;
            }
            return x0Var.e(comparator, obj);
        }
        if (iCompare <= 0) {
            return this.f20783b;
        }
        x0 x0Var2 = this.f20788g;
        if (x0Var2 == null) {
            return 0;
        }
        return x0Var2.e(comparator, obj);
    }

    public final x0 f() {
        int i6 = this.f20783b;
        this.f20783b = 0;
        x0 x0Var = this.f20789h;
        x0 x0Var2 = this.f20790i;
        int i10 = y0.f20791n;
        x0Var.f20790i = x0Var2;
        x0Var2.f20789h = x0Var;
        x0 x0Var3 = this.f20787f;
        if (x0Var3 == null) {
            return this.f20788g;
        }
        x0 x0Var4 = this.f20788g;
        if (x0Var4 == null) {
            return x0Var3;
        }
        if (x0Var3.f20786e >= x0Var4.f20786e) {
            x0 x0Var5 = this.f20789h;
            x0Var5.f20787f = x0Var3.l(x0Var5);
            x0Var5.f20788g = this.f20788g;
            x0Var5.f20784c = this.f20784c - 1;
            x0Var5.f20785d = this.f20785d - ((long) i6);
            return x0Var5.h();
        }
        x0 x0Var6 = this.f20790i;
        x0Var6.f20788g = x0Var4.m(x0Var6);
        x0Var6.f20787f = this.f20787f;
        x0Var6.f20784c = this.f20784c - 1;
        x0Var6.f20785d = this.f20785d - ((long) i6);
        return x0Var6.h();
    }

    public final x0 g(Comparator comparator, Object obj) {
        x0 x0VarG;
        int iCompare = comparator.compare(obj, this.f20782a);
        if (iCompare > 0) {
            x0 x0Var = this.f20788g;
            return (x0Var == null || (x0VarG = x0Var.g(comparator, obj)) == null) ? this : x0VarG;
        }
        if (iCompare == 0) {
            return this;
        }
        x0 x0Var2 = this.f20787f;
        if (x0Var2 == null) {
            return null;
        }
        return x0Var2.g(comparator, obj);
    }

    public final x0 h() {
        x0 x0Var = this.f20787f;
        int i6 = x0Var == null ? 0 : x0Var.f20786e;
        x0 x0Var2 = this.f20788g;
        int i10 = i6 - (x0Var2 == null ? 0 : x0Var2.f20786e);
        if (i10 == -2) {
            x0 x0Var3 = x0Var2.f20787f;
            int i11 = x0Var3 == null ? 0 : x0Var3.f20786e;
            x0 x0Var4 = x0Var2.f20788g;
            if (i11 - (x0Var4 != null ? x0Var4.f20786e : 0) > 0) {
                this.f20788g = x0Var2.o();
            }
            return n();
        }
        if (i10 != 2) {
            j();
            return this;
        }
        x0 x0Var5 = x0Var.f20787f;
        int i12 = x0Var5 == null ? 0 : x0Var5.f20786e;
        x0 x0Var6 = x0Var.f20788g;
        if (i12 - (x0Var6 != null ? x0Var6.f20786e : 0) < 0) {
            this.f20787f = x0Var.n();
        }
        return o();
    }

    public final void i() {
        x0 x0Var = this.f20787f;
        int i6 = y0.f20791n;
        int i10 = (x0Var == null ? 0 : x0Var.f20784c) + 1;
        x0 x0Var2 = this.f20788g;
        this.f20784c = (x0Var2 != null ? x0Var2.f20784c : 0) + i10;
        this.f20785d = (x0Var2 != null ? x0Var2.f20785d : 0L) + (x0Var == null ? 0L : x0Var.f20785d) + ((long) this.f20783b);
        j();
    }

    public final void j() {
        x0 x0Var = this.f20787f;
        int i6 = x0Var == null ? 0 : x0Var.f20786e;
        x0 x0Var2 = this.f20788g;
        this.f20786e = Math.max(i6, x0Var2 != null ? x0Var2.f20786e : 0) + 1;
    }

    public final x0 k(Comparator comparator, Object obj, int i6, int[] iArr) {
        int iCompare = comparator.compare(obj, this.f20782a);
        if (iCompare < 0) {
            x0 x0Var = this.f20787f;
            if (x0Var == null) {
                iArr[0] = 0;
                return this;
            }
            this.f20787f = x0Var.k(comparator, obj, i6, iArr);
            int i10 = iArr[0];
            if (i10 > 0) {
                if (i6 >= i10) {
                    this.f20784c--;
                    this.f20785d -= (long) i10;
                } else {
                    this.f20785d -= (long) i6;
                }
            }
            return i10 == 0 ? this : h();
        }
        if (iCompare <= 0) {
            int i11 = this.f20783b;
            iArr[0] = i11;
            if (i6 >= i11) {
                return f();
            }
            this.f20783b = i11 - i6;
            this.f20785d -= (long) i6;
            return this;
        }
        x0 x0Var2 = this.f20788g;
        if (x0Var2 == null) {
            iArr[0] = 0;
            return this;
        }
        this.f20788g = x0Var2.k(comparator, obj, i6, iArr);
        int i12 = iArr[0];
        if (i12 > 0) {
            if (i6 >= i12) {
                this.f20784c--;
                this.f20785d -= (long) i12;
            } else {
                this.f20785d -= (long) i6;
            }
        }
        return h();
    }

    public final x0 l(x0 x0Var) {
        x0 x0Var2 = this.f20788g;
        if (x0Var2 == null) {
            return this.f20787f;
        }
        this.f20788g = x0Var2.l(x0Var);
        this.f20784c--;
        this.f20785d -= (long) x0Var.f20783b;
        return h();
    }

    public final x0 m(x0 x0Var) {
        x0 x0Var2 = this.f20787f;
        if (x0Var2 == null) {
            return this.f20788g;
        }
        this.f20787f = x0Var2.m(x0Var);
        this.f20784c--;
        this.f20785d -= (long) x0Var.f20783b;
        return h();
    }

    public final x0 n() {
        x0 x0Var = this.f20788g;
        if (!(x0Var != null)) {
            throw new IllegalStateException();
        }
        this.f20788g = x0Var.f20787f;
        x0Var.f20787f = this;
        x0Var.f20785d = this.f20785d;
        x0Var.f20784c = this.f20784c;
        i();
        x0Var.j();
        return x0Var;
    }

    public final x0 o() {
        x0 x0Var = this.f20787f;
        if (!(x0Var != null)) {
            throw new IllegalStateException();
        }
        this.f20787f = x0Var.f20788g;
        x0Var.f20788g = this;
        x0Var.f20785d = this.f20785d;
        x0Var.f20784c = this.f20784c;
        i();
        x0Var.j();
        return x0Var;
    }

    public final x0 p(Comparator comparator, Object obj, int i6, int[] iArr) {
        int iCompare = comparator.compare(obj, this.f20782a);
        if (iCompare < 0) {
            x0 x0Var = this.f20787f;
            if (x0Var == null) {
                iArr[0] = 0;
                return this;
            }
            this.f20787f = x0Var.p(comparator, obj, i6, iArr);
            int i10 = iArr[0];
            if (i10 == i6) {
                if (i10 != 0) {
                    this.f20784c--;
                }
                this.f20785d += (long) (0 - i10);
            }
            return h();
        }
        if (iCompare <= 0) {
            int i11 = this.f20783b;
            iArr[0] = i11;
            return i6 == i11 ? f() : this;
        }
        x0 x0Var2 = this.f20788g;
        if (x0Var2 == null) {
            iArr[0] = 0;
            return this;
        }
        this.f20788g = x0Var2.p(comparator, obj, i6, iArr);
        int i12 = iArr[0];
        if (i12 == i6) {
            if (i12 != 0) {
                this.f20784c--;
            }
            this.f20785d += (long) (0 - i12);
        }
        return h();
    }

    public final x0 q(Comparator comparator, Object obj, int[] iArr) {
        int iCompare = comparator.compare(obj, this.f20782a);
        if (iCompare < 0) {
            x0 x0Var = this.f20787f;
            if (x0Var == null) {
                iArr[0] = 0;
                return this;
            }
            this.f20787f = x0Var.q(comparator, obj, iArr);
            int i6 = iArr[0];
            if (i6 != 0) {
                this.f20784c--;
            }
            this.f20785d += (long) (0 - i6);
            return h();
        }
        if (iCompare <= 0) {
            iArr[0] = this.f20783b;
            return f();
        }
        x0 x0Var2 = this.f20788g;
        if (x0Var2 == null) {
            iArr[0] = 0;
            return this;
        }
        this.f20788g = x0Var2.q(comparator, obj, iArr);
        int i10 = iArr[0];
        if (i10 != 0) {
            this.f20784c--;
        }
        this.f20785d += (long) (0 - i10);
        return h();
    }

    public final String toString() {
        return new z(this.f20783b, this.f20782a).toString();
    }
}
