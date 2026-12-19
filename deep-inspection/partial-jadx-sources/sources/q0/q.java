package q0;

/* JADX INFO: loaded from: classes.dex */
public final class q {

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final q f20483k;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final float f20484a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float f20485b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final float f20486c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final float f20487d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final float f20488e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final float f20489f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final float[] f20490g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final float f20491h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final float f20492i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final float f20493j;

    static {
        float f10;
        float f11;
        float[] fArr = zn.a.f26460l;
        float fR0 = (float) ((((double) zn.a.r0()) * 63.66197723675813d) / 100.0d);
        float[][] fArr2 = zn.a.f26458j;
        float f12 = fArr[0];
        float[] fArr3 = fArr2[0];
        float f13 = fArr3[0] * f12;
        float f14 = fArr[1];
        float f15 = (fArr3[1] * f14) + f13;
        float f16 = fArr[2];
        float f17 = (fArr3[2] * f16) + f15;
        float[] fArr4 = fArr2[1];
        float f18 = (fArr4[2] * f16) + (fArr4[1] * f14) + (fArr4[0] * f12);
        float[] fArr5 = fArr2[2];
        float f19 = (f16 * fArr5[2]) + (f14 * fArr5[1]) + (f12 * fArr5[0]);
        if (1.0f >= 0.9d) {
            f10 = 0.100000046f;
            f11 = 0.59f;
        } else {
            f10 = 0.12999998f;
            f11 = 0.525f;
        }
        float f20 = f10 + f11;
        float fExp = (1.0f - (((float) Math.exp(((-fR0) - 42.0f) / 92.0f)) * 0.2777778f)) * 1.0f;
        double d3 = fExp;
        if (d3 > 1.0d) {
            fExp = 1.0f;
        } else if (d3 < 0.0d) {
            fExp = 0.0f;
        }
        float[] fArr6 = {(((100.0f / f17) * fExp) + 1.0f) - fExp, (((100.0f / f18) * fExp) + 1.0f) - fExp, (((100.0f / f19) * fExp) + 1.0f) - fExp};
        float f21 = 1.0f / ((5.0f * fR0) + 1.0f);
        float f22 = f21 * f21 * f21 * f21;
        float f23 = 1.0f - f22;
        float fCbrt = (0.1f * f23 * f23 * ((float) Math.cbrt(((double) fR0) * 5.0d))) + (f22 * fR0);
        float fR1 = zn.a.r0() / fArr[1];
        double d5 = fR1;
        float fSqrt = ((float) Math.sqrt(d5)) + 1.48f;
        float fPow = 0.725f / ((float) Math.pow(d5, 0.2d));
        float fPow2 = (float) Math.pow(((double) ((fArr6[2] * fCbrt) * f19)) / 100.0d, 0.42d);
        float[] fArr7 = {(float) Math.pow(((double) ((fArr6[0] * fCbrt) * f17)) / 100.0d, 0.42d), (float) Math.pow(((double) ((fArr6[1] * fCbrt) * f18)) / 100.0d, 0.42d), fPow2};
        float f24 = fArr7[0];
        float f25 = fArr7[1];
        f20483k = new q(fR1, ((((400.0f * fPow2) / (fPow2 + 27.13f)) * 0.05f) + (((f24 * 400.0f) / (f24 + 27.13f)) * 2.0f) + ((f25 * 400.0f) / (f25 + 27.13f))) * fPow, fPow, fPow, f20, 1.0f, fArr6, fCbrt, (float) Math.pow(fCbrt, 0.25d), fSqrt);
    }

    public q(float f10, float f11, float f12, float f13, float f14, float f15, float[] fArr, float f16, float f17, float f18) {
        this.f20489f = f10;
        this.f20484a = f11;
        this.f20485b = f12;
        this.f20486c = f13;
        this.f20487d = f14;
        this.f20488e = f15;
        this.f20490g = fArr;
        this.f20491h = f16;
        this.f20492i = f17;
        this.f20493j = f18;
    }
}
