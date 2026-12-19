package c4;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class u implements d, d4.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f4099a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList f4100b = new ArrayList();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f4101c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final d4.i f4102d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final d4.i f4103e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final d4.i f4104f;

    public u(i4.b bVar, h4.p pVar) {
        pVar.getClass();
        this.f4099a = pVar.f12733e;
        this.f4101c = pVar.f12729a;
        d4.e eVarO = pVar.f12730b.o();
        this.f4102d = (d4.i) eVarO;
        d4.e eVarO2 = pVar.f12731c.o();
        this.f4103e = (d4.i) eVarO2;
        d4.e eVarO3 = pVar.f12732d.o();
        this.f4104f = (d4.i) eVarO3;
        bVar.g(eVarO);
        bVar.g(eVarO2);
        bVar.g(eVarO3);
        eVarO.a(this);
        eVarO2.a(this);
        eVarO3.a(this);
    }

    @Override // d4.a
    public final void a() {
        int i6 = 0;
        while (true) {
            ArrayList arrayList = this.f4100b;
            if (i6 >= arrayList.size()) {
                return;
            }
            ((d4.a) arrayList.get(i6)).a();
            i6++;
        }
    }

    @Override // c4.d
    public final void c(List list, List list2) {
    }

    public final void d(d4.a aVar) {
        this.f4100b.add(aVar);
    }
}
