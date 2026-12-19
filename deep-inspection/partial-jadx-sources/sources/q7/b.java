package q7;

import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class b extends y {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f20705e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final /* synthetic */ v f20706h;

    public /* synthetic */ b(v vVar, int i6) {
        this.f20705e = i6;
        this.f20706h = vVar;
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.lang.Iterable, java.util.Set
    public final Iterator iterator() {
        int i6 = this.f20705e;
        v vVar = this.f20706h;
        switch (i6) {
            case 0:
                y0 y0Var = (y0) ((c) vVar);
                y0Var.getClass();
                return new t0(y0Var, 0);
            default:
                y0 y0Var2 = (y0) ((d) ((i) vVar)).f20710j;
                y0Var2.getClass();
                return new t0(y0Var2, 1);
        }
    }

    @Override // q7.y
    public final v s() {
        int i6 = this.f20705e;
        v vVar = this.f20706h;
        switch (i6) {
            case 0:
                return (c) vVar;
            default:
                return (i) vVar;
        }
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.Set
    public final int size() {
        int i6 = this.f20705e;
        v vVar = this.f20706h;
        switch (i6) {
            case 0:
                long jV = ((y0) ((c) vVar)).v(w0.f20780h);
                if (jV > 2147483647L) {
                    return Integer.MAX_VALUE;
                }
                if (jV < -2147483648L) {
                    return Integer.MIN_VALUE;
                }
                return (int) jV;
            default:
                return ((b) ((d) ((i) vVar)).f20710j.entrySet()).size();
        }
    }
}
