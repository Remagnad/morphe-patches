package of;

/* JADX INFO: loaded from: classes2.dex */
public final class v {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public float f19296a = 0.0f;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public float f19297b = 0.0f;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f19298c = 0.0f;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f19299d = 0.0f;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f19300e = 0.0f;

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof v)) {
            return false;
        }
        v vVar = (v) obj;
        return Float.compare(this.f19296a, vVar.f19296a) == 0 && Float.compare(this.f19297b, vVar.f19297b) == 0 && Float.compare(this.f19298c, vVar.f19298c) == 0 && Float.compare(this.f19299d, vVar.f19299d) == 0 && Float.compare(this.f19300e, vVar.f19300e) == 0;
    }

    public final int hashCode() {
        return Float.hashCode(this.f19300e) + android.support.v4.media.e.g(this.f19299d, android.support.v4.media.e.g(this.f19298c, android.support.v4.media.e.g(this.f19297b, Float.hashCode(this.f19296a) * 31, 31), 31), 31);
    }

    public final String toString() {
        float f10 = this.f19296a;
        float f11 = this.f19297b;
        float f12 = this.f19298c;
        float f13 = this.f19299d;
        float f14 = this.f19300e;
        StringBuilder sb2 = new StringBuilder("AnimationValue(left=");
        sb2.append(f10);
        sb2.append(", top=");
        sb2.append(f11);
        sb2.append(", scaleX=");
        android.support.v4.media.e.z(sb2, f12, ", scaleY=", f13, ", alpha=");
        sb2.append(f14);
        sb2.append(")");
        return sb2.toString();
    }
}
