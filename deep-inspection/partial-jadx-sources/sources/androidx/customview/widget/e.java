package androidx.customview.widget;

import android.graphics.Rect;
import java.util.Comparator;

/* JADX INFO: loaded from: classes.dex */
public final class e implements Comparator {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Rect f1698e = new Rect();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Rect f1699h = new Rect();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f1700i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final c f1701j;

    public e(boolean z2, c cVar) {
        this.f1700i = z2;
        this.f1701j = cVar;
    }

    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        w6.e eVar = (w6.e) this.f1701j;
        eVar.getClass();
        Rect rect = this.f1698e;
        ((z0.g) obj).d(rect);
        eVar.getClass();
        Rect rect2 = this.f1699h;
        ((z0.g) obj2).d(rect2);
        int i6 = rect.top;
        int i10 = rect2.top;
        if (i6 < i10) {
            return -1;
        }
        if (i6 > i10) {
            return 1;
        }
        int i11 = rect.left;
        int i12 = rect2.left;
        boolean z2 = this.f1700i;
        if (i11 < i12) {
            return z2 ? 1 : -1;
        }
        if (i11 > i12) {
            return z2 ? -1 : 1;
        }
        int i13 = rect.bottom;
        int i14 = rect2.bottom;
        if (i13 < i14) {
            return -1;
        }
        if (i13 > i14) {
            return 1;
        }
        int i15 = rect.right;
        int i16 = rect2.right;
        if (i15 < i16) {
            return z2 ? 1 : -1;
        }
        if (i15 > i16) {
            return z2 ? -1 : 1;
        }
        return 0;
    }
}
