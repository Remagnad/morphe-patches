package d4;

import android.graphics.PointF;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class j extends l {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final /* synthetic */ int f8300i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final Object f8301j;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public j(List list, int i6) {
        super(list);
        this.f8300i = i6;
        if (i6 == 1) {
            super(list);
            this.f8301j = new PointF();
        } else if (i6 == 2) {
            super(list);
            this.f8301j = new n4.c();
        } else {
            h4.c cVar = (h4.c) ((n4.a) list.get(0)).f18032b;
            int length = cVar != null ? cVar.f12657b.length : 0;
            this.f8301j = new h4.c(new float[length], new int[length]);
        }
    }

    @Override // d4.e
    public final Object g(n4.a aVar, float f10) {
        Object obj;
        n4.c cVar;
        Object obj2 = aVar.f18032b;
        int i6 = this.f8300i;
        Object obj3 = this.f8301j;
        switch (i6) {
            case 0:
                h4.c cVar2 = (h4.c) obj3;
                h4.c cVar3 = (h4.c) obj2;
                h4.c cVar4 = (h4.c) aVar.f18033c;
                cVar2.getClass();
                int[] iArr = cVar3.f12657b;
                int length = iArr.length;
                int[] iArr2 = cVar4.f12657b;
                if (length != iArr2.length) {
                    StringBuilder sb2 = new StringBuilder("Cannot interpolate between gradients. Lengths vary (");
                    sb2.append(iArr.length);
                    sb2.append(" vs ");
                    throw new IllegalArgumentException(com.honeyspace.ui.common.parser.a.l(sb2, iArr2.length, ")"));
                }
                for (int i10 = 0; i10 < iArr.length; i10++) {
                    float f11 = cVar3.f12656a[i10];
                    float f12 = cVar4.f12656a[i10];
                    PointF pointF = m4.e.f17428a;
                    cVar2.f12656a[i10] = com.honeyspace.ui.common.parser.a.c(f12, f11, f10, f11);
                    cVar2.f12657b[i10] = k9.a.y(f10, iArr[i10], iArr2[i10]);
                }
                return cVar2;
            case 1:
                return l(aVar, f10, f10, f10);
            default:
                if (obj2 == null || (obj = aVar.f18033c) == null) {
                    throw new IllegalStateException("Missing values for keyframe.");
                }
                n4.c cVar5 = (n4.c) obj2;
                n4.c cVar6 = (n4.c) obj;
                fe.g gVar = this.f8288e;
                if (gVar != null && (cVar = (n4.c) gVar.f(aVar.f18037g, aVar.f18038h.floatValue(), cVar5, cVar6, f10, e(), this.f8287d)) != null) {
                    return cVar;
                }
                n4.c cVar7 = (n4.c) obj3;
                float f13 = cVar5.f18054a;
                float f14 = cVar6.f18054a;
                PointF pointF2 = m4.e.f17428a;
                float fC = com.honeyspace.ui.common.parser.a.c(f14, f13, f10, f13);
                float f15 = cVar5.f18055b;
                float fC2 = com.honeyspace.ui.common.parser.a.c(cVar6.f18055b, f15, f10, f15);
                cVar7.f18054a = fC;
                cVar7.f18055b = fC2;
                return cVar7;
        }
    }

    @Override // d4.e
    public final /* bridge */ /* synthetic */ Object h(n4.a aVar, float f10, float f11, float f12) {
        switch (this.f8300i) {
            case 1:
                return l(aVar, f10, f11, f12);
            default:
                super.h(aVar, f10, f11, f12);
                throw null;
        }
    }

    public final PointF l(n4.a aVar, float f10, float f11, float f12) {
        Object obj;
        PointF pointF;
        Object obj2 = aVar.f18032b;
        if (obj2 == null || (obj = aVar.f18033c) == null) {
            throw new IllegalStateException("Missing values for keyframe.");
        }
        PointF pointF2 = (PointF) obj2;
        PointF pointF3 = (PointF) obj;
        fe.g gVar = this.f8288e;
        if (gVar != null && (pointF = (PointF) gVar.f(aVar.f18037g, aVar.f18038h.floatValue(), pointF2, pointF3, f10, e(), this.f8287d)) != null) {
            return pointF;
        }
        PointF pointF4 = (PointF) this.f8301j;
        float f13 = pointF2.x;
        float fC = com.honeyspace.ui.common.parser.a.c(pointF3.x, f13, f11, f13);
        float f14 = pointF2.y;
        pointF4.set(fC, ((pointF3.y - f14) * f12) + f14);
        return pointF4;
    }
}
