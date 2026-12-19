package c1;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f3920a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f3921b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f3922c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f3923d;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f3927h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f3928i;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f3924e = Long.MIN_VALUE;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f3926g = -1;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public long f3925f = 0;

    public final float a(long j10) {
        long j11 = this.f3924e;
        if (j10 < j11) {
            return 0.0f;
        }
        long j12 = this.f3926g;
        if (j12 < 0 || j10 < j12) {
            return g.b((j10 - j11) / this.f3920a, 0.0f, 1.0f) * 0.5f;
        }
        float f10 = this.f3927h;
        return (g.b((j10 - j12) / this.f3928i, 0.0f, 1.0f) * f10) + (1.0f - f10);
    }
}
