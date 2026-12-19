package fd;

/* JADX INFO: loaded from: classes2.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f11071a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f11072b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f11073c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f11074d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f11075e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f11076f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final float f11077g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f11078h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final long f11079i;

    public j(int i6, int i10, int i11, int i12, int i13, int i14, float f10, int i15, long j10) {
        this.f11071a = i6;
        this.f11072b = i10;
        this.f11073c = i11;
        this.f11074d = i12;
        this.f11075e = i13;
        this.f11076f = i14;
        this.f11077g = f10;
        this.f11078h = i15;
        this.f11079i = j10;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof j)) {
            return false;
        }
        j jVar = (j) obj;
        return this.f11071a == jVar.f11071a && this.f11072b == jVar.f11072b && this.f11073c == jVar.f11073c && this.f11074d == jVar.f11074d && this.f11075e == jVar.f11075e && this.f11076f == jVar.f11076f && Float.compare(this.f11077g, jVar.f11077g) == 0 && this.f11078h == jVar.f11078h && this.f11079i == jVar.f11079i;
    }

    public final int hashCode() {
        return Long.hashCode(this.f11079i) + i4.e.e(this.f11078h, android.support.v4.media.e.g(this.f11077g, i4.e.e(this.f11076f, i4.e.e(this.f11075e, i4.e.e(this.f11074d, i4.e.e(this.f11073c, i4.e.e(this.f11072b, Integer.hashCode(this.f11071a) * 31, 31), 31), 31), 31), 31), 31), 31);
    }

    public final String toString() {
        return "AnimInfo(translationX=" + this.f11071a + ", translationY=" + this.f11072b + ", originWidth=" + this.f11073c + ", originHeight=" + this.f11074d + ", viewPagerWidth=" + this.f11075e + ", viewPagerHeight=" + this.f11076f + ", scale=" + this.f11077g + ", childSpace=" + this.f11078h + ", globalDuration=" + this.f11079i + ")";
    }
}
