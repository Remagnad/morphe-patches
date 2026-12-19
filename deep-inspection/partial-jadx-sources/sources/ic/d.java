package ic;

import java.util.ArrayList;

/* JADX INFO: loaded from: classes2.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f14217a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f14218b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f14219c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final float f14220d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float f14221e;

    public d(ArrayList arrayList, int i6, int i10, float f10, float f11) {
        this.f14217a = arrayList;
        this.f14218b = i6;
        this.f14219c = i10;
        this.f14220d = f10;
        this.f14221e = f11;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof d)) {
            return false;
        }
        d dVar = (d) obj;
        return gi.k.d(this.f14217a, dVar.f14217a) && this.f14218b == dVar.f14218b && this.f14219c == dVar.f14219c && Float.compare(this.f14220d, dVar.f14220d) == 0 && Float.compare(this.f14221e, dVar.f14221e) == 0;
    }

    public final int hashCode() {
        return Float.hashCode(this.f14221e) + android.support.v4.media.e.g(this.f14220d, i4.e.e(this.f14219c, i4.e.e(this.f14218b, this.f14217a.hashCode() * 31, 31), 31), 31);
    }

    public final String toString() {
        return "DropAnimationInfo(dragItems=" + this.f14217a + ", addItemCount=" + this.f14218b + ", position=" + this.f14219c + ", eventX=" + this.f14220d + ", eventY=" + this.f14221e + ")";
    }
}
