package me;

import an.c;
import gi.k;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public abstract class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final ArrayList f17866a = uh.a.c(Float.valueOf(0.0f), Float.valueOf(1.7f), Float.valueOf(0.9f), Float.valueOf(0.3f), Float.valueOf(0.1f), Float.valueOf(0.01f));

    public static final float a(int i6, float f10, float f11, boolean z2) {
        ArrayList arrayList = f17866a;
        int size = arrayList.size();
        float fFloatValue = 1.0f;
        for (int i10 = 3; i10 < size; i10++) {
            Object obj = arrayList.get(i10);
            k.l(obj, "INTERVAL[i]");
            fFloatValue -= ((Number) obj).floatValue();
        }
        int i11 = i6 + 1 + 2;
        float fFloatValue2 = 0.0f;
        int i12 = new c(i11, 5).f534h;
        if (i11 <= i12) {
            while (true) {
                Object obj2 = arrayList.get(i11);
                k.l(obj2, "INTERVAL[i]");
                fFloatValue2 += ((Number) obj2).floatValue();
                if (i11 == i12) {
                    break;
                }
                i11++;
            }
        }
        float fFloatValue3 = ((((Number) arrayList.get(i6 + 2)).floatValue() * f10) + fFloatValue + fFloatValue2) * f11;
        return z2 ? (2 * f11) - fFloatValue3 : fFloatValue3;
    }
}
