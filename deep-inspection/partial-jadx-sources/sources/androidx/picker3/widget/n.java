package androidx.picker3.widget;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Integer f2927a = null;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Integer f2928b = null;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Integer f2929c = null;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final ArrayList f2930d = new ArrayList();

    public final void a(int[] iArr) {
        if (iArr != null) {
            int length = iArr.length;
            int i6 = SeslColorPicker.f2825c0;
            ArrayList arrayList = this.f2930d;
            int i10 = 0;
            if (length > i6) {
                while (i10 < SeslColorPicker.f2825c0) {
                    arrayList.add(Integer.valueOf(iArr[i10]));
                    i10++;
                }
            } else {
                int length2 = iArr.length;
                while (i10 < length2) {
                    arrayList.add(Integer.valueOf(iArr[i10]));
                    i10++;
                }
            }
        }
    }
}
