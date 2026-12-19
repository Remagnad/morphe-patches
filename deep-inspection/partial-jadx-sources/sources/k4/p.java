package k4;

import android.graphics.PointF;
import android.view.animation.Interpolator;
import android.view.animation.LinearInterpolator;
import com.honeyspace.common.constants.ParserConstants;
import java.lang.ref.WeakReference;

/* JADX INFO: loaded from: classes.dex */
public abstract class p {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static androidx.collection.l f16099b;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final LinearInterpolator f16098a = new LinearInterpolator();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final android.support.v4.media.n f16100c = android.support.v4.media.n.m("t", "s", "e", "o", "i", "h", "to", "ti");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final android.support.v4.media.n f16101d = android.support.v4.media.n.m("x", ParserConstants.ATTR_Y);

    public static Interpolator a(PointF pointF, PointF pointF2) {
        WeakReference weakReference;
        Interpolator interpolatorB;
        pointF.x = m4.e.b(pointF.x, -1.0f, 1.0f);
        pointF.y = m4.e.b(pointF.y, -100.0f, 100.0f);
        pointF2.x = m4.e.b(pointF2.x, -1.0f, 1.0f);
        float fB = m4.e.b(pointF2.y, -100.0f, 100.0f);
        pointF2.y = fB;
        float f10 = pointF.x;
        float f11 = pointF.y;
        float f12 = pointF2.x;
        m4.f fVar = m4.g.f17430a;
        int i6 = f10 != 0.0f ? (int) (527 * f10) : 17;
        if (f11 != 0.0f) {
            i6 = (int) (i6 * 31 * f11);
        }
        if (f12 != 0.0f) {
            i6 = (int) (i6 * 31 * f12);
        }
        if (fB != 0.0f) {
            i6 = (int) (i6 * 31 * fB);
        }
        synchronized (p.class) {
            if (f16099b == null) {
                f16099b = new androidx.collection.l();
            }
            weakReference = (WeakReference) f16099b.b(i6, null);
        }
        Interpolator interpolator = weakReference != null ? (Interpolator) weakReference.get() : null;
        if (weakReference == null || interpolator == null) {
            try {
                interpolatorB = a1.a.b(pointF.x, pointF.y, pointF2.x, pointF2.y);
            } catch (IllegalArgumentException e3) {
                interpolatorB = "The Path cannot loop back on itself.".equals(e3.getMessage()) ? a1.a.b(Math.min(pointF.x, 1.0f), pointF.y, Math.max(pointF2.x, 0.0f), pointF2.y) : new LinearInterpolator();
            }
            interpolator = interpolatorB;
            try {
                WeakReference weakReference2 = new WeakReference(interpolator);
                synchronized (p.class) {
                    f16099b.c(i6, weakReference2);
                }
            } catch (ArrayIndexOutOfBoundsException unused) {
            }
        }
        return interpolator;
    }

