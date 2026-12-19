package d4;

import android.graphics.Path;
import android.graphics.PointF;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class o extends e {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final h4.k f8308i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Path f8309j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public List f8310k;

    public o(List list) {
        super(list);
        this.f8308i = new h4.k();
        this.f8309j = new Path();
    }

    /* JADX WARN: Code duplicated, block: B:37:0x0154  */
    @Override // d4.e
    public final Object g(n4.a aVar, float f10) {
        int i6;
        int i10;
        int i11;
        h4.k kVar;
        o oVar = this;
        h4.k kVar2 = (h4.k) aVar.f18032b;
        h4.k kVar3 = (h4.k) aVar.f18033c;
        h4.k kVar4 = oVar.f8308i;
        if (kVar4.f12704b == null) {
            kVar4.f12704b = new PointF();
        }
        int i12 = 1;
        kVar4.f12705c = kVar2.f12705c || kVar3.f12705c;
        ArrayList arrayList = kVar2.f12703a;
        int size = arrayList.size();
        int size2 = kVar3.f12703a.size();
        ArrayList arrayList2 = kVar3.f12703a;
        if (size != size2) {
            m4.b.b("Curves must have the same number of control points. Shape 1: " + arrayList.size() + "\tShape 2: " + arrayList2.size());
        }
        int iMin = Math.min(arrayList.size(), arrayList2.size());
        ArrayList arrayList3 = kVar4.f12703a;
        if (arrayList3.size() < iMin) {
            for (int size3 = arrayList3.size(); size3 < iMin; size3++) {
                arrayList3.add(new f4.a());
            }
        } else if (arrayList3.size() > iMin) {
            for (int size4 = arrayList3.size() - 1; size4 >= iMin; size4--) {
                arrayList3.remove(arrayList3.size() - 1);
            }
        }
        PointF pointF = kVar2.f12704b;
        PointF pointF2 = kVar3.f12704b;
        float f11 = pointF.x;
        float f12 = pointF2.x;
        PointF pointF3 = m4.e.f17428a;
        float fC = com.honeyspace.ui.common.parser.a.c(f12, f11, f10, f11);
        float f13 = pointF.y;
        kVar4.a(fC, ((pointF2.y - f13) * f10) + f13);
        for (int size5 = arrayList3.size() - 1; size5 >= 0; size5--) {
            f4.a aVar2 = (f4.a) arrayList.get(size5);
            f4.a aVar3 = (f4.a) arrayList2.get(size5);
            PointF pointF4 = aVar2.f10305a;
            PointF pointF5 = aVar3.f10305a;
            f4.a aVar4 = (f4.a) arrayList3.get(size5);
            float f14 = pointF4.x;
            float fC2 = com.honeyspace.ui.common.parser.a.c(pointF5.x, f14, f10, f14);
            float f15 = pointF4.y;
            aVar4.f10305a.set(fC2, com.honeyspace.ui.common.parser.a.c(pointF5.y, f15, f10, f15));
            f4.a aVar5 = (f4.a) arrayList3.get(size5);
            PointF pointF6 = aVar2.f10306b;
            float f16 = pointF6.x;
            PointF pointF7 = aVar3.f10306b;
            float fC3 = com.honeyspace.ui.common.parser.a.c(pointF7.x, f16, f10, f16);
            float f17 = pointF6.y;
            aVar5.f10306b.set(fC3, com.honeyspace.ui.common.parser.a.c(pointF7.y, f17, f10, f17));
            f4.a aVar6 = (f4.a) arrayList3.get(size5);
            PointF pointF8 = aVar2.f10307c;
            float f18 = pointF8.x;
            PointF pointF9 = aVar3.f10307c;
            float fC4 = com.honeyspace.ui.common.parser.a.c(pointF9.x, f18, f10, f18);
            float f19 = pointF8.y;
            aVar6.f10307c.set(fC4, com.honeyspace.ui.common.parser.a.c(pointF9.y, f19, f10, f19));
        }
        List list = oVar.f8310k;
        if (list != null) {
            int size6 = list.size() - 1;
            while (size6 >= 0) {
                c4.r rVar = (c4.r) oVar.f8310k.get(size6);
                rVar.getClass();
                ArrayList arrayList4 = kVar4.f12703a;
                if (arrayList4.size() <= 2) {
                    i6 = size6;
                } else {
                    float fFloatValue = ((Float) rVar.f4086b.f()).floatValue();
                    if (fFloatValue == 0.0f) {
                        i6 = size6;
                    } else {
                        ArrayList arrayList5 = kVar4.f12703a;
                        boolean z2 = kVar4.f12705c;
                        int size7 = arrayList5.size() - i12;
                        int i13 = 0;
                        while (size7 >= 0) {
                            f4.a aVar7 = (f4.a) arrayList5.get(size7);
                            int i14 = size7 - 1;
                            f4.a aVar8 = (f4.a) arrayList5.get(c4.r.d(i14, arrayList5.size()));
                            PointF pointF10 = (size7 != 0 || z2) ? aVar8.f10307c : kVar4.f12704b;
                            i13 = (((size7 != 0 || z2) ? aVar8.f10306b : pointF10).equals(pointF10) && aVar7.f10305a.equals(pointF10) && ((kVar4.f12705c || size7 != 0 || size7 != arrayList5.size() - i12) ? 0 : i12) == 0) ? i13 + 2 : i13 + 1;
                            size7 = i14;
                        }
                        h4.k kVar5 = rVar.f4087c;
                        if (kVar5 == null || kVar5.f12703a.size() != i13) {
                            ArrayList arrayList6 = new ArrayList(i13);
                            for (int i15 = 0; i15 < i13; i15++) {
                                arrayList6.add(new f4.a());
                            }
                            rVar.f4087c = new h4.k(new PointF(0.0f, 0.0f), false, arrayList6);
                            i10 = 0;
                        } else {
                            i10 = 0;
                        }
                        h4.k kVar6 = rVar.f4087c;
                        kVar6.f12705c = z2;
                        PointF pointF11 = kVar4.f12704b;
                        kVar6.a(pointF11.x, pointF11.y);
                        ArrayList arrayList7 = kVar6.f12703a;
                        boolean z3 = kVar4.f12705c;
                        int i16 = i10;
                        while (i10 < arrayList4.size()) {
                            f4.a aVar9 = (f4.a) arrayList4.get(i10);
                            f4.a aVar10 = (f4.a) arrayList4.get(c4.r.d(i10 - 1, arrayList4.size()));
                            f4.a aVar11 = (f4.a) arrayList4.get(c4.r.d(i10 - 2, arrayList4.size()));
                            PointF pointF12 = (i10 != 0 || z3) ? aVar10.f10307c : kVar4.f12704b;
                            PointF pointF13 = (i10 != 0 || z3) ? aVar10.f10306b : pointF12;
                            PointF pointF14 = aVar9.f10305a;
                            PointF pointF15 = aVar11.f10307c;
                            boolean z9 = z3;
                            boolean z10 = !kVar4.f12705c && i10 == 0 && i10 == arrayList4.size() + (-1);
                            boolean zEquals = pointF13.equals(pointF12);
                            PointF pointF16 = aVar9.f10307c;
                            if (zEquals && pointF14.equals(pointF12) && !z10) {
                                float f20 = pointF12.x;
                                float f21 = f20 - pointF15.x;
                                float f22 = pointF12.y;
                                float f23 = f22 - pointF15.y;
                                float f24 = pointF16.x - f20;
                                float f25 = pointF16.y - f22;
                                i11 = size6;
                                float fHypot = (float) Math.hypot(f21, f23);
                                h4.k kVar7 = kVar4;
                                float fHypot2 = (float) Math.hypot(f24, f25);
                                float fMin = Math.min(fFloatValue / fHypot, 0.5f);
                                float fMin2 = Math.min(fFloatValue / fHypot2, 0.5f);
                                float f26 = pointF12.x;
                                float fC5 = com.honeyspace.ui.common.parser.a.c(pointF15.x, f26, fMin, f26);
                                float f27 = pointF12.y;
                                float fC6 = com.honeyspace.ui.common.parser.a.c(pointF15.y, f27, fMin, f27);
                                float fC7 = com.honeyspace.ui.common.parser.a.c(pointF16.x, f26, fMin2, f26);
                                float fC8 = com.honeyspace.ui.common.parser.a.c(pointF16.y, f27, fMin2, f27);
                                float f28 = fC5 - ((fC5 - f26) * 0.5519f);
                                float f29 = fC6 - ((fC6 - f27) * 0.5519f);
                                float f30 = fC7 - ((fC7 - f26) * 0.5519f);
                                float f31 = fC8 - ((fC8 - f27) * 0.5519f);
                                f4.a aVar12 = (f4.a) arrayList7.get(c4.r.d(i16 - 1, arrayList7.size()));
                                f4.a aVar13 = (f4.a) arrayList7.get(i16);
                                kVar = kVar7;
                                aVar12.f10306b.set(fC5, fC6);
                                aVar12.f10307c.set(fC5, fC6);
                                if (i10 == 0) {
                                    kVar6.a(fC5, fC6);
                                }
                                aVar13.f10305a.set(f28, f29);
                                i16++;
                                f4.a aVar14 = (f4.a) arrayList7.get(i16);
                                aVar13.f10306b.set(f30, f31);
                                aVar13.f10307c.set(fC7, fC8);
                                aVar14.f10305a.set(fC7, fC8);
                            } else {
                                i11 = size6;
                                kVar = kVar4;
                                f4.a aVar15 = (f4.a) arrayList7.get(c4.r.d(i16 - 1, arrayList7.size()));
                                f4.a aVar16 = (f4.a) arrayList7.get(i16);
                                PointF pointF17 = aVar10.f10307c;
                                aVar15.f10306b.set(pointF17.x, pointF17.y);
                                PointF pointF18 = aVar10.f10307c;
                                aVar15.f10307c.set(pointF18.x, pointF18.y);
                                aVar16.f10305a.set(pointF16.x, pointF16.y);
                            }
                            i16++;
                            i10++;
                            z3 = z9;
                            arrayList4 = arrayList4;
                            size6 = i11;
                            kVar4 = kVar;
                        }
                        i6 = size6;
                        kVar4 = kVar6;
                    }
                }
                size6 = i6 - 1;
                i12 = 1;
                oVar = this;
            }
        }
        Path path = this.f8309j;
        path.reset();
        PointF pointF19 = kVar4.f12704b;
        path.moveTo(pointF19.x, pointF19.y);
        PointF pointF20 = m4.e.f17428a;
        pointF20.set(pointF19.x, pointF19.y);
        int i17 = 0;
        while (true) {
            ArrayList arrayList8 = kVar4.f12703a;
            if (i17 >= arrayList8.size()) {
                break;
            }
            f4.a aVar17 = (f4.a) arrayList8.get(i17);
            PointF pointF21 = aVar17.f10305a;
            boolean zEquals2 = pointF21.equals(pointF20);
            PointF pointF22 = aVar17.f10306b;
            PointF pointF23 = aVar17.f10307c;
            if (zEquals2 && pointF22.equals(pointF23)) {
                path.lineTo(pointF23.x, pointF23.y);
            } else {
                path.cubicTo(pointF21.x, pointF21.y, pointF22.x, pointF22.y, pointF23.x, pointF23.y);
            }
            pointF20.set(pointF23.x, pointF23.y);
            i17++;
        }
        if (kVar4.f12705c) {
            path.close();
        }
        return path;
    }
}
