package td;

import javax.inject.Inject;

/* JADX INFO: loaded from: classes2.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f23025a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f23027c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f23029e;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f23026b = 1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f23028d = 1;

    @Inject
    public a() {
    }

    public final int a() {
        return (int) Math.ceil(this.f23025a * this.f23029e);
    }

    public final int b() {
        return (int) Math.ceil(this.f23027c * this.f23029e);
    }

    public final void c(float f10) {
        int i6 = this.f23025a;
        if (i6 >= 22 || i6 <= -22) {
            this.f23026b = -this.f23026b;
        }
        this.f23025a = i6 + this.f23026b;
        int i10 = this.f23027c;
        if (i10 >= 3 || i10 <= -3) {
            this.f23028d = -this.f23028d;
        }
        this.f23027c = i10 + this.f23028d;
        this.f23029e = f10 / 4.0f;
    }
}
