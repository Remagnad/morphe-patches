package e2;

import androidx.picker.features.composable.ComposableStrategy;
import gi.k;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ComposableStrategy f9187a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final List[] f9188b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final LinkedHashMap f9189c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final LinkedHashMap f9190d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final an.c[] f9191e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f9192f;

    public c(ComposableStrategy composableStrategy) {
        List<e> leftFrameList;
        k.m(composableStrategy, "frameStrategy");
        this.f9187a = composableStrategy;
        List[] listArr = new List[4];
        for (int i6 = 0; i6 < 4; i6++) {
            if (i6 == 0) {
                leftFrameList = this.f9187a.getLeftFrameList();
            } else if (i6 == 1) {
                leftFrameList = this.f9187a.getIconFrameList();
            } else if (i6 == 2) {
                leftFrameList = this.f9187a.getTitleFrameList();
            } else {
                if (i6 != 3) {
                    throw new RuntimeException("UnReachable");
                }
                leftFrameList = this.f9187a.getWidgetFrameList();
            }
            listArr[i6] = leftFrameList;
        }
        this.f9188b = listArr;
        this.f9189c = new LinkedHashMap();
        this.f9190d = new LinkedHashMap();
        ArrayList arrayList = new ArrayList(4);
        int i10 = 0;
        int i11 = 0;
        while (i10 < 4) {
            int iCeil = ((int) Math.ceil(Math.log(((double) listArr[i10].size()) + ((double) 1)) / wm.a.f25120a)) + i11;
            arrayList.add(k9.c.X0(i11, iCeil));
            i10++;
            i11 = iCeil;
        }
        Object[] array = arrayList.toArray(new an.c[0]);
        k.k(array, "null cannot be cast to non-null type kotlin.Array<T of kotlin.collections.ArraysKt__ArraysJVMKt.toTypedArray>");
        this.f9191e = (an.c[]) array;
        this.f9192f = (1 << i11) - 1;
    }

    public final e a(int i6, int i10) {
        an.c cVar = this.f9191e[i6];
        int i11 = 1 << (cVar.f534h + 1);
        int i12 = cVar.f533e;
        int i13 = (i10 & (i11 - (1 << i12))) >> i12;
        if (i13 == 0) {
            return null;
        }
        return (e) this.f9188b[i6].get(i13 - 1);
    }
}
