package androidx.dynamicanimation.animation;

/* JADX INFO: loaded from: classes.dex */
public final class r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public double f1946a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public double f1947b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f1948c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public double f1949d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public double f1950e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public double f1951f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public double f1952g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public double f1953h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public double f1954i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final g f1955j;

    public r() {
        this.f1946a = Math.sqrt(1500.0d);
        this.f1947b = 0.5d;
        this.f1948c = false;
        this.f1954i = Double.MAX_VALUE;
        this.f1955j = new g();
    }

    public final void a(float f10) {
        if (f10 < 0.0f) {
            throw new IllegalArgumentException("Damping ratio must be non-negative");
        }
        this.f1947b = f10;
        this.f1948c = false;
    }

    public final void b(float f10) {
        if (f10 <= 0.0f) {
            throw new IllegalArgumentException("Spring stiffness constant must be positive.");
        }
        this.f1946a = Math.sqrt(f10);
        this.f1948c = false;
    }

    public final g c(double d3, double d5, long j10) {
        double dCos;
        double dPow;
        if (!this.f1948c) {
            if (this.f1954i == Double.MAX_VALUE) {
                throw new IllegalStateException("Error: Final position of the spring must be set before the animation starts");
            }
            double d10 = this.f1947b;
            if (d10 > 1.0d) {
                double d11 = this.f1946a;
                this.f1951f = (Math.sqrt((d10 * d10) - 1.0d) * d11) + ((-d10) * d11);
                double d12 = this.f1947b;
                double d13 = this.f1946a;
                this.f1952g = ((-d12) * d13) - (Math.sqrt((d12 * d12) - 1.0d) * d13);
            } else if (d10 >= 0.0d && d10 < 1.0d) {
                this.f1953h = Math.sqrt(1.0d - (d10 * d10)) * this.f1946a;
            }
            this.f1948c = true;
        }
        double d14 = j10 / 1000.0d;
        double d15 = d3 - this.f1954i;
        double d16 = this.f1947b;
        if (d16 > 1.0d) {
            double d17 = this.f1952g;
            double d18 = this.f1951f;
            double d19 = d15 - (((d17 * d15) - d5) / (d17 - d18));
            double d20 = ((d15 * d17) - d5) / (d17 - d18);
            dPow = (Math.pow(2.718281828459045d, this.f1951f * d14) * d20) + (Math.pow(2.718281828459045d, d17 * d14) * d19);
            double d21 = this.f1952g;
            double dPow2 = Math.pow(2.718281828459045d, d21 * d14) * d19 * d21;
            double d22 = this.f1951f;
            dCos = (Math.pow(2.718281828459045d, d22 * d14) * d20 * d22) + dPow2;
        } else if (d16 == 1.0d) {
            double d23 = this.f1946a;
            double d24 = (d23 * d15) + d5;
            double d25 = (d24 * d14) + d15;
            double dPow3 = Math.pow(2.718281828459045d, (-d23) * d14) * d25;
            double dPow4 = Math.pow(2.718281828459045d, (-this.f1946a) * d14) * d25;
            double d26 = this.f1946a;
            dCos = (Math.pow(2.718281828459045d, (-d26) * d14) * d24) + (dPow4 * (-d26));
            dPow = dPow3;
        } else {
            double d27 = 1.0d / this.f1953h;
            double d28 = this.f1946a;
            double d29 = ((d16 * d28 * d15) + d5) * d27;
            double dSin = ((Math.sin(this.f1953h * d14) * d29) + (Math.cos(this.f1953h * d14) * d15)) * Math.pow(2.718281828459045d, (-d16) * d28 * d14);
            double d30 = this.f1946a;
            double d31 = this.f1947b;
            double d32 = (-d30) * dSin * d31;
            double dPow5 = Math.pow(2.718281828459045d, (-d31) * d30 * d14);
            double d33 = this.f1953h;
            double dSin2 = Math.sin(d33 * d14) * (-d33) * d15;
            double d34 = this.f1953h;
            dCos = (((Math.cos(d34 * d14) * d29 * d34) + dSin2) * dPow5) + d32;
            dPow = dSin;
        }
        float f10 = (float) (dPow + this.f1954i);
        g gVar = this.f1955j;
        gVar.f1917a = f10;
        gVar.f1918b = (float) dCos;
        return gVar;
    }

    public r(float f10) {
        this.f1946a = Math.sqrt(1500.0d);
        this.f1947b = 0.5d;
        this.f1948c = false;
        this.f1955j = new g();
        this.f1954i = f10;
    }
}
