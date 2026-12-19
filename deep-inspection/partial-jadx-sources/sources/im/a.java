package im;

/* JADX INFO: loaded from: classes2.dex */
public final class a extends f {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f14589b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final m f14590c;

    public a(boolean z2, m mVar) {
        this.f14589b = z2;
        this.f14590c = mVar;
    }

    public final boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof f)) {
            return false;
        }
        f fVar = (f) obj;
        if (this.f14589b == ((a) fVar).f14589b) {
            m mVar = this.f14590c;
            if (mVar == null) {
                if (((a) fVar).f14590c == null) {
                    return true;
                }
            } else if (mVar.equals(((a) fVar).f14590c)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        int i6 = ((this.f14589b ? 1231 : 1237) ^ 1000003) * 1000003;
        m mVar = this.f14590c;
        return (mVar == null ? 0 : mVar.hashCode()) ^ i6;
    }

    public final String toString() {
        return "EndSpanOptions{sampleToLocalSpanStore=" + this.f14589b + ", status=" + this.f14590c + "}";
    }
}
