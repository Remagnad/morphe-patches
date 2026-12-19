package c4;

import a4.x;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class r implements d4.a, d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final x f4085a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d4.e f4086b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public h4.k f4087c;

    public r(x xVar, i4.b bVar, h4.j jVar) {
        this.f4085a = xVar;
        jVar.getClass();
        d4.e eVarO = jVar.f12702a.o();
        this.f4086b = eVarO;
        bVar.g(eVarO);
        eVarO.a(this);
    }

    public static int d(int i6, int i10) {
        int i11 = i6 / i10;
        if ((i6 ^ i10) < 0 && i10 * i11 != i6) {
            i11--;
        }
        return i6 - (i11 * i10);
    }

    @Override // d4.a
    public final void a() {
        this.f4085a.invalidateSelf();
    }

    @Override // c4.d
    public final void c(List list, List list2) {
    }
}
