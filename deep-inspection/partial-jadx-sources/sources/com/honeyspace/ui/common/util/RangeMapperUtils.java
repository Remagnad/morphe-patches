package com.honeyspace.ui.common.util;

import android.graphics.PointF;
import android.graphics.RectF;
import android.view.animation.Interpolator;
import cn.n;
import gi.k;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import nm.m;

/* JADX INFO: loaded from: classes2.dex */
public final class RangeMapperUtils {
    public static final RangeMapperUtils INSTANCE = new RangeMapperUtils();

    private RangeMapperUtils() {
    }

    public final float getProgress(float f10, int i6, int i10) {
        if (i6 == i10) {
            return f10;
        }
        float f11 = i6;
        if (f10 < f11) {
            return 0.0f;
        }
        if (f10 > i10) {
            return 1.0f;
        }
        return (f10 - f11) / (i10 - i6);
    }

    public final float mapRange(float f10, float f11, float f12) {
        return (f12 * f10) + ((1 - f10) * f11);
    }

    public final float mapStartToEndRange(float f10, float f11, float f12, float f13, float f14, Interpolator interpolator) {
        k.m(interpolator, "interpolator");
        return mapRange(interpolator.getInterpolation(progress(f10, f11, f12)), f13, f14);
    }

    public final float mapToRange(float f10, float f11, float f12, float f13, float f14, Interpolator interpolator) {
        k.m(interpolator, "interpolator");
        if (!(f11 == f12)) {
            if (!(f13 == f14)) {
                return mapRange(interpolator.getInterpolation(getProgress(f10, f11, f12)), f13, f14);
            }
        }
        return f13;
    }

    public final float progress(float f10, float f11, float f12) {
        if (f11 == f12) {
            return f10;
        }
        if (f11 < f12) {
            if (f10 < f11) {
                return 0.0f;
            }
            if (f10 > f12) {
                return 1.0f;
            }
        } else {
            if (f10 > f11) {
                return 0.0f;
            }
            if (f10 < f12) {
                return 1.0f;
            }
        }
        return (f10 - f11) / (f12 - f11);
    }

    public final float getProgress(float f10, float f11, float f12) {
        return Math.abs(f10 - f11) / Math.abs(f12 - f11);
    }

    public final int mapRange(float f10, int i6, int i10) {
        if (f10 == 0.0f) {
            return i6;
        }
        if (f10 == 1.0f) {
            return i10;
        }
        return (int) ((i10 * f10) + ((1 - f10) * i6));
    }

    public final float mapRange(float f10, float f11, float f12, float f13, float f14, Interpolator interpolator) {
        k.m(interpolator, "interpolator");
        if (f11 >= f12 || f13 >= f14 || f10 < f11) {
            return f13;
        }
        return f10 > f12 ? f14 : mapRange(interpolator.getInterpolation((f10 - f11) / (f12 - f11)), f13, f14);
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final List<RectF> mapRange(float f10, List<? extends RectF> list, List<? extends RectF> list2) {
        k.m(list, "min");
        k.m(list2, "max");
        if (list.isEmpty() || list2.isEmpty() || list.size() != list2.size()) {
            return list;
        }
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        int i6 = 0;
        for (Object obj : list) {
            int i10 = i6 + 1;
            if (i6 < 0) {
                uh.a.k0();
                throw null;
            }
            arrayList.add(INSTANCE.mapRange(f10, (RectF) obj, list2.get(i6)));
            i6 = i10;
        }
        return arrayList;
    }

    public final RectF mapRange(float f10, RectF rectF, RectF rectF2) {
        k.m(rectF, "min");
        k.m(rectF2, "max");
        return new RectF(mapRange(f10, rectF.left, rectF2.left), mapRange(f10, rectF.top, rectF2.top), mapRange(f10, rectF.right, rectF2.right), mapRange(f10, rectF.bottom, rectF2.bottom));
    }

    public final mm.f mapRange(float f10, PointF pointF, PointF pointF2) {
        k.m(pointF, "min");
        k.m(pointF2, "max");
        return new mm.f(Float.valueOf(mapRange(f10, pointF.x, pointF2.x)), Float.valueOf(mapRange(f10, pointF.y, pointF2.y)));
    }

    public final List<float[]> mapRange(float f10, float f11, List<float[]> list) {
        k.m(list, "max");
        ArrayList arrayList = new ArrayList(n.u0(list, 10));
        Iterator<T> it = list.iterator();
        while (it.hasNext()) {
            arrayList.add(INSTANCE.mapRange(f10, f11, (float[]) it.next()));
        }
        return arrayList;
    }

    public final float[] mapRange(float f10, float f11, float[] fArr) {
        k.m(fArr, "max");
        ArrayList arrayList = new ArrayList(fArr.length);
        for (float f12 : fArr) {
            arrayList.add(Float.valueOf(INSTANCE.mapRange(f10, f11, f12)));
        }
        return m.U0(arrayList);
    }
}
