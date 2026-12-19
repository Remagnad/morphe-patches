package e0;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class i implements Comparable {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f9169e;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f9173k;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f9180r;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f9170h = -1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f9171i = -1;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f9172j = 0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f9174l = false;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final float[] f9175m = new float[9];

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final float[] f9176n = new float[9];

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public c[] f9177o = new c[16];

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f9178p = 0;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f9179q = 0;

    public i(int i6) {
        this.f9180r = i6;
    }

    public final void a(c cVar) {
        int i6 = 0;
        while (true) {
            int i10 = this.f9178p;
            if (i6 >= i10) {
                c[] cVarArr = this.f9177o;
                if (i10 >= cVarArr.length) {
                    this.f9177o = (c[]) Arrays.copyOf(cVarArr, cVarArr.length * 2);
                }
                c[] cVarArr2 = this.f9177o;
                int i11 = this.f9178p;
                cVarArr2[i11] = cVar;
                this.f9178p = i11 + 1;
                return;
            }
            if (this.f9177o[i6] == cVar) {
                return;
            } else {
                i6++;
            }
        }
    }

    public final void b(c cVar) {
        int i6 = this.f9178p;
        int i10 = 0;
        while (i10 < i6) {
            if (this.f9177o[i10] == cVar) {
                while (i10 < i6 - 1) {
                    c[] cVarArr = this.f9177o;
                    int i11 = i10 + 1;
                    cVarArr[i10] = cVarArr[i11];
                    i10 = i11;
                }
                this.f9178p--;
                return;
            }
            i10++;
        }
    }

    public final void c() {
        this.f9180r = 5;
        this.f9172j = 0;
        this.f9170h = -1;
        this.f9171i = -1;
        this.f9173k = 0.0f;
        this.f9174l = false;
        int i6 = this.f9178p;
        for (int i10 = 0; i10 < i6; i10++) {
            this.f9177o[i10] = null;
        }
        this.f9178p = 0;
        this.f9179q = 0;
        this.f9169e = false;
        Arrays.fill(this.f9176n, 0.0f);
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        return this.f9170h - ((i) obj).f9170h;
    }

    public final void d(d dVar, float f10) {
        this.f9173k = f10;
        this.f9174l = true;
        int i6 = this.f9178p;
        this.f9171i = -1;
        for (int i10 = 0; i10 < i6; i10++) {
            this.f9177o[i10].h(dVar, this, false);
        }
        this.f9178p = 0;
    }

    public final void e(d dVar, c cVar) {
        int i6 = this.f9178p;
        for (int i10 = 0; i10 < i6; i10++) {
            this.f9177o[i10].i(dVar, cVar, false);
        }
        this.f9178p = 0;
    }

    public final String toString() {
        return "" + this.f9170h;
    }
}