    /* JADX WARN: Code duplicated, block: B:98:0x0224  */
    /* JADX WARN: Failed to find 'out' block for switch in B:9:0x002b. Please report as an issue. */
    public static n4.a b(l4.b bVar, a4.j jVar, float f10, h0 h0Var, boolean z2, boolean z3) {
        Interpolator interpolatorA;
        Object obj;
        Interpolator interpolator;
        Interpolator interpolator2;
        Object obj2;
        Interpolator interpolatorA2;
        n4.a aVar;
        LinearInterpolator linearInterpolator;
        android.support.v4.media.n nVar;
        PointF pointF;
        PointF pointF2;
        PointF pointF3;
        LinearInterpolator linearInterpolator2;
        android.support.v4.media.n nVar2;
        PointF pointF4;
        PointF pointF5;
        PointF pointF6;
        LinearInterpolator linearInterpolator3 = f16098a;
        android.support.v4.media.n nVar3 = f16100c;
        if (!z2 || !z3) {
            android.support.v4.media.n nVar4 = nVar3;
            if (!z2) {
                return new n4.a(h0Var.c(bVar, f10));
            }
            bVar.U();
            PointF pointFB = null;
            PointF pointFB2 = null;
            PointF pointFB3 = null;
            PointF pointFB4 = null;
            Object objC = null;
            boolean z9 = false;
            float fC0 = 0.0f;
            Object objC2 = null;
            while (bVar.a0()) {
                android.support.v4.media.n nVar5 = nVar4;
                switch (bVar.h0(nVar5)) {
                    case 0:
                        fC0 = (float) bVar.c0();
                        nVar4 = nVar5;
                        break;
                    case 1:
                        objC = h0Var.c(bVar, f10);
                        nVar4 = nVar5;
                        break;
                    case 2:
                        objC2 = h0Var.c(bVar, f10);
                        nVar4 = nVar5;
                        break;
                    case 3:
                        pointFB4 = o.b(bVar, 1.0f);
                        nVar4 = nVar5;
                        break;
                    case 4:
                        pointFB = o.b(bVar, 1.0f);
                        nVar4 = nVar5;
                        break;
                    case 5:
                        nVar4 = nVar5;
                        z9 = bVar.d0() == 1;
                        break;
                    case 6:
                        pointFB2 = o.b(bVar, f10);
                        nVar4 = nVar5;
                        break;
                    case 7:
                        pointFB3 = o.b(bVar, f10);
                        nVar4 = nVar5;
                        break;
                    default:
                        bVar.j0();
                        nVar4 = nVar5;
                        break;
                }
            }
            bVar.Z();
            if (z9) {
                obj = objC;
                interpolatorA = linearInterpolator3;
            } else {
                interpolatorA = (pointFB4 == null || pointFB == null) ? linearInterpolator3 : a(pointFB4, pointFB);
                obj = objC2;
            }
            n4.a aVar2 = new n4.a(jVar, objC, obj, interpolatorA, fC0, (Float) null);
            aVar2.f18045o = pointFB2;
            aVar2.f18046p = pointFB3;
            return aVar2;
        }
        bVar.U();
        PointF pointF7 = null;
        PointF pointF8 = null;
        PointF pointF9 = null;
        PointF pointFB5 = null;
        PointF pointFB6 = null;
        boolean z10 = false;
        Object objC3 = null;
        PointF pointFB7 = null;
        PointF pointF10 = null;
        PointF pointFB8 = null;
        float fC1 = 0.0f;
        Object objC4 = null;
        while (bVar.a0()) {
            int iH0 = bVar.h0(nVar3);
            android.support.v4.media.n nVar6 = f16101d;
            switch (iH0) {
                case 0:
                    linearInterpolator2 = linearInterpolator3;
                    nVar2 = nVar3;
                    pointF4 = pointFB5;
                    pointF5 = pointFB6;
                    pointF6 = pointFB8;
                    fC1 = (float) bVar.c0();
                    pointFB6 = pointF5;
                    linearInterpolator3 = linearInterpolator2;
                    pointFB8 = pointF6;
                    nVar3 = nVar2;
                    pointFB5 = pointF4;
                    break;
                case 1:
                    linearInterpolator = linearInterpolator3;
                    nVar = nVar3;
                    pointF = pointFB5;
                    pointF2 = pointFB8;
                    objC3 = h0Var.c(bVar, f10);
                    pointFB8 = pointF2;
                    pointFB5 = pointF;
                    linearInterpolator3 = linearInterpolator;
                    nVar3 = nVar;
                    break;
                case 2:
                    linearInterpolator = linearInterpolator3;
                    nVar = nVar3;
                    pointF = pointFB5;
                    pointF2 = pointFB8;
                    objC4 = h0Var.c(bVar, f10);
                    pointFB8 = pointF2;
                    pointFB5 = pointF;
                    linearInterpolator3 = linearInterpolator;
                    nVar3 = nVar;
                    break;
                case 3:
                    linearInterpolator2 = linearInterpolator3;
                    nVar2 = nVar3;
                    pointF4 = pointFB5;
                    pointF5 = pointFB6;
                    pointF6 = pointFB8;
                    if (bVar.f0() == 3) {
                        bVar.U();
                        float fC2 = 0.0f;
                        float fC3 = 0.0f;
                        float fC4 = 0.0f;
                        float fC5 = 0.0f;
                        while (bVar.a0()) {
                            int iH1 = bVar.h0(nVar6);
                            if (iH1 != 0) {
                                if (iH1 != 1) {
                                    bVar.j0();
                                } else if (bVar.f0() == 7) {
                                    fC5 = (float) bVar.c0();
                                    fC3 = fC5;
                                } else {
                                    bVar.N();
                                    fC3 = (float) bVar.c0();
                                    fC5 = bVar.f0() == 7 ? (float) bVar.c0() : fC3;
                                    bVar.Y();
                                }
                            } else if (bVar.f0() == 7) {
                                fC4 = (float) bVar.c0();
                                fC2 = fC4;
                            } else {
                                bVar.N();
                                fC2 = (float) bVar.c0();
                                fC4 = bVar.f0() == 7 ? (float) bVar.c0() : fC2;
                                bVar.Y();
                            }
                        }
                        PointF pointF11 = new PointF(fC2, fC3);
                        PointF pointF12 = new PointF(fC4, fC5);
                        bVar.Z();
                        pointF10 = pointF12;
                        pointF7 = pointF11;
                    } else {
                        pointFB7 = o.b(bVar, f10);
                    }
                    pointFB6 = pointF5;
                    linearInterpolator3 = linearInterpolator2;
                    pointFB8 = pointF6;
                    nVar3 = nVar2;
                    pointFB5 = pointF4;
                    break;
                case 4:
                    linearInterpolator = linearInterpolator3;
                    pointF2 = pointFB8;
                    if (bVar.f0() == 3) {
                        bVar.U();
                        float fC6 = 0.0f;
                        float fC7 = 0.0f;
                        float fC8 = 0.0f;
                        float f11 = 0.0f;
                        while (bVar.a0()) {
                            android.support.v4.media.n nVar7 = nVar3;
                            int iH2 = bVar.h0(nVar6);
                            if (iH2 != 0) {
                                pointF3 = pointFB5;
                                if (iH2 != 1) {
                                    bVar.j0();
                                } else if (bVar.f0() == 7) {
                                    fC7 = (float) bVar.c0();
                                    f11 = fC7;
                                } else {
                                    bVar.N();
                                    fC7 = (float) bVar.c0();
                                    float fC9 = bVar.f0() == 7 ? (float) bVar.c0() : fC7;
                                    bVar.Y();
                                    f11 = fC9;
                                }
                                pointFB6 = pointFB6;
                            } else {
                                pointF3 = pointFB5;
                                pointFB6 = pointFB6;
                                if (bVar.f0() == 7) {
                                    fC6 = (float) bVar.c0();
                                    fC8 = fC6;
                                } else {
                                    bVar.N();
                                    fC6 = (float) bVar.c0();
                                    fC8 = bVar.f0() == 7 ? (float) bVar.c0() : fC6;
                                    bVar.Y();
                                }
                            }
                            pointFB6 = pointFB6;
                            nVar3 = nVar7;
                            pointFB5 = pointF3;
                        }
                        nVar = nVar3;
                        pointF = pointFB5;
                        PointF pointF13 = new PointF(fC6, fC7);
                        PointF pointF14 = new PointF(fC8, f11);
                        bVar.Z();
                        pointF9 = pointF14;
                        pointF8 = pointF13;
                    } else {
                        nVar = nVar3;
                        pointF = pointFB5;
                        pointFB6 = o.b(bVar, f10);
                    }
                    pointFB8 = pointF2;
                    pointFB5 = pointF;
                    linearInterpolator3 = linearInterpolator;
                    nVar3 = nVar;
                    break;
                case 5:
                    z10 = true;
                    linearInterpolator = linearInterpolator3;
                    nVar = nVar3;
                    pointF = pointFB5;
                    pointF2 = pointFB8;
                    if (bVar.d0() != 1) {
                        z10 = false;
                    }
                    pointFB8 = pointF2;
                    pointFB5 = pointF;
                    linearInterpolator3 = linearInterpolator;
                    nVar3 = nVar;
                    break;
                case 6:
                    linearInterpolator = linearInterpolator3;
                    pointFB8 = o.b(bVar, f10);
                    nVar = nVar3;
                    pointF = pointFB5;
                    pointFB5 = pointF;
                    linearInterpolator3 = linearInterpolator;
                    nVar3 = nVar;
                    break;
                case 7:
                    linearInterpolator = linearInterpolator3;
                    pointFB5 = o.b(bVar, f10);
                    nVar = nVar3;
                    linearInterpolator3 = linearInterpolator;
                    nVar3 = nVar;
                    break;
                default:
                    linearInterpolator = linearInterpolator3;
                    nVar = nVar3;
                    pointF = pointFB5;
                    pointF2 = pointFB8;
                    bVar.j0();
                    pointFB8 = pointF2;
                    pointFB5 = pointF;
                    linearInterpolator3 = linearInterpolator;
                    nVar3 = nVar;
                    break;
            }
        }
        LinearInterpolator linearInterpolator4 = linearInterpolator3;
        PointF pointF15 = pointFB5;
        PointF pointF16 = pointFB6;
        PointF pointF17 = pointFB8;
        bVar.Z();
        if (!z10) {
            if (pointFB7 != null && pointF16 != null) {
                interpolatorA2 = a(pointFB7, pointF16);
                obj2 = objC4;
                interpolator = null;
                interpolator2 = null;
            } else if (pointF7 != null && pointF10 != null && pointF8 != null && pointF9 != null) {
                Interpolator interpolatorA3 = a(pointF7, pointF8);
                Interpolator interpolatorA4 = a(pointF10, pointF9);
                interpolator = interpolatorA3;
                interpolator2 = interpolatorA4;
                obj2 = objC4;
                interpolatorA2 = null;
            }
            if (interpolator != null || interpolator2 == null) {
                aVar = new n4.a(jVar, objC3, obj2, interpolatorA2, fC1, (Float) null);
            } else {
                aVar = new n4.a(jVar, objC3, obj2, interpolator, interpolator2, fC1);
            }
            aVar.f18045o = pointF17;
            aVar.f18046p = pointF15;
            return aVar;
        }
        objC4 = objC3;
        interpolatorA2 = linearInterpolator4;
        obj2 = objC4;
        interpolator = null;
        interpolator2 = null;
        if (interpolator != null) {
            aVar = new n4.a(jVar, objC3, obj2, interpolatorA2, fC1, (Float) null);
        } else {
            aVar = new n4.a(jVar, objC3, obj2, interpolatorA2, fC1, (Float) null);
        }
        aVar.f18045o = pointF17;
        aVar.f18046p = pointF15;
        return aVar;
    }
}
