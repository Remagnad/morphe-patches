package ha;

/* JADX INFO: loaded from: classes2.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final float f12924a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float f12925b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final float f12926c;

    public b(float f10, float f11, float f12) {
        this.f12924a = f10;
        this.f12925b = f11;
        this.f12926c = f12;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof b)) {
            return false;
        }
        b bVar = (b) obj;
        return Float.compare(this.f12924a, bVar.f12924a) == 0 && Float.compare(this.f12925b, bVar.f12925b) == 0 && Float.compare(this.f12926c, bVar.f12926c) == 0 && Float.compare(0.0f, 0.0f) == 0;
    }

    public final int hashCode() {
        return Float.hashCode(0.0f) + android.support.v4.media.e.g(this.f12926c, android.support.v4.media.e.g(this.f12925b, Float.hashCode(this.f12924a) * 31, 31), 31);
    }

    public final String toString() {
        return "ApplistGridStyleValue(cellLayoutContainerPaddingTop=" + this.f12924a + ", cellLayoutContainerPaddingBottom=" + this.f12925b + ", cellLayoutContainerPaddingTopLand=" + this.f12926c + ", cellLayoutContainerPaddingBottomLand=0.0)";
    }
}
