package w0;

import android.content.Context;
import android.content.res.TypedArray;
import android.view.MotionEvent;
import androidx.viewpager2.widget.ViewPager2;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class h implements g4.e {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ int f24614e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Object f24615h;

    public /* synthetic */ h(int i6, Object obj) {
        this.f24614e = i6;
        this.f24615h = obj;
    }

    public static String j(rh.a aVar) {
        StringBuffer stringBuffer = new StringBuffer(aVar.f21767a);
        stringBuffer.append(" title=");
        stringBuffer.append(aVar.f21768b);
        stringBuffer.append(" subTitle=");
        stringBuffer.append(aVar.f21769c);
        stringBuffer.append(" cat=");
        stringBuffer.append(aVar.f21772f);
        stringBuffer.append(" subCat=");
        stringBuffer.append(aVar.f21773g);
        stringBuffer.append(" cls=");
        stringBuffer.append(aVar.f21771e);
        stringBuffer.append(" state=");
        stringBuffer.append(aVar.f21776j);
        return stringBuffer.toString();
    }

    public final i5.c a() {
        Object obj = this.f24615h;
        i5.c cVar = (i5.c) obj;
        int i6 = cVar.f14063f;
        int[] iArr = cVar.f14059b;
        if (i6 != 1) {
            int i10 = cVar.f14062e;
            iArr[0] = i10;
            int i11 = cVar.f14061d;
            iArr[1] = i11;
            iArr[2] = i11;
            iArr[3] = i10;
        } else {
            int i12 = cVar.f14061d;
            iArr[0] = i12;
            iArr[1] = i12;
            int i13 = cVar.f14062e;
            iArr[2] = i13;
            iArr[3] = i13;
        }
        i5.c cVar2 = (i5.c) obj;
        int i14 = cVar2.f14063f;
        float[] fArr = cVar2.f14058a;
        if (i14 != 1) {
            fArr[0] = Math.max(((1.0f - cVar2.f14068k) - cVar2.f14069l) / 2.0f, 0.0f);
            fArr[1] = Math.max(((1.0f - cVar2.f14068k) - 0.001f) / 2.0f, 0.0f);
            fArr[2] = Math.min(((cVar2.f14068k + 1.0f) + 0.001f) / 2.0f, 1.0f);
            fArr[3] = Math.min(((cVar2.f14068k + 1.0f) + cVar2.f14069l) / 2.0f, 1.0f);
        } else {
            fArr[0] = 0.0f;
            fArr[1] = Math.min(cVar2.f14068k, 1.0f);
            fArr[2] = Math.min(cVar2.f14068k + cVar2.f14069l, 1.0f);
            fArr[3] = 1.0f;
        }
        return (i5.c) obj;
    }

    public h b(TypedArray typedArray) {
        boolean zHasValue = typedArray.hasValue(3);
        Object obj = this.f24615h;
        if (zHasValue) {
            i5.c cVar = (i5.c) obj;
            cVar.f14071n = typedArray.getBoolean(3, cVar.f14071n);
        }
        if (typedArray.hasValue(0)) {
            i5.c cVar2 = (i5.c) obj;
            cVar2.f14072o = typedArray.getBoolean(0, cVar2.f14072o);
        }
        if (typedArray.hasValue(1)) {
            i5.c cVar3 = (i5.c) obj;
            cVar3.f14062e = (((int) (Math.min(1.0f, Math.max(0.0f, typedArray.getFloat(1, 0.3f))) * 255.0f)) << 24) | (cVar3.f14062e & 16777215);
        }
        if (typedArray.hasValue(11)) {
            i5.c cVar4 = (i5.c) obj;
            cVar4.f14061d = (((int) (Math.min(1.0f, Math.max(0.0f, typedArray.getFloat(11, 1.0f))) * 255.0f)) << 24) | (16777215 & cVar4.f14061d);
        }
        if (typedArray.hasValue(7)) {
            i5.c cVar5 = (i5.c) obj;
            long j10 = typedArray.getInt(7, (int) cVar5.f14076s);
            if (j10 < 0) {
                throw new IllegalArgumentException(i4.e.h("Given a negative duration: ", j10));
            }
            cVar5.f14076s = j10;
        }
        if (typedArray.hasValue(14)) {
            i5.c cVar6 = (i5.c) obj;
            cVar6.f14074q = typedArray.getInt(14, cVar6.f14074q);
        }
        if (typedArray.hasValue(15)) {
            i5.c cVar7 = (i5.c) obj;
            long j11 = typedArray.getInt(15, (int) cVar7.f14077t);
            if (j11 < 0) {
                throw new IllegalArgumentException(i4.e.h("Given a negative repeat delay: ", j11));
            }
            cVar7.f14077t = j11;
        }
        if (typedArray.hasValue(16)) {
            i5.c cVar8 = (i5.c) obj;
            cVar8.f14075r = typedArray.getInt(16, cVar8.f14075r);
        }
        if (typedArray.hasValue(5)) {
            int i6 = typedArray.getInt(5, ((i5.c) obj).f14060c);
            if (i6 == 1) {
                ((i5.c) obj).f14060c = 1;
            } else if (i6 == 2) {
                ((i5.c) obj).f14060c = 2;
            } else if (i6 != 3) {
                ((i5.c) obj).f14060c = 0;
            } else {
                ((i5.c) obj).f14060c = 3;
            }
        }
        if (typedArray.hasValue(17)) {
            if (typedArray.getInt(17, ((i5.c) obj).f14063f) != 1) {
                ((i5.c) obj).f14063f = 0;
            } else {
                ((i5.c) obj).f14063f = 1;
            }
        }
        if (typedArray.hasValue(6)) {
            i5.c cVar9 = (i5.c) obj;
            float f10 = typedArray.getFloat(6, cVar9.f14069l);
            if (f10 < 0.0f) {
                throw new IllegalArgumentException("Given invalid dropoff value: " + f10);
            }
            cVar9.f14069l = f10;
        }
        if (typedArray.hasValue(9)) {
            i5.c cVar10 = (i5.c) obj;
            int dimensionPixelSize = typedArray.getDimensionPixelSize(9, cVar10.f14064g);
            if (dimensionPixelSize < 0) {
                throw new IllegalArgumentException(android.support.v4.media.e.l("Given invalid width: ", dimensionPixelSize));
            }
            cVar10.f14064g = dimensionPixelSize;
        }
        if (typedArray.hasValue(8)) {
            i5.c cVar11 = (i5.c) obj;
            int dimensionPixelSize2 = typedArray.getDimensionPixelSize(8, cVar11.f14065h);
            if (dimensionPixelSize2 < 0) {
                throw new IllegalArgumentException(android.support.v4.media.e.l("Given invalid height: ", dimensionPixelSize2));
            }
            cVar11.f14065h = dimensionPixelSize2;
        }
        if (typedArray.hasValue(13)) {
            i5.c cVar12 = (i5.c) obj;
            float f11 = typedArray.getFloat(13, cVar12.f14068k);
            if (f11 < 0.0f) {
                throw new IllegalArgumentException("Given invalid intensity value: " + f11);
            }
            cVar12.f14068k = f11;
        }
        if (typedArray.hasValue(19)) {
            i5.c cVar13 = (i5.c) obj;
            float f12 = typedArray.getFloat(19, cVar13.f14066i);
            if (f12 < 0.0f) {
                throw new IllegalArgumentException("Given invalid width ratio: " + f12);
            }
            cVar13.f14066i = f12;
        }
        if (typedArray.hasValue(10)) {
            i5.c cVar14 = (i5.c) obj;
            float f13 = typedArray.getFloat(10, cVar14.f14067j);
            if (f13 < 0.0f) {
                throw new IllegalArgumentException("Given invalid height ratio: " + f13);
            }
            cVar14.f14067j = f13;
        }
        if (typedArray.hasValue(18)) {
            i5.c cVar15 = (i5.c) obj;
            cVar15.f14070m = typedArray.getFloat(18, cVar15.f14070m);
        }
        return (i5.b) this;
    }

    public abstract boolean c();

    public final int d(int i6) {
        return (int) ((Context) this.f24615h).getResources().getDimension(i6);
    }

    public final int e(int i6, int i10) {
        return (int) ((Context) this.f24615h).getResources().getFraction(i6, i10, 1);
    }

    public final boolean f(CharSequence charSequence, int i6) {
        if (charSequence == null || i6 < 0 || charSequence.length() - i6 < 0) {
            throw new IllegalArgumentException();
        }
        g gVar = (g) this.f24615h;
        if (gVar == null) {
            return c();
        }
        int iD = gVar.d(charSequence, i6);
        if (iD == 0) {
            return true;
        }
        if (iD != 1) {
            return c();
        }
        return false;
    }

    public abstract void g(rh.a aVar, n0.f fVar);

    public abstract int h(MotionEvent motionEvent);

    public abstract int i(MotionEvent motionEvent);

    public void k(String str) {
    }

    public abstract void l(String str);

    public abstract void m(String str);

    @Override // g4.e
    public final List q() {
        return (List) this.f24615h;
    }

    @Override // g4.e
    public final boolean r() {
        Object obj = this.f24615h;
        if (((List) obj).isEmpty()) {
            return true;
        }
        return ((List) obj).size() == 1 && ((n4.a) ((List) obj).get(0)).c();
    }

    public final String toString() {
        switch (this.f24614e) {
            case 4:
                StringBuilder sb2 = new StringBuilder();
                List list = (List) this.f24615h;
                if (!list.isEmpty()) {
                    sb2.append("values=");
                    sb2.append(Arrays.toString(list.toArray()));
                }
                return sb2.toString();
            default:
                return super.toString();
        }
    }

    public h(Context context) {
        this.f24614e = 6;
        gi.k.m(context, "context");
        this.f24615h = context;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ h(zk.g gVar) {
        this(8, gVar);
        this.f24614e = 8;
    }

    public h() {
        this.f24614e = 5;
        this.f24615h = new i5.c();
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ h(ViewPager2 viewPager2) {
        this(3, viewPager2);
        this.f24614e = 3;
    }
}
