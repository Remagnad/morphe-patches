package c4;

import a4.a0;
import a4.x;
import android.graphics.Path;
import android.graphics.PointF;
import androidx.appcompat.widget.b3;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class o implements n, d4.a, l {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f4050b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final x f4051c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f4052d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f4053e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean f4054f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final d4.i f4055g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final d4.e f4056h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final d4.i f4057i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final d4.i f4058j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final d4.i f4059k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final d4.i f4060l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final d4.i f4061m;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f4063o;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Path f4049a = new Path();

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final c f4062n = new c(0);

    public o(x xVar, i4.b bVar, h4.h hVar) {
        this.f4051c = xVar;
        this.f4050b = hVar.f12685a;
        int i6 = hVar.f12686b;
        this.f4052d = i6;
        this.f4053e = hVar.f12694j;
        this.f4054f = hVar.f12695k;
        d4.e eVarO = hVar.f12687c.o();
        this.f4055g = (d4.i) eVarO;
        d4.e eVarO2 = hVar.f12688d.o();
        this.f4056h = eVarO2;
        d4.e eVarO3 = hVar.f12689e.o();
        this.f4057i = (d4.i) eVarO3;
        d4.e eVarO4 = hVar.f12691g.o();
        this.f4059k = (d4.i) eVarO4;
        d4.e eVarO5 = hVar.f12693i.o();
        this.f4061m = (d4.i) eVarO5;
        if (i6 == 1) {
            this.f4058j = (d4.i) hVar.f12690f.o();
            this.f4060l = (d4.i) hVar.f12692h.o();
        } else {
            this.f4058j = null;
            this.f4060l = null;
        }
        bVar.g(eVarO);
        bVar.g(eVarO2);
        bVar.g(eVarO3);
        bVar.g(eVarO4);
        bVar.g(eVarO5);
        if (i6 == 1) {
            bVar.g(this.f4058j);
            bVar.g(this.f4060l);
        }
        eVarO.a(this);
        eVarO2.a(this);
        eVarO3.a(this);
        eVarO4.a(this);
        eVarO5.a(this);
        if (i6 == 1) {
            this.f4058j.a(this);
            this.f4060l.a(this);
        }
    }

    @Override // d4.a
    public final void a() {
        this.f4063o = false;
        this.f4051c.invalidateSelf();
    }

    @Override // c4.n
    public final Path b() {
        double d3;
        float fCos;
        float fSin;
        float f10;
        Path path;
        Path path2;
        float f11;
        float f12;
        float f13;
        double d5;
        boolean z2 = this.f4063o;
        Path path3 = this.f4049a;
        if (z2) {
            return path3;
        }
        path3.reset();
        if (this.f4053e) {
            this.f4063o = true;
            return path3;
        }
        int iG = b3.g(this.f4052d);
        d4.e eVar = this.f4056h;
        d4.i iVar = this.f4061m;
        d4.i iVar2 = this.f4059k;
        d4.i iVar3 = this.f4057i;
        d4.i iVar4 = this.f4055g;
        if (iG != 0) {
            if (iG == 1) {
                int iFloor = (int) Math.floor(((Float) iVar4.f()).floatValue());
                double radians = Math.toRadians((iVar3 != null ? ((Float) iVar3.f()).floatValue() : 0.0d) - 90.0d);
                double d10 = iFloor;
                float fFloatValue = ((Float) iVar.f()).floatValue() / 100.0f;
                float fFloatValue2 = ((Float) iVar2.f()).floatValue();
                double d11 = fFloatValue2;
                float fCos2 = (float) (Math.cos(radians) * d11);
                float fSin2 = (float) (Math.sin(radians) * d11);
                path3.moveTo(fCos2, fSin2);
                double d12 = (float) (6.283185307179586d / d10);
                double d13 = radians + d12;
                double dCeil = Math.ceil(d10);
                double d14 = d12;
                for (int i6 = 0; i6 < dCeil; i6++) {
                    float fCos3 = (float) (Math.cos(d13) * d11);
                    float fSin3 = (float) (Math.sin(d13) * d11);
                    if (fFloatValue != 0.0f) {
                        double d15 = d11;
                        double dAtan2 = (float) (Math.atan2(fSin2, fCos2) - 1.5707963267948966d);
                        float fCos4 = (float) Math.cos(dAtan2);
                        float fSin4 = (float) Math.sin(dAtan2);
                        double dAtan3 = (float) (Math.atan2(fSin3, fCos3) - 1.5707963267948966d);
                        float f14 = fFloatValue2 * fFloatValue * 0.25f;
                        f13 = fSin3;
                        d5 = d15;
                        path3.cubicTo(fCos2 - (fCos4 * f14), fSin2 - (fSin4 * f14), (((float) Math.cos(dAtan3)) * f14) + fCos3, (f14 * ((float) Math.sin(dAtan3))) + fSin3, fCos3, f13);
                    } else {
                        f13 = fSin3;
                        d5 = d11;
                        path3.lineTo(fCos3, f13);
                    }
                    double d16 = d13 + d14;
                    fSin2 = f13;
                    d11 = d5;
                    d14 = d14;
                    eVar = eVar;
                    d13 = d16;
                    fCos2 = fCos3;
                }
                PointF pointF = (PointF) eVar.f();
                path3.offset(pointF.x, pointF.y);
                path3.close();
            }
            path = path3;
        } else {
            d4.e eVar2 = eVar;
            float fFloatValue3 = ((Float) iVar4.f()).floatValue();
            double radians2 = Math.toRadians((iVar3 != null ? ((Float) iVar3.f()).floatValue() : 0.0d) - 90.0d);
            double d17 = fFloatValue3;
            float f15 = (float) (6.283185307179586d / d17);
            if (this.f4054f) {
                f15 *= -1.0f;
            }
            float f16 = f15;
            float f17 = f16 / 2.0f;
            float f18 = fFloatValue3 - ((int) fFloatValue3);
            if (f18 != 0.0f) {
                radians2 += (double) ((1.0f - f18) * f17);
            }
            float fFloatValue4 = ((Float) iVar2.f()).floatValue();
            float fFloatValue5 = ((Float) this.f4058j.f()).floatValue();
            d4.i iVar5 = this.f4060l;
            float fFloatValue6 = iVar5 != null ? ((Float) iVar5.f()).floatValue() / 100.0f : 0.0f;
            float fFloatValue7 = iVar != null ? ((Float) iVar.f()).floatValue() / 100.0f : 0.0f;
            if (f18 != 0.0f) {
                float fC = com.honeyspace.ui.common.parser.a.c(fFloatValue4, fFloatValue5, f18, fFloatValue5);
                double d18 = fC;
                f10 = fC;
                fCos = (float) (Math.cos(radians2) * d18);
                fSin = (float) (Math.sin(radians2) * d18);
                path3.moveTo(fCos, fSin);
                d3 = radians2 + ((double) ((f16 * f18) / 2.0f));
            } else {
                double d19 = fFloatValue4;
                float fCos5 = (float) (Math.cos(radians2) * d19);
                float fSin5 = (float) (d19 * Math.sin(radians2));
                path3.moveTo(fCos5, fSin5);
                d3 = radians2 + ((double) f17);
                fCos = fCos5;
                fSin = fSin5;
                f10 = 0.0f;
            }
            double dCeil2 = Math.ceil(d17);
            double d20 = 2.0d;
            double d21 = dCeil2 * 2.0d;
            double d22 = d3;
            int i10 = 0;
            boolean z3 = false;
            while (true) {
                double d23 = i10;
                if (d23 >= d21) {
                    break;
                }
                float f19 = z3 ? fFloatValue4 : fFloatValue5;
                float f20 = (f10 == 0.0f || d23 != d21 - d20) ? f17 : (f16 * f18) / 2.0f;
                double d24 = (f10 == 0.0f || d23 != d21 - 1.0d) ? f19 : f10;
                float fCos6 = (float) (Math.cos(d22) * d24);
                float fSin6 = (float) (d24 * Math.sin(d22));
                if (fFloatValue6 == 0.0f && fFloatValue7 == 0.0f) {
                    path3.lineTo(fCos6, fSin6);
                    path2 = path3;
                    f11 = fSin6;
                    f12 = f17;
                } else {
                    float f21 = f17;
                    path2 = path3;
                    double dAtan4 = (float) (Math.atan2(fSin, fCos) - 1.5707963267948966d);
                    float fCos7 = (float) Math.cos(dAtan4);
                    float fSin7 = (float) Math.sin(dAtan4);
                    float f22 = fCos;
                    f11 = fSin6;
                    double dAtan5 = (float) (Math.atan2(fSin6, fCos6) - 1.5707963267948966d);
                    float fCos8 = (float) Math.cos(dAtan5);
                    float fSin8 = (float) Math.sin(dAtan5);
                    float f23 = z3 ? fFloatValue6 : fFloatValue7;
                    float f24 = z3 ? fFloatValue7 : fFloatValue6;
                    float f25 = (z3 ? fFloatValue5 : fFloatValue4) * f23 * 0.47829f;
                    float f26 = fCos7 * f25;
                    float f27 = f25 * fSin7;
                    float f28 = (z3 ? fFloatValue4 : fFloatValue5) * f24 * 0.47829f;
                    float f29 = fCos8 * f28;
                    float f30 = f28 * fSin8;
                    if (f18 != 0.0f) {
                        if (i10 == 0) {
                            f26 *= f18;
                            f27 *= f18;
                        } else if (d23 == d21 - 1.0d) {
                            f29 *= f18;
                            f30 *= f18;
                        }
                    }
                    f12 = f21;
                    path2.cubicTo(f22 - f26, fSin - f27, fCos6 + f29, f11 + f30, fCos6, f11);
                }
                d22 += (double) f20;
                z3 = !z3;
                i10++;
                fFloatValue5 = fFloatValue5;
                eVar2 = eVar2;
                fCos = fCos6;
                fFloatValue4 = fFloatValue4;
                f17 = f12;
                path3 = path2;
                f16 = f16;
                fSin = f11;
                d20 = 2.0d;
            }
            PointF pointF2 = (PointF) eVar2.f();
            path = path3;
            path.offset(pointF2.x, pointF2.y);
            path.close();
        }
        path.close();
        this.f4062n.b(path);
        this.f4063o = true;
        return path;
    }

    @Override // c4.d
    public final void c(List list, List list2) {
        int i6 = 0;
        while (true) {
            ArrayList arrayList = (ArrayList) list;
            if (i6 >= arrayList.size()) {
                return;
            }
            d dVar = (d) arrayList.get(i6);
            if (dVar instanceof u) {
                u uVar = (u) dVar;
                if (uVar.f4101c == 1) {
                    this.f4062n.f3982a.add(uVar);
                    uVar.d(this);
                }
            }
            i6++;
        }
    }

    @Override // f4.f
    public final void d(f4.e eVar, int i6, ArrayList arrayList, f4.e eVar2) {
        m4.e.d(eVar, i6, arrayList, eVar2, this);
    }

    @Override // f4.f
    public final void e(fe.g gVar, Object obj) {
        d4.i iVar;
        d4.i iVar2;
        if (obj == a0.w) {
            this.f4055g.k(gVar);
            return;
        }
        if (obj == a0.f44x) {
            this.f4057i.k(gVar);
            return;
        }
        if (obj == a0.f35n) {
            this.f4056h.k(gVar);
            return;
        }
        if (obj == a0.f45y && (iVar2 = this.f4058j) != null) {
            iVar2.k(gVar);
            return;
        }
        if (obj == a0.f46z) {
            this.f4059k.k(gVar);
            return;
        }
        if (obj == a0.A && (iVar = this.f4060l) != null) {
            iVar.k(gVar);
        } else if (obj == a0.B) {
            this.f4061m.k(gVar);
        }
    }

    @Override // c4.d
    public final String getName() {
        return this.f4050b;
    }
}
