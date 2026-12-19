package eb;

/* JADX INFO: loaded from: classes2.dex */
public final class b4 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f9293a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f9294b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final float f9295c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final float f9296d;

    public b4(float f10, int i6, int i10, float f11) {
        this.f9293a = i6;
        this.f9294b = i10;
        this.f9295c = f10;
        this.f9296d = f11;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b4)) {
            return false;
        }
        b4 b4Var = (b4) obj;
        return this.f9293a == b4Var.f9293a && this.f9294b == b4Var.f9294b && Float.compare(this.f9295c, b4Var.f9295c) == 0 && Float.compare(this.f9296d, b4Var.f9296d) == 0;
    }

    public final int hashCode() {
        return Float.hashCode(this.f9296d) + android.support.v4.media.e.g(this.f9295c, i4.e.e(this.f9294b, Integer.hashCode(this.f9293a) * 31, 31), 31);
    }

    public final String toString() {
        return "PositionData(marginTop=" + this.f9293a + ", marginStart=" + this.f9294b + ", pivotY=" + this.f9295c + ", pivotX=" + this.f9296d + ")";
    }
}
