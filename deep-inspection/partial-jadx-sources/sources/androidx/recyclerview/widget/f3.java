package androidx.recyclerview.widget;

/* JADX INFO: loaded from: classes.dex */
public final class f3 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f3221a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f3222b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f3223c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f3224d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f3225e;

    public f3(int i6) {
        if (i6 != 1) {
            this.f3221a = 0;
        }
    }

    public final boolean a() {
        int i6;
        int i10;
        int i11;
        int i12 = this.f3221a;
        int i13 = 2;
        if ((i12 & 7) != 0) {
            int i14 = this.f3224d;
            int i15 = this.f3222b;
            if (i14 > i15) {
                i11 = 1;
            } else {
                i11 = i14 == i15 ? 2 : 4;
            }
            if (((i11 << 0) & i12) == 0) {
                return false;
            }
        }
        if ((i12 & 112) != 0) {
            int i16 = this.f3224d;
            int i17 = this.f3223c;
            if (i16 > i17) {
                i10 = 1;
            } else {
                i10 = i16 == i17 ? 2 : 4;
            }
            if (((i10 << 4) & i12) == 0) {
                return false;
            }
        }
        if ((i12 & 1792) != 0) {
            int i18 = this.f3225e;
            int i19 = this.f3222b;
            if (i18 > i19) {
                i6 = 1;
            } else {
                i6 = i18 == i19 ? 2 : 4;
            }
            if (((i6 << 8) & i12) == 0) {
                return false;
            }
        }
        if ((i12 & 28672) != 0) {
            int i20 = this.f3225e;
            int i21 = this.f3223c;
            if (i20 > i21) {
                i13 = 1;
            } else if (i20 != i21) {
                i13 = 4;
            }
            if (((i13 << 12) & i12) == 0) {
                return false;
            }
        }
        return true;
    }
}
