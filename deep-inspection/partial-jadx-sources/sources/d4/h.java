package d4;

import android.graphics.Color;

/* JADX INFO: loaded from: classes.dex */
public final class h implements a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a f8293a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final e f8294b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final i f8295c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final i f8296d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final i f8297e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final i f8298f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f8299g = true;

    public h(a aVar, i4.b bVar, w8.h hVar) {
        this.f8293a = aVar;
        e eVarO = ((g4.a) hVar.f24854h).o();
        this.f8294b = eVarO;
        eVarO.a(this);
        bVar.g(eVarO);
        e eVarO2 = ((g4.b) hVar.f24855i).o();
        this.f8295c = (i) eVarO2;
        eVarO2.a(this);
        bVar.g(eVarO2);
        e eVarO3 = ((g4.b) hVar.f24856j).o();
        this.f8296d = (i) eVarO3;
        eVarO3.a(this);
        bVar.g(eVarO3);
        e eVarO4 = ((g4.b) hVar.f24857k).o();
        this.f8297e = (i) eVarO4;
        eVarO4.a(this);
        bVar.g(eVarO4);
        e eVarO5 = ((g4.b) hVar.f24858l).o();
        this.f8298f = (i) eVarO5;
        eVarO5.a(this);
        bVar.g(eVarO5);
    }

    @Override // d4.a
    public final void a() {
        this.f8299g = true;
        this.f8293a.a();
    }

    public final void b(b4.a aVar) {
        if (this.f8299g) {
            this.f8299g = false;
            double dFloatValue = ((double) ((Float) this.f8296d.f()).floatValue()) * 0.017453292519943295d;
            float fFloatValue = ((Float) this.f8297e.f()).floatValue();
            float fSin = ((float) Math.sin(dFloatValue)) * fFloatValue;
            float fCos = ((float) Math.cos(dFloatValue + 3.141592653589793d)) * fFloatValue;
            int iIntValue = ((Integer) this.f8294b.f()).intValue();
            aVar.setShadowLayer(((Float) this.f8298f.f()).floatValue(), fSin, fCos, Color.argb(Math.round(((Float) this.f8295c.f()).floatValue()), Color.red(iIntValue), Color.green(iIntValue), Color.blue(iIntValue)));
        }
    }

    public final void c(fe.g gVar) {
        i iVar = this.f8295c;
        if (gVar == null) {
            iVar.k(null);
        } else {
            iVar.k(new g(gVar));
        }
    }
}
